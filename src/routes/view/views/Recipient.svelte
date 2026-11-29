<script lang="ts">
    import RecordSelector from '../../components/RecordSelector.svelte';

    let { recipient_data } = $props();
</script>

<RecordSelector
    resultset={recipient_data.data}
    table_name="recipients"
    id_name="recipient_id"
/>
