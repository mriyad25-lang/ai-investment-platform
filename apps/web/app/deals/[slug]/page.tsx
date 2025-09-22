type Deal = { id: string; title: string; summary: string; packages: any[]; };

async function getDeal(slug: string): Promise<Deal | null> {
  const res = await fetch(process.env.NEXT_PUBLIC_API_BASE + '/deals/' + slug, { cache: 'no-store' });
  if (res.status === 404) return null;
  if (!res.ok) throw new Error('Failed to fetch deal');
  return res.json();
}

export default async function DealPage({ params }: { params: { slug: string } }) {
  const deal = await getDeal(params.slug);
  if (!deal) return <div>Not found</div>;
  return (
    <div>
      <h1>{deal.title}</h1>
      <p>{deal.summary}</p>
      <h2>Packages</h2>
      <ul>
        {deal.packages.map((p: any) => (
          <li key={p.id}>
            <b>{p.name}</b> - min ticket: {p.minTicket} {p.maxTicket ? `, max ${p.maxTicket}` : ''}
          </li>
        ))}
      </ul>
    </div>
  );
}
