// import "dotenv/config";
// import express from "express";
// import cors from "cors";
// import helmet from "helmet";
// import cookieParser from "cookie-parser";
// import routes from "./routes/index.js";
// import { errorHandler } from "./middleware/error.js";
// const { FRONTEND_URL = "http://localhost:3000", PORT = 5000 } = process.env;
// const app = express();
// app.use(helmet());
// app.use(cors({ origin: FRONTEND_URL, credentials: true }));
// app.use(express.json({ limit: "100kb" }));
// app.use(cookieParser());
// app.use((req, res, next) => {
//   if (
//     !["GET", "HEAD", "OPTIONS"].includes(req.method) &&
//     req.get("origin") !== FRONTEND_URL
//   )
//     return res.status(403).json({ error: "Invalid origin" });
//   next();
// });
// app.use("/api", routes);
// app.use(errorHandler);
// app.listen(PORT, () => console.log(`GymFlow API on ${PORT}`));


import "dotenv/config";
import express from "express";
import cors from "cors";
import helmet from "helmet";
import cookieParser from "cookie-parser";
import routes from "./routes/index.js";
import { errorHandler } from "./middleware/error.js";

const {
  FRONTEND_URL = "http://localhost:3000",
  PORT = 5000,
} = process.env;

const app = express(); 
app.set("trust proxy", 1);

app.use(helmet());

app.use(
  cors({
    origin: FRONTEND_URL,
    credentials: true,
  })
);

app.use(express.json({ limit: "100kb" }));
app.use(cookieParser());

// Origin validation
app.use((req, res, next) => {
  if (
    !["GET", "HEAD", "OPTIONS"].includes(req.method) &&
    req.get("origin") !== FRONTEND_URL
  ) {
    return res.status(403).json({
      error: "Invalid origin",
    });
  }

  next();
});

// Root endpoint
app.get("/", (req, res) => {
  res.json({
    success: true,
    message: "GymFlow API is running",
  });
});

// API routes
app.use("/api", routes);

// Return JSON for unknown routes
app.use((req, res) => {
  res.status(404).json({
    success: false,
    error: "Route not found",
    path: req.originalUrl,
  });
});

// Error handling
app.use(errorHandler);

// Start server only outside Vercel
if (!process.env.VERCEL) {
  app.listen(PORT, () => {
    console.log(`GymFlow API on ${PORT}`);
  });
}

// Export for Vercel
export default app;