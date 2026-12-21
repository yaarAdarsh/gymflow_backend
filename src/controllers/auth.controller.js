import jwt from "jsonwebtoken";
import { JWT_SECRET, cookie } from "../config/auth.js";
import * as service from "../services/auth.service.js";
function session(res, u) {
  res
    .cookie(
      "gymflow",
      jwt.sign({ id: u.id, gym: u.gym_id }, JWT_SECRET, { expiresIn: "1d" }),
      cookie,
    )
    .json({ email: u.email });
}
export async function register(req, res) {
  session(res, await service.register(req.body));
}
export async function login(req, res) {
  session(res, await service.login(req.body));
}
// export function logout(req, res) {
//   res.clearCookie("gymflow", {
//     httpOnly: true,
//     sameSite: "lax",
//     secure: cookie.secure,
//   });
//   res.json({ ok: true });
// }

export function logout(req, res) {
  const { maxAge, expires, ...cookieOptions } = cookie;

  res.clearCookie("gymflow", cookieOptions);

  return res.status(200).json({ ok: true });
}
export async function me(req, res) {
  res.json(await service.me(req.auth));
}
