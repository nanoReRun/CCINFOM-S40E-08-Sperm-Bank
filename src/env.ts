import { defineEnvVars } from '@sveltejs/kit/env';

export const variables = defineEnvVars({
    DB_HOST: {},
    DB_PORT: {},
    DB_USER: {},
    DB_PASSWORD: {},
    DB_NAME: {}
});
