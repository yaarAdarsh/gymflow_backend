// import "dotenv/config";
// export const JWT_SECRET = process.env.JWT_SECRET;
// if (!JWT_SECRET || JWT_SECRET.length < 32)
//   throw Error("Configure JWT_SECRET (32+ characters)");
// export const cookie = {
//   httpOnly: true,
//   sameSite: "lax",
//   secure: process.env.NODE_ENV === "production",
//   maxAge: 86400000,
// };


import "dotenv/config";

export const JWT_SECRET = process.env.JWT_SECRET;

if (!JWT_SECRET || JWT_SECRET.length < 32) {
  throw new Error("Configure JWT_SECRET (32+ characters)");
}

const isProduction = process.env.NODE_ENV === "production";

export const cookie = {
  httpOnly: true,
  sameSite: isProduction ? "none" : "lax",
  secure: isProduction,
  maxAge: 86400000,
  path: "/",
};