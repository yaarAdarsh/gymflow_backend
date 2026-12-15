import {q} from '../db.js';
export async function health(req,res){await q('SELECT 1');res.json({ok:true});}
