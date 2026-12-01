<script>
    import ValueClean from '../../../../components/ValueClean.svelte';
    let { value, col_name, table_name, donor_id } = $props();
    $inspect(value);
</script>

<div class="row">
    <form method="POST" action="?/deleteMedical">
        <input type="hidden" name="table_name" value={table_name} />
        <input type="hidden" name="donor_id" value={donor_id} />
        <input type="hidden" name="col_name" value={col_name} />
        <input type="hidden" name="field" {value} />
        <text><ValueClean cell={value} /></text>
        <button>Delete</button>
    </form>
</div>
