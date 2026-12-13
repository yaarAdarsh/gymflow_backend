import {q,db} from '../db.ts';
import {str,num,fail} from '../utils/validation.js';
const config={list:'SELECT * FROM plans WHERE gym_id=$1 ORDER BY id DESC',insert:'INSERT INTO plans(gym_id,name,duration_days,price) VALUES($1,$2,$3,$4) RETURNING *',values:b=>[str(b.name),num(b.duration_days,1),num(b.price)],update:'UPDATE plans SET name=$3,duration_days=$4,price=$5 WHERE gym_id=$1 AND id=$2 RETURNING *'};
export async function list(gym){return q(config.list,[gym]);}
export async function create(gym,body){const [row]=await q(config.insert,[gym,...config.values(body)]);if(!row)throw fail('No eligible record found');return row;}
export async function update(gym,id,body){const [row]=await q(config.update,[gym,id,...config.values(body)]);if(!row)throw fail('Not found',404);return row;}

