async function getDeals() {
  const res = await fetch(process.env.NEXT_PUBLIC_API_BASE + '/deals', { cache: 'no-store' });
  if (!res.ok) throw new Error('Failed to fetch deals');
  return res.json();
}

export default async function DealsPage() {
  const deals = await getDeals();
  return (
    <div>
      <h1>Deals</h1>
      {!deals.length && <p>No deals yet.</p>}
      <div style={{ display: 'grid', gap: 16, gridTemplateColumns: 'repeat(auto-fill, minmax(280px, 1fr))' }}>
        {deals.map((d: any) => (
          <a key={d.id} href={`/deals/${d.slug}`} style={{ border: '1px solid #eee', borderRadius: 12, padding: 16 }}>
            <h3>{d.title}</h3>
            <p>{d.summary}</p>
            <p><b>Sector:</b> {d.sector} - <b>Country:</b> {d.country}</p>
          </a>
        ))}
      </div>
    </div>
  );
}
