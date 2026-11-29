<script lang="ts">
    import RecordSelector from '../../components/RecordSelector.svelte';

    let { vial_data } = $props();
</script>

<RecordSelector
    resultset={vial_data.data}
    table_name="sperm_vials"
    id_name="donation_id"
/>
