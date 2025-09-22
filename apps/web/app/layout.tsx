export const metadata = { title: 'Investment Platform' };
export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body style={{ margin: 0, fontFamily: 'Inter, system-ui, sans-serif' }}>
        <div style={{ padding: 16, borderBottom: '1px solid #eee', display: 'flex', gap: 16 }}>
          <a href="/">Home</a>
          <a href="/deals">Deals</a>
          <a href="/admin">Admin</a>
        </div>
        <div style={{ padding: 24 }}>{children}</div>
      </body>
    </html>
  );
}
