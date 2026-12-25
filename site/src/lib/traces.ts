export interface Point { x: number; y: number }
export interface TraceLayout { core: Point; coreSize: number; baseline: number; barMax: number; left: number; right: number; laneTop: number; laneBottom: number }

/** Where the core, lanes and bars sit for a given stage size, in pixels. */
export function layout(width: number, height: number): TraceLayout {
  const narrow = width < 860;
  const inset = narrow ? 20 : Math.max(20, (width - 1240) / 2);
  return {
    core: narrow ? { x: width / 2, y: 74 } : { x: width - inset - 190, y: Math.max(150, height * 0.22) },
    coreSize: narrow ? 92 : 148,
    baseline: height - 2,
    barMax: narrow ? 84 : 150,
    left: inset,
    right: width - inset,
    laneTop: narrow ? 146 : height - 278,
    laneBottom: narrow ? 236 : height - 184,
  };
}

/**
 * Orthogonal routes from the core to one port per value. The outermost wires on
 * each side turn first, so no two routes cross.
 */
export function traces(values: number[], l: TraceLayout): Point[][] {
  const n = values.length;
  const max = Math.max(...values);
  const slot = (l.right - l.left) / n;
  const pitch = (l.coreSize * 0.86) / Math.max(1, n - 1);
  const ports = values.map((_, i) => l.left + slot * (i + 0.5));
  const wires = values.map((_, i) => l.core.x - (pitch * (n - 1)) / 2 + pitch * i);
  const leftward = ports.map((p, i) => p < wires[i]);
  const leftCount = leftward.filter(Boolean).length;
  const rightCount = n - leftCount;
  const steps = Math.max(leftCount, rightCount, 1);
  return values.map((v, i) => {
    const rank = leftward[i] ? i : n - 1 - i;
    const lane = l.laneTop + ((l.laneBottom - l.laneTop) * rank) / steps;
    const run = Math.abs(ports[i] - wires[i]);
    const c = Math.min(8, run / 2);
    const dir = leftward[i] ? -1 : 1;
    const top = l.baseline - (v / max) * l.barMax;
    return [
      { x: wires[i], y: l.core.y + l.coreSize / 2 },
      { x: wires[i], y: lane - c },
      { x: wires[i] + dir * c, y: lane },
      { x: ports[i] - dir * c, y: lane },
      { x: ports[i], y: lane + c },
      { x: ports[i], y: top },
    ];
  });
}
