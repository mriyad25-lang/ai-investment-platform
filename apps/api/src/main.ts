import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import { createServer } from './server';

const app = express();
app.use(express.json());
app.use(cors({ origin: process.env.CORS_ORIGIN?.split(',') || '*' }));

createServer(app);

const port = process.env.API_PORT ? Number(process.env.API_PORT) : 4000;
app.listen(port, () => {
  console.log(`API listening on http://localhost:${port}`);
});
