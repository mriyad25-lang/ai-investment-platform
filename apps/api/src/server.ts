import { Express, Request, Response } from 'express';
import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

export function createServer(app: Express) {
  app.get('/health', (_req: Request, res: Response) => {
    res.json({ ok: true });
  });

  app.get('/deals', async (_req: Request, res: Response) => {
    const deals = await prisma.deal.findMany({ include: { packages: true } });
    res.json(deals);
  });

  app.get('/deals/:slug', async (req: Request, res: Response) => {
    const deal = await prisma.deal.findFirst({ where: { slug: req.params.slug }, include: { packages: true } });
    if (!deal) return res.status(404).json({ error: 'Not found' });
    res.json(deal);
  });
}
