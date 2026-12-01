<script lang="ts">
    import RecordSelector from '../../components/RecordSelector.svelte';
    import RecipientSearch from './search-filters/RecipientSearch.svelte';
    import SearchContainer from './search-filters/SearchContainer.svelte';

    let { recipient_data } = $props();
</script>

<div class="row-container">
    <RecordSelector
        resultset={recipient_data.data}
        table_name="recipients"
        id_name="recipient_id"
    />
    <SearchContainer SearchComponent={RecipientSearch} />
</div>

<style>
    .row-container {
        display: flex;
        justify-content: space-between;
        flex-direction: rows;
    }
</style>
