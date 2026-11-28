<script>
    let { records, table_name, id_name } = $props();

    // console.log(records);
</script>

<!-- TODO make this more beautiful -->
<div class="scrollable container">
    {#each records as row}
        <div>
            <input
                required
                type="radio"
                id="data_{row.id_name}"
                name={[id_name]}
                value={row[id_name]}
            />
            <label for="data_{row.id_name}">
                {row[id_name]}
            </label><br />
            <label for="data_{row.id_name}">
                {row.first_name}
                {row.middle_name}
                {row.last_name}
            </label>
        </div>
    {/each}
</div>

<style>
    .container {
        display: grid;
        grid-template-columns: auto auto;
        padding: 5px;
        outline: 1px solid #000000;
    }
</style>
