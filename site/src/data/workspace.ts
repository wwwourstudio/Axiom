export const sample = {
  agents: [
    { id: 'math', name: 'Proof checker', role: 'Mathematical verification', state: 'Running', task: 'Bounds for the pump model' },
    { id: 'code', name: 'Rust helper', role: 'Software engineering', state: 'Waiting for you', task: 'Read the parser module' },
    { id: 'chip', name: 'Router', role: 'Chip routing', state: 'Idle', task: 'No task' },
  ],
  jobs: [
    { id: 'J-104', name: 'Check 12 pump bounds', agent: 'Proof checker', state: 'Running', done: 7, total: 12 },
    { id: 'J-103', name: 'Match parser tasks to routines', agent: 'Rust helper', state: 'Waiting for you', done: 0, total: 6 },
    { id: 'J-102', name: 'Route the sensor board sample', agent: 'Router', state: 'Finished', done: 1, total: 1 },
  ],
  results: [
    { id: 'R-31', name: 'Sensor board sample', verdict: 'short', note: 'All nets connected. 42 edges are over capacity.' },
    { id: 'R-30', name: 'Valve timing bound', verdict: 'passed', note: 'Accepted by Lean with standard axioms.' },
  ],
  notes: [
    { title: 'Pump model', body: 'Keep the pressure bound strict. The supplier sheet rounds up.' },
    { title: 'Parser module', body: 'Read only for now. Ask before running anything.' },
  ],
  permissions: [
    { id: 'read', label: 'Read project files', on: true },
    { id: 'run', label: 'Run checks on this computer', on: true },
    { id: 'write', label: 'Change project files', on: false },
    { id: 'network', label: 'Use the network', on: false },
  ],
  budget: { used: 3.2, limit: 8, byAgent: [['Proof checker', 1.9], ['Router', 1.3], ['Rust helper', 0]] },
  request: { agent: 'Rust helper', ask: 'wants to read 4 files in the parser module', boundary: 'It cannot change files or use the network.' },
} as const;
