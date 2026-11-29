<script lang="ts">
    import RecordSelector from '../../components/RecordSelector.svelte';
    import DonorSearch from './search-filters/DonorSearch.svelte';
    import SearchContainer from './search-filters/SearchContainer.svelte';

    let { donor_data } = $props();
</script>

<SearchContainer SearchComponent={DonorSearch} />

<RecordSelector
    resultset={donor_data.data}
    table_name="donor_profiles"
    id_name="donor_id"
/>
<br />
