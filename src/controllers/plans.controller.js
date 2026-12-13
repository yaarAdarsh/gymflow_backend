import * as service from '../services/plans.service.js';
export async function list(req,res){res.json(await service.list(req.auth.gym));}
export async function create(req,res){res.status(201).json(await service.create(req.auth.gym,req.body));}
export async function update(req,res){res.json(await service.update(req.auth.gym,req.params.id,req.body));}

