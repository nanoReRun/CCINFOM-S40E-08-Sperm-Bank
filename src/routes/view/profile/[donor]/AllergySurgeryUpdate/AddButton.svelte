<script>
    import StringInput from '../../../../encode/forms/encoders/StringInput.svelte';

    let { col_name, table_name, donor_id } = $props();

    let adding_data = $state(false);
</script>

{#if adding_data}
    <form method="POST" action="?/addMedical">
        <input type="hidden" name="table_name" value={table_name} />
        <input type="hidden" name="donor_id" value={donor_id} />
        <input type="hidden" name="col_name" value={col_name} />
        <StringInput id={col_name} name={col_name} />
        <button onclick={() => (adding_data = false)}>Cancel</button>
        <button type="submit">Submit</button>
    </form>
{:else}
    <button onclick={() => (adding_data = true)}>Add</button>
{/if}
