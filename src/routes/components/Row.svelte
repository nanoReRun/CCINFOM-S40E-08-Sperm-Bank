<script lang="ts">
    import ValueClean from './ValueClean.svelte';

    let { row, fields = [{}] } = $props();
    let row_data = $derived(Object.values(row));
    let col_names = $derived(Object.keys(fields));

    function getHyperlink() {
        if (col_names[0] === 'donor_id') {
            return './view/profile/' + row_data[0];
        }
        return undefined;
    }
</script>

<div class="grid-row">
    <a class="grid-row" href={getHyperlink()}>
        {#each row_data as col, idx}
            {#if col_names[idx] !== 'is_deleted'}
                <div class="cell">
                    <ValueClean cell={col} />
                </div>
            {/if}
        {/each}
    </a>
</div>

<style>
    .grid-row {
        display: contents;
    }
</style>
