import js from '@eslint/js';
import react from 'eslint-plugin-react';

export default [
  { ignores: ['dist'] },
  js.configs.recommended,
  {
    files: ['**/*.{js,jsx}'],
    plugins: { react },
    languageOptions: {
      ecmaVersion: 2022,
      sourceType: 'module',
      parserOptions: { ecmaFeatures: { jsx: true } },
      globals: { document: 'readonly', console: 'readonly', process: 'readonly', __APP_VERSION__: 'readonly' },
    },
    rules: { 'react/jsx-uses-vars': 'error' },
  },
];
