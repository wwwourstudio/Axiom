import { layout, traces } from '../lib/traces.ts';

const VERT = `attribute vec2 p; attribute vec4 a; uniform vec2 size; varying vec4 v; varying vec2 xy;
void main(){ v=a; xy=p; vec2 c=p/size*2.-1.; gl_Position=vec4(c.x,-c.y,0.,1.); }`;
// v = (across, distance along, route length, route id). A negative id marks the core quad.
const FRAG = `precision highp float; varying vec4 v; varying vec2 xy; uniform float t; uniform vec2 core; uniform float coreSize; uniform float hot;
float hash(vec2 q){ return fract(sin(dot(q,vec2(41.3,289.1)))*43758.5); }
float box(vec2 q,float b,float r){ vec2 d=abs(q)-b+r; return length(max(d,0.))+min(max(d.x,d.y),0.)-r; }
void main(){
  vec3 silver=vec3(.56,.64,.74), blue=vec3(.30,.55,1.), hi=vec3(.80,.89,1.);
  if(v.w<0.){
    vec2 q=xy-core; float h=coreSize*.5; float d=box(q,h,h*.2);
    float glow=exp(-max(d,0.)/(h*.42))*.34*(.88+.12*sin(t*.9));
    float body=1.-smoothstep(-.7,.7,d);
    float n=7.; vec2 g=(q/h*.5+.5)*n*1.16-n*.08; vec2 id=floor(g), f=fract(g)-.5;
    float inside=step(0.,id.x)*step(id.x,n-1.)*step(0.,id.y)*step(id.y,n-1.);
    float cell=(1.-smoothstep(.30,.36,max(abs(f.x),abs(f.y))))*inside;
    float s=hash(id); float wave=.5+.5*sin(t*(.5+s*.8)+s*6.28);
    float mid=exp(-dot(q,q)/(h*h*.55));
    vec3 cells=mix(blue*.35,hi,clamp(wave*wave*.55+mid*.55,0.,1.));
    float edge=1.-smoothstep(0.,1.6,abs(d+.8));
    vec3 col=mix(vec3(.07,.10,.15),cells,cell); col=mix(col,hi*.9,edge*.8);
    float a=max(body,glow); gl_FragColor=vec4(mix(blue,col,body)*a,a); return;
  }
  float w=1.-smoothstep(.6,1.4,abs(v.x));
  float halo=exp(-v.x*v.x*.09);
  float len=v.z; float phase=fract(t*.085+hash(vec2(v.w,3.))); float head=phase*(len+260.)-20.;
  float d=head-v.y; float pulse=d>0.?exp(-d/70.):exp(d/5.);
  float near=exp(-v.y/140.);
  float on=step(abs(v.w-hot),.1);
  vec3 col=mix(silver,blue,clamp(near+on,0.,1.)); col=mix(col,hi,clamp(pulse+on*.6,0.,1.));
  float a=w*(.34+.36*near+pulse*.7+on*.6)+halo*(pulse*.30+on*.18);
  a=clamp(a,0.,1.); gl_FragColor=vec4(col*a,a);
}`;

