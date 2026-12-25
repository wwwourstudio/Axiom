export interface Score { failures: string[]; height: number; measureError: number }
/** The smallest gain that counts as real. */
export const margin = 0.01;

/**
 * A challenger wins only if it passes every check, is no worse on either measure,
 * and is at least 1% better on one. Ties stay with the champion.
 */
export function beats(challenger: Score, champion: Score): { wins: boolean; reason: string } {
  if (challenger.failures.length) return { wins: false, reason: `Failed checks: ${challenger.failures.join('; ')}` };
  if (champion.failures.length) return { wins: true, reason: 'The champion fails checks that the challenger passes' };
  const gain = (a: number, b: number) => (b === 0 ? 0 : (b - a) / b);
  const height = gain(challenger.height, champion.height), measure = gain(challenger.measureError, champion.measureError);
  const text = `height ${(height * 100).toFixed(1)}%, line length ${(measure * 100).toFixed(1)}% better`;
  if (challenger.height > champion.height || challenger.measureError > champion.measureError) return { wins: false, reason: `Worse on at least one measure (${text})` };
  if (Math.max(height, measure) < margin) return { wins: false, reason: `Gain is too small (${text})` };
  return { wins: true, reason: `Better or equal on both measures (${text})` };
}
export const combine = (scores: Score[]): Score => ({
  failures: [...new Set(scores.flatMap((s) => s.failures))],
  height: scores.reduce((n, s) => n + s.height, 0),
  measureError: scores.reduce((n, s) => n + s.measureError, 0) / Math.max(1, scores.length),
});
