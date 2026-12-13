import * as service from '../services/dashboard.service.js';
export async function summary(req,res){res.json(await service.summary(req.auth.gym));}
