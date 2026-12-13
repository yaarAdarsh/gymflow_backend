import {q,db} from '../db.ts';
import {str,num,fail} from '../utils/validation.js';
const config={list:'SELECT a.*,m.name AS member FROM attendance a JOIN members m ON m.id=a.member_id WHERE a.gym_id=$1 ORDER BY a.id DESC',insert:'INSERT INTO attendance(gym_id,member_id) SELECT $1,member_id FROM subscriptions WHERE gym_id=$1 AND member_id=$2 AND EXISTS(SELECT 1 FROM members WHERE gym_id=$1 AND id=$2 AND deleted_at IS NULL) AND CURRENT_DATE>=start_date AND CURRENT_DATE<end_date LIMIT 1 RETURNING *',values:b=>[num(b.member_id,1)]};
export async function list(gym){return q(config.list,[gym]);}
export async function create(gym,body){const [row]=await q(config.insert,[gym,...config.values(body)]);if(!row)throw fail('No eligible record found');return row;}

