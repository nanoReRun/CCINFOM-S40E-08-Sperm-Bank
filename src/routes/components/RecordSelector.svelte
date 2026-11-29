<script lang="ts">
    import Row from './Row.svelte';
    let { resultset, table_name, id_name } = $props();

    // separating records and fields
    let records = $derived(resultset.data);
    let fields = $derived(resultset.fields);

    const cols = $derived(Object.keys(records[0]).length + 1);

    // console.log(records);

    function intoHeader(names: string[]) {
        names.pop();
        return [''].concat(names);
    }
</script>

<!-- TODO make this more beautiful -->
<div class="container header" style:--col_count={cols}>
    <Row row={intoHeader(Object.keys(fields))} />
</div>
<div class="scrollable container" style:--col_count={cols}>
    {#each records as row}
        {#if row.is_deleted === 0}
            <div class="cell">
                <input
                    required
                    type="checkbox"
                    id="data_{row[id_name]}"
                    name={[id_name]}
                    value={row[id_name]}
                    class="nondata"
                />
            </div>

            <!-- make link clickable if it is for donor_profiles -->
            <Row {row} {fields} />
        {/if}
    {/each}
</div>

<style>
    .container {
        --col_count: 4;
        display: grid;
        grid-template-columns: 2vw repeat(
                calc(var(--col_count) - 2),
                minmax(0, 1fr)
            );
        padding: 5px;
        outline: 1px solid #000000;
        scrollbar-gutter: stable;
    }

    .nondata {
        width: 1.5vw;
        height: 1.5vh;
    }

    .header {
        padding-right: 20px;
    }
</style>
