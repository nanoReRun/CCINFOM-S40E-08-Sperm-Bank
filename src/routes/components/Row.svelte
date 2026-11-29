<script lang="ts">
    import Cell from './Cell.svelte';

    let { row, fields = [{}] } = $props();
    let row_data = $derived(Object.values(row));
    let col_types = $derived(Object.values(fields));
    let col_names = $derived(Object.keys(fields));

    function getHyperlink() {
        if (col_names[0] === 'donor_id') {
            return './view/profile/' + row_data[0];
        }
        return '';
    }
</script>

<a class="grid-row" href={getHyperlink()}>
    {#each row_data as col, idx}
        {#if col_names[idx] !== 'is_deleted'}
            <div class="cell">
                <Cell cell={col} type={col_types[idx]} />
            </div>
        {/if}
    {/each}
</a>

<style>
    .grid-row {
        display: contents;
    }
</style>
