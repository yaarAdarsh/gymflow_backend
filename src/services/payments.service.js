import {q,db} from '../db.ts';
import {str,num,fail} from '../utils/validation.js';
const config={list:'SELECT p.*,m.name AS member FROM payments p JOIN subscriptions s ON s.id=p.subscription_id JOIN members m ON m.id=s.member_id WHERE p.gym_id=$1 ORDER BY p.id DESC'};
export async function list(gym){return q(config.list,[gym]);}
export async function create(g,body){const id=num(body.subscription_id,1),amount=num(body.amount,.01),method=str(body.method);const c=await db.connect();try{await c.query('BEGIN');const [s]=(await c.query('SELECT price FROM subscriptions WHERE gym_id=$1 AND id=$2 FOR UPDATE',[g,id])).rows;if(!s)throw fail('Subscription not found',404);const [p]=(await c.query('SELECT COALESCE(sum(amount),0) AS paid FROM payments WHERE subscription_id=$1',[id])).rows;if(Math.round(amount*100)+Math.round(Number(p.paid)*100)>Math.round(Number(s.price)*100))throw fail('Payment exceeds outstanding balance');const [row]=(await c.query('INSERT INTO payments(gym_id,subscription_id,amount,method) VALUES($1,$2,$3,$4) RETURNING *',[g,id,amount,method])).rows;await c.query('COMMIT');return row}catch(e){await c.query('ROLLBACK');throw e}finally{c.release()}}

