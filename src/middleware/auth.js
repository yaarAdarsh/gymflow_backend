import jwt from 'jsonwebtoken';
import {JWT_SECRET} from '../config/auth.js';
import {q} from '../db.js';
export async function authenticate(req,res,next){let token;try{token=jwt.verify(req.cookies.gymflow,JWT_SECRET)}catch{return res.status(401).json({error:'Please sign in'})}const [u]=await q('SELECT id,gym_id,role FROM users WHERE id=$1 AND gym_id=$2 AND active',[token.id,token.gym]);if(!u)return res.status(401).json({error:'Account unavailable'});req.auth={id:u.id,gym:u.gym_id,role:u.role};next()}
export const allow=(...roles)=>(req,res,next)=>roles.includes(req.auth.role)?next():res.status(403).json({error:'Permission denied'});
