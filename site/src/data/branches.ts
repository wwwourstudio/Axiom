import { readFileSync } from 'node:fs';

export interface Branch { branch: number; policy: number; accepted: number; total_overflow: number }
interface Round { contenders: Branch[]; passes_capacity: boolean }

const file = new URL('../../../evidence/neo-chip-routing/adaptec1/round8.json', import.meta.url);
const round = JSON.parse(readFileSync(file, 'utf8')) as Round;

/** Total overflow every branch of round 8 started from. */
export const START_OVERFLOW = 249602;
export const MERGED_OVERFLOW = 230090;
export const branches: Branch[] = round.contenders;
export const roundPasses: boolean = round.passes_capacity;
