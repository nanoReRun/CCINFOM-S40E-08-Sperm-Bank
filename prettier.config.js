/** @type {import("prettier").Config} */
const config = {
    semi: true,
    singleQuote: true,
    tabWidth: 4,
    useTabs: false,
    trailingComma: 'none',
    plugins: ['prettier-plugin-svelte'],
    overrides: [{ files: ['*.svelte', '*.?s'], options: { parser: 'svelte' } }]
};

export default config;
