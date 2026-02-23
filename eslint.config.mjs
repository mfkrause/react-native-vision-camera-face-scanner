import { defineConfig, globalIgnores } from 'eslint/config';

import baseConfig from '@repo/eslint-config/react.mjs';

export default defineConfig([
  globalIgnores(['build/*']),
  ...baseConfig,
  {
    rules: {
      'import/namespace': 'off',
    },
  },
]);
