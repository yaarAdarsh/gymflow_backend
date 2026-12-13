import {q,db} from '../db.ts';
import {str,num,fail} from '../utils/validation.js';
const config={list:`SELECT s.*,m.name AS member,p.name AS plan,CASE WHEN CURRENT_DATE<s.start_date THEN 'Upcoming' WHEN CURRENT_DATE>=s.end_date THEN 'Expired' ELSE 'Active' END AS status,s.price-COALESCE((SELECT sum(amount) FROM payments WHERE subscription_id=s.id),0) AS due FROM subscriptions s JOIN members m ON m.id=s.member_id JOIN plans p ON p.id=s.plan_id WHERE s.gym_id=$1 ORDER BY s.id DESC`,insert:`INSERT INTO subscriptions(gym_id,member_id,plan_id,start_date,end_date,price) SELECT $1,$2,id,$4::date,$4::date+duration_days,price FROM plans WHERE gym_id=$1 AND id=$3 AND EXISTS(SELECT 1 FROM members WHERE gym_id=$1 AND id=$2 AND deleted_at IS NULL) RETURNING *`,values:b=>[num(b.member_id,1),num(b.plan_id,1),str(b.start_date)]};
export async function list(gym){return q(config.list,[gym]);}
export async function create(gym,body){const [row]=await q(config.insert,[gym,...config.values(body)]);if(!row)throw fail('No eligible record found');return row;}

