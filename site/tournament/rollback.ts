import { fileURLToPath } from 'node:url';
import { rollback } from './store.ts';
const arg = process.argv[2];
if (arg !== undefined && !/^\d+$/.test(arg)) { console.error('Give a version number, or nothing to go back one version.'); process.exit(1); }
try { console.log(`Restored version ${rollback(fileURLToPath(new URL('.', import.meta.url)), arg ? Number(arg) : undefined).version}. Run "npm run build" to see it.`); }
catch (e) { console.error((e as Error).message); process.exit(1); }
