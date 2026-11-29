<script lang="ts">
    import { page } from '$app/state';
    import { goto } from '$app/navigation';

    let filters_enabled = $state(false);
    let { SearchComponent } = $props();

    async function handleFilters() {
        filters_enabled = !filters_enabled;
    }
</script>

<button onclick={handleFilters}>
    {#if filters_enabled}
        Disable Filters
    {:else}
        Enable Filters
    {/if}
</button>

{#if filters_enabled}
    <form method="GET">
        <!-- keep table_name in GET -->
        {#each page.url.searchParams.entries() as [key, value]}
            {#if key === 'table_name'}
                <input type="hidden" name={key} {value} />
            {/if}
        {/each}

        <SearchComponent />
    </form>
{/if}
