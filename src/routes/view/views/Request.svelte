<script lang="ts">
    import RecordSelector from '../../components/RecordSelector.svelte';
    import RequestSearch from './search-filters/RequestSearch.svelte';
    import SearchContainer from './search-filters/SearchContainer.svelte';

    let { request_data } = $props();
</script>

<div class="row-container">
    <RecordSelector
        resultset={request_data.data}
        table_name="sperm_requests"
        id_name="request_id"
    />

    <SearchContainer SearchComponent={RequestSearch} />
</div>

<style>
    .row-container {
        display: flex;
        justify-content: space-between;
        flex-direction: rows;
    }
</style>
