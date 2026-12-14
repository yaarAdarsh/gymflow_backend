export const fail = (message, status = 400) =>
  Object.assign(new Error(message), { status });
export const str = (v) => {
  if (typeof v !== "string" || !v.trim() || v.length > 250)
    throw fail("Required text is invalid");
  return v.trim();
};
export const num = (v, min = 0) => {
  if (v === "" || v == null || !Number.isFinite(Number(v)) || Number(v) < min)
    throw fail("Invalid number");
  return Number(v);
};
