<script lang="ts">
    let { cell, type } = $props();

    function readable_str(str: any) {
        if (typeof str === 'string')
            return (
                str.charAt(0).toUpperCase() + str.replaceAll('_', ' ').slice(1)
            );
        return str;
    }
</script>

{#if type === 'DATE'}
    {cell !== null ? new Date(cell).toLocaleDateString('en-CA') : 'N/A'}
{:else}
    <!-- Make first letter uppercase then replace all underscores with spaces-->
    {readable_str(cell)}
{/if}
