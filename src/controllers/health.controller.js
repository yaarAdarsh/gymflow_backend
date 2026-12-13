import {q} from '../db.ts';
export async function health(req,res){await q('SELECT 1');res.json({ok:true});}
