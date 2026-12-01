<script>
    import ListButton from './ListButton.svelte';
    import AddButton from './AddButton.svelte';

    let { data, col_name, table_name, donor_id, auth_level } = $props();
</script>

<div class="button-container">
    {#each data as row}
        <ListButton
            value={row[col_name]}
            {col_name}
            {table_name}
            {donor_id}
            {auth_level}
        />
    {/each}

    <AddButton {col_name} {table_name} {donor_id} />
</div>

<style>
    .button-container {
        flex-direction: row;
    }
</style>
