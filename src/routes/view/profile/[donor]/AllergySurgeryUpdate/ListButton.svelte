<script>
    import ValueClean from '../../../../components/ValueClean.svelte';
    let { value, col_name, table_name, donor_id, auth_level } = $props();
</script>

<div class="row">
    <form method="POST" action="?/deleteMedical">
        <input type="hidden" name="table_name" value={table_name} />
        <input type="hidden" name="donor_id" value={donor_id} />
        <input type="hidden" name="col_name" value={col_name} />
        <input type="hidden" name="field" {value} />
        <text><ValueClean cell={value} /></text>
        {#if auth_level >= 2}
            <button>Delete</button>
        {/if    }
    </form>
</div>
