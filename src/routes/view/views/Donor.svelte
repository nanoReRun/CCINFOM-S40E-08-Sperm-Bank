<script lang="ts">
    import RecordSelector from '../../components/RecordSelector.svelte';
    import Row from '../../components/Row.svelte';
    import '../../global.css';

    let { donor_data } = $props();
</script>

<RecordSelector
    resultset={donor_data.data}
    table_name="donor_profiles"
    id_name="donor_id"
/>
<br />
