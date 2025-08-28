import dotenv from "dotenv";
import express from "express";
import logger from "./logger.js";

dotenv.config();

const app = express();

app.use(logger);

app.get("/", (_req, res) => {
  res.json({ message: process.env.MESSAGE });
});

app.get("/health", (_req, res) => {
  const healthCheck = {
    status: "UP",
    time: new Date().toISOString(),
  };

  res.json(healthCheck);
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});
