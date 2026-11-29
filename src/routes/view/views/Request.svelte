<script lang="ts">
    import RecordSelector from '../../components/RecordSelector.svelte';
    import RequestSearch from './search-filters/RequestSearch.svelte';
    import SearchContainer from './search-filters/SearchContainer.svelte';

    let { request_data } = $props();
</script>

<SearchContainer SearchComponent={RequestSearch} />

<RecordSelector
    resultset={request_data.data}
    table_name="sperm_requests"
    id_name="request_id"
/>
