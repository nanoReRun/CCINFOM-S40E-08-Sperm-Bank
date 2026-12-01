<script lang="ts">
    import RecordSelector from '../../components/RecordSelector.svelte';
    import MedicalHistorySearch from './search-filters/MedicalHistorySearch.svelte';
    import SearchContainer from './search-filters/SearchContainer.svelte';

    let { mh_data } = $props();
</script>

<div class="row-container">
    <RecordSelector
        resultset={mh_data.data}
        table_name="medical_histories"
        id_name="donor_id"
    />
    <SearchContainer SearchComponent={MedicalHistorySearch} />
</div>

<style>
    .row-container {
        display: flex;
        justify-content: space-between;
        flex-direction: rows;
    }
</style>
