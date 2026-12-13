import * as service from '../services/reminders.service.js';export async function list(req,res){res.json(await service.list(req.auth.gym))}
