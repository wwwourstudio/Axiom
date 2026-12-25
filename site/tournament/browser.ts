import type { Browser } from 'playwright';
/** Uses an installed Playwright. Set CHROMIUM_PATH to use a specific Chromium. */
export async function launch(): Promise<Browser> {
  const { chromium } = await import('playwright').then((m) => m.default ?? m);
  return chromium.launch({ executablePath: process.env.CHROMIUM_PATH, args: ['--use-gl=angle', '--use-angle=swiftshader', '--enable-unsafe-swiftshader'] });
}
