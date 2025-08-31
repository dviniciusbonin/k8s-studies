import dotenv from "dotenv";
import express from "express";
import logger from "./logger.js";
import client from "prom-client";

dotenv.config();

const app = express();

const collectDefaultMetrics = client.collectDefaultMetrics;
collectDefaultMetrics();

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

app.get("/metrics", async (_req, res) => {
  res.set("Content-Type", client.register.contentType);
  res.end(await client.register.metrics());
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});
