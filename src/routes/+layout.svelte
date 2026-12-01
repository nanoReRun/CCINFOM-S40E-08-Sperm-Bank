<script lang="ts">
    import favicon from '#lib/assets/favicon.svg';
    import type { LayoutProps } from './$types';
    import Header from './Header.svelte';

    let { data, children }: LayoutProps = $props();
</script>

<svelte:head>
    <link rel="icon" href={favicon} />
</svelte:head>

<Header {data}></Header>

{@render children()}

<style>
    
</style>
