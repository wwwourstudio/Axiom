import { fileURLToPath } from 'node:url';
import { build } from './build.ts';
import { serve } from './server.ts';
await build();
const { url } = await serve(fileURLToPath(new URL('dist', import.meta.url)), Number(process.env.PORT ?? 4173));
console.log(`Axiom site: ${url}`);
