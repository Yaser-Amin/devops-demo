import { versionLabel } from './label.js';

export default function App() {
  return (
    <main style={{ fontFamily: 'system-ui, sans-serif', padding: '3rem' }}>
      <h1>DevOps Demo: Teams A and B</h1>
      <p>{versionLabel(__APP_VERSION__)}</p>
    </main>
  );
}