export function stage(root: HTMLElement): void {
  const canvas = root.querySelector('canvas')!;
  const button = document.querySelector<HTMLButtonElement>('[data-motion]')!;
  const readout = document.querySelector<HTMLElement>('[data-readout]')!;
  const ports = [...root.querySelectorAll<HTMLElement>('.ports i')];
  const values = root.dataset.values!.split(',').map(Number);
  let hot = -1, draw = () => {};

  const point = (i: number) => {
    if (i === hot) return;
    ports[hot]?.classList.remove('is-hot');
    hot = i;
    ports[i]?.classList.add('is-hot');
    readout.textContent = i < 0 ? readout.dataset.default! : `${ports[i].dataset.branch}.`;
    draw();
  };
  root.addEventListener('pointermove', (e) => {
    const box = ports[0].parentElement!.getBoundingClientRect();
    const i = Math.floor(((e.clientX - box.left) / box.width) * ports.length);
    point(e.clientY > box.top - 60 && i >= 0 && i < ports.length ? i : -1);
  });
  root.addEventListener('pointerleave', () => point(-1));

  const gl = canvas.getContext('webgl', { premultipliedAlpha: true, antialias: true });
  if (!gl) return;
  const shader = (type: number, src: string) => { const s = gl.createShader(type)!; gl.shaderSource(s, src); gl.compileShader(s); return s; };
  const prog = gl.createProgram()!;
  gl.attachShader(prog, shader(gl.VERTEX_SHADER, VERT));
  gl.attachShader(prog, shader(gl.FRAGMENT_SHADER, FRAG));
  gl.linkProgram(prog);
  if (!gl.getProgramParameter(prog, gl.LINK_STATUS)) return;
  gl.useProgram(prog);
  gl.enable(gl.BLEND);
  gl.blendFunc(gl.ONE, gl.ONE_MINUS_SRC_ALPHA);
  gl.bindBuffer(gl.ARRAY_BUFFER, gl.createBuffer());
  const attr = (name: string, n: number, offset: number) => { const i = gl.getAttribLocation(prog, name); gl.enableVertexAttribArray(i); gl.vertexAttribPointer(i, n, gl.FLOAT, false, 24, offset); };
  attr('p', 2, 0);
  attr('a', 4, 8);
  const u = (n: string) => gl.getUniformLocation(prog, n);
  const uT = u('t'), uHot = u('hot'), uSize = u('size'), uCore = u('core'), uCoreSize = u('coreSize');
  let count = 0, time = 7, last = 0, frame = 0, visible = true;

  const resize = () => {
    const { width, height } = root.getBoundingClientRect();
    if (!width || !height) return;
    const dpr = Math.min(devicePixelRatio, 2);
    canvas.width = width * dpr; canvas.height = height * dpr;
    gl.viewport(0, 0, canvas.width, canvas.height);
    const l = layout(width, height), data: number[] = [], R = 9;
    const quad = (a: number[], b: number[], c: number[], d: number[]) => data.push(...a, ...b, ...c, ...b, ...d, ...c);
    traces(values, l).forEach((t, id) => {
      const lens = t.slice(1).map((p, i) => Math.hypot(p.x - t[i].x, p.y - t[i].y));
      const total = lens.reduce((a, b) => a + b, 0);
      let at = 0;
      lens.forEach((len, i) => {
        const a = t[i], b = t[i + 1];
        if (len > 0.01) {
          const nx = (-(b.y - a.y) / len) * R, ny = ((b.x - a.x) / len) * R;
          quad([a.x + nx, a.y + ny, R, at, total, id], [a.x - nx, a.y - ny, -R, at, total, id], [b.x + nx, b.y + ny, R, at + len, total, id], [b.x - nx, b.y - ny, -R, at + len, total, id]);
        }
        at += len;
      });
    });
    const s = l.coreSize * 1.6, { x, y } = l.core;
    quad([x - s, y - s, 0, 0, 0, -1], [x + s, y - s, 0, 0, 0, -1], [x - s, y + s, 0, 0, 0, -1], [x + s, y + s, 0, 0, 0, -1]);
    count = data.length / 6;
    gl.bufferData(gl.ARRAY_BUFFER, new Float32Array(data), gl.STATIC_DRAW);
    gl.uniform2f(uSize, width, height);
    gl.uniform2f(uCore, x, y);
    gl.uniform1f(uCoreSize, l.coreSize);
    draw();
  };
  draw = () => {
    gl.uniform1f(uT, time); gl.uniform1f(uHot, hot < 0 ? -9 : hot);
    gl.clearColor(0, 0, 0, 0); gl.clear(gl.COLOR_BUFFER_BIT);
    gl.drawArrays(gl.TRIANGLES, 0, count);
  };

  const reduced = matchMedia('(prefers-reduced-motion: reduce)');
  let playing = !reduced.matches;
  const tick = (now: number) => {
    time += Math.min(0.05, (now - last) / 1000); last = now;
    draw();
    frame = requestAnimationFrame(tick);
  };
  const sync = () => {
    cancelAnimationFrame(frame);
    button.textContent = playing ? 'Pause motion' : 'Play motion';
    root.dataset.playing = playing ? 'on' : 'off';
    if (playing && visible) { last = performance.now(); frame = requestAnimationFrame(tick); }
  };
  button.hidden = false;
  button.addEventListener('click', () => { playing = !playing; sync(); });
  reduced.addEventListener('change', () => { playing = !reduced.matches; sync(); });
  new IntersectionObserver(([e]) => { visible = e.isIntersecting; sync(); }).observe(root);
  new ResizeObserver(resize).observe(root);
  canvas.addEventListener('webglcontextlost', () => { playing = false; sync(); button.hidden = true; root.classList.remove('has-shader'); });
  root.classList.add('has-shader');
  resize();
  sync();
}
