import {q,db} from '../db.js';
import {str,num,fail} from '../utils/validation.js';
const config={list:'SELECT m.*,t.name AS trainer FROM members m LEFT JOIN trainers t ON t.id=m.trainer_id WHERE m.gym_id=$1 AND m.deleted_at IS NULL ORDER BY m.id DESC',insert:'INSERT INTO members(gym_id,name,phone,email) VALUES($1,$2,$3,$4) RETURNING *',values:b=>[str(b.name),str(b.phone),b.email||null],update:'UPDATE members SET name=$3,phone=$4,email=$5 WHERE gym_id=$1 AND id=$2 AND deleted_at IS NULL RETURNING *'};
export async function list(gym){return q(config.list,[gym]);}
export async function create(gym,body){const [row]=await q(config.insert,[gym,...config.values(body)]);if(!row)throw fail('No eligible record found');return row;}
export async function update(gym,id,body){const [row]=await q(config.update,[gym,id,...config.values(body)]);if(!row)throw fail('Not found',404);return row;}


export async function remove(g,id){const [r]=await q('UPDATE members SET deleted_at=now() WHERE gym_id=$1 AND id=$2 AND deleted_at IS NULL RETURNING id',[g,id]);if(!r)throw fail('Member not found',404);return r}
export async function assign(g,id,b){const [r]=await q('UPDATE members SET trainer_id=$3 WHERE gym_id=$1 AND id=$2 AND deleted_at IS NULL AND ($3::bigint IS NULL OR EXISTS(SELECT 1 FROM trainers WHERE gym_id=$1 AND id=$3 AND active)) RETURNING id',[g,id,b.trainer_id||null]);if(!r)throw fail('Invalid member or trainer',404);return r}
