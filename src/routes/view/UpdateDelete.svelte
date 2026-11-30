<script>
    let { current_table = $bindable(), field_keys = $bindable() } = $props();
    import { page } from '$app/state';

    // i should really use regex for this
    function getPreviousQueries() {
        return page.url.searchParams
            .toString()
            .replaceAll('updateRows=', '')
            .replaceAll('deleteRows=', '')
            .replaceAll('&%2F', '');
    }
</script>

<form id="bulk-form" method="POST">
    <input type="hidden" name="table_name" value={current_table} />
    <!-- assume first field key is the primary key -->
    <input type="hidden" name="id_col_name" value={field_keys[0]} />

    <select id="field-select" name="field">
        <option value="">--Column to update--</option>
        {#each field_keys as col}
            <option value={col}>{col}</option>
        {/each}
    </select>

    <input name="value" placeholder="new value" />

    <button formaction="?{getPreviousQueries()}&/updateRows"
        >Update selected</button
    >
    <button
        formaction="?{getPreviousQueries()}&/deleteRows"
        onclick={(e) => {
            if (!confirm('Delete the selected records?')) e.preventDefault();
        }}
    >
        Delete selected
    </button>
</form>
