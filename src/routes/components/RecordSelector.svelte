<script lang="ts">
    import Row from './Row.svelte';
    import '../global.css';
    let { resultset, id_name } = $props();

    // separating records and fields
    let records = $derived(resultset.data);
    let fields = $derived(resultset.fields);
    $inspect(records, fields);

    let cols = $derived(Object.keys(fields ?? []).length + 1);

    $inspect(Object.keys(records[0]).length);
    $inspect(cols);

    function intoHeader(names: string[]) {
        names.pop();
        return [''].concat(names);
    }
</script>

<!-- TODO make this more beautiful -->
<div class="record-display">
    <div class="container header" style:--col_count={cols}>
        <Row row={intoHeader(Object.keys(fields ?? []))} />
    </div>
    <div class="scrollable container" style:--col_count={cols}>
        {#each records as row}
            {#if row.is_deleted === 0}
                <div class="cell">
                    <input
                        type="checkbox"
                        id="data_{row[id_name]}"
                        name="ids"
                        value={row[id_name]}
                        class="nondata"
                        form="bulk-form"
                    />
                </div>

                <!-- make link clickable if it is for donor_profiles -->
                <Row {row} {fields} />
            {/if}
        {/each}
    </div>
</div>

<style>
    .record-display {
        width: 65vw;
        display: block;
        box-sizing: border-box;
    }

    .container {
        --col_count: 4;
        display: grid;
        grid-template-columns: 2vw repeat(
                calc(var(--col_count) - 2),
                minmax(0, 1fr)
            );
        padding: 5px;
        outline: 1px solid var(--clr-black);
        scrollbar-gutter: stable;
    }

    .nondata {
        width: 1.5vw;
        height: 1.2vh;
    }

    .header {
        padding-right: 20px;
    }

    .record-display {
        margin: 10px;
        background-color: floralwhite;
    }
</style>
