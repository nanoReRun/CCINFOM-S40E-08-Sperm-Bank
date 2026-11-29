<script lang="ts">
    import RecordSelector from '../../components/RecordSelector.svelte';

    let { request_data } = $props();
</script>

<RecordSelector
    resultset={request_data.data}
    table_name="sperm_requests"
    id_name="request_id"
/>
