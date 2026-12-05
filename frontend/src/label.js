export function versionLabel(version) {
  if (!version || version === 'dev') return 'Development build';
  return `Release ${version}`;
}
