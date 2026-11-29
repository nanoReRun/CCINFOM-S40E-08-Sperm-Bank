<script lang="ts">
    import RecordSelector from '../../components/RecordSelector.svelte';
    import RecipientSearch from './search-filters/RecipientSearch.svelte';
    import SearchContainer from './search-filters/SearchContainer.svelte';

    let { recipient_data } = $props();
</script>

<SearchContainer SearchComponent={RecipientSearch} />

<RecordSelector
    resultset={recipient_data.data}
    table_name="recipients"
    id_name="recipient_id"
/>
