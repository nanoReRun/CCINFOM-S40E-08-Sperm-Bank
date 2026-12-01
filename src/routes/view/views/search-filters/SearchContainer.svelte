<script lang="ts">
    import { page } from '$app/state';
    import { goto } from '$app/navigation';

    let filters_enabled = $state(false);
    let { SearchComponent } = $props();

    async function handleFilters() {
        filters_enabled = !filters_enabled;
    }
</script>

<div class="scrollable filter-container">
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
</div>

<style>
    .filter-container {
        width: 300px;
        background-color: floralwhite;
        max-height: 400px;
        overflow-y: auto;
        overflow-x: hidden;
        border: 1px solid var(--clr-black);
        margin: 10px 10px 10px 0;
    }
</style>
