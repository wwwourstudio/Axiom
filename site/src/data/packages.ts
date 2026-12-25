export interface Plan { name: string; line: string; shape: string; includes: string[]; useCase: string; evidence: string }
export const plans: Plan[] = [
  { name: 'Single worker', line: 'One specialist on the shared engine.', shape: '1 specialist', includes: ['One specialist from the catalog', 'The shared engine', 'Its own notes and permissions'], useCase: 'One narrow, checkable task', evidence: 'Demonstrated for each specialist, within its listed limits' },
  { name: 'Mixed crew', line: 'Several specialists that hand work to each other.', shape: 'Up to 5 specialists', includes: ['Any mix from the catalog', 'The shared engine', 'Separate notes and permissions for each'], useCase: 'A project that crosses domains', evidence: 'Specialists have shared one runtime. Working together on a real project is untested' },
  { name: 'Coordinated team', line: 'Ten workers with one JEPA teacher.', shape: '10 workers and 1 teacher', includes: ['Ten workers on one shared base', 'One JEPA teacher', 'Shared notes with separate permissions'], useCase: 'Splitting one large problem into parts', evidence: 'Ten workers ran one after another from one base, and passed 10 of 10 known exercises. The teacher has not been promoted' },
];
/** From handoffs/0019 and 0021. */
export const sharing = { shared: 4864, separate: 23040 };
