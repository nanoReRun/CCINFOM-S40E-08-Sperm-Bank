<script lang="ts">
    import RecordSelector from '../../components/RecordSelector.svelte';
    import VialSearch from './search-filters/VialSearch.svelte';
    import SearchContainer from './search-filters/SearchContainer.svelte';

    let { vial_data } = $props();
</script>

<div class="row-container">
    <RecordSelector
        resultset={vial_data.data}
        table_name="sperm_vials"
        id_name="donation_id"
    />

    <SearchContainer SearchComponent={VialSearch} />
</div>

<style>
    .row-container {
        display: flex;
        justify-content: space-between;
        flex-direction: rows;
    }
</style>
