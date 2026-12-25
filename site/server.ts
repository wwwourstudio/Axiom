import { createServer, type Server } from 'node:http';
import { readFile } from 'node:fs/promises';
import { extname, normalize, join } from 'node:path';
const types: Record<string, string> = { '.html': 'text/html; charset=utf-8', '.css': 'text/css', '.js': 'text/javascript', '.svg': 'image/svg+xml', '.woff2': 'font/woff2' };
/** Serves one folder on this computer only. */
export const serve = (dir: string, port = 0): Promise<{ url: string; server: Server }> => new Promise((ok, fail) => {
  const server = createServer(async (req, res) => {
    try {
      const path = decodeURIComponent(new URL(req.url ?? '/', 'http://x').pathname);
      const file = join(dir, normalize(path === '/' ? '/index.html' : path));
      const body = await readFile(file);
      res.writeHead(200, { 'content-type': types[extname(file)] ?? 'application/octet-stream' }).end(body);
    } catch { res.writeHead(404).end('Not found'); }
  });
  server.once('error', fail);
  server.listen(port, '127.0.0.1', () => { const a = server.address(); ok({ url: `http://127.0.0.1:${typeof a === 'object' && a ? a.port : port}`, server }); });
});
