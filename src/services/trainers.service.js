import {q} from '../db.js';import {str,fail} from '../utils/validation.js';
export const list=g=>q('SELECT * FROM trainers WHERE gym_id=$1 ORDER BY id DESC',[g]);
export async function create(g,b){return (await q('INSERT INTO trainers(gym_id,name,phone,specialization) VALUES($1,$2,$3,$4) RETURNING *',[g,str(b.name),str(b.phone),str(b.specialization)]))[0]}
export async function update(g,id,b){const [r]=await q('UPDATE trainers SET name=$3,phone=$4,specialization=$5,active=$6 WHERE gym_id=$1 AND id=$2 RETURNING *',[g,id,str(b.name),str(b.phone),str(b.specialization),b.active===true||b.active==='true']);if(!r)throw fail('Trainer not found',404);return r}
