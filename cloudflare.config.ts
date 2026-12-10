import {bindings, defineConfig} from 'cf/config';

export default defineConfig({
  worker: {
    name: 'recovery-site',
    compatibilityDate: '2024-08-21',
    compatibilityFlags: ['nodejs_compat', 'nodejs_compat_v2'],
    entrypoint: 'src/worker/index.ts',
    domains: ['recovery.evanpurkhiser.com'],
    env: {
      TELEGRAM_CHAT_ID: bindings.text('-722956237'),
    },
  },
});
