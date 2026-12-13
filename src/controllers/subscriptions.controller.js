import * as service from '../services/subscriptions.service.js';
export async function list(req,res){res.json(await service.list(req.auth.gym));}
export async function create(req,res){res.status(201).json(await service.create(req.auth.gym,req.body));}

