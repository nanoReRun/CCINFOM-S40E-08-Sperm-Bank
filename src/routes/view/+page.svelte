<script lang="ts">
    import { goto } from '$app/navigation';
    // import all form types
    import Donor from './views/Donor.svelte';
    import Vial from './views/Vial.svelte';
    import Request from './views/Request.svelte';
    import Recipient from './views/Recipient.svelte';
    import MedicalHistories from './views/MedicalHistories.svelte';

    const INPUT_T = {
        PENDING: 'pending',
        DONOR: 'donor',
        VIAL: 'vial',
        REQUEST: 'request',
        RECIPIENT: 'recipient',
        MEDICAL: 'medical'
    };

    let current_input_type = $state(INPUT_T.PENDING);
    let data = $props();
    let record_data = $derived(data);

    async function loadTable(table_name: string) {
        await goto('?table_name=' + table_name);
    }
</script>

<a href="../">Back</a><br />

<button
    onclick={() => {
        current_input_type = INPUT_T.DONOR;
        loadTable('donor_profiles');
    }}
>
    Sperm Donor and Medical History
</button>
<button
    onclick={() => {
        current_input_type = INPUT_T.VIAL;
        loadTable('sperm_vials');
    }}
>
    Sperm Vial
</button>
<button
    onclick={() => {
        current_input_type = INPUT_T.REQUEST;
        loadTable('sperm_requests');
    }}
>
    Request
</button>
<button
    onclick={() => {
        current_input_type = INPUT_T.RECIPIENT;
        loadTable('recipients');
    }}
>
    Recipient
</button>
<button
    onclick={() => {
        current_input_type = INPUT_T.MEDICAL;
        loadTable('medical_histories');
    }}
>
    Medical Histories
</button>

<p>Type: {current_input_type}</p>

<br /><br />

{#if current_input_type === INPUT_T.DONOR}
    <Donor donor_data={record_data} />
{:else if current_input_type === INPUT_T.VIAL}
    <Vial vial_data={record_data} />
{:else if current_input_type === INPUT_T.REQUEST}
    <Request request_data={record_data} />
{:else if current_input_type === INPUT_T.RECIPIENT}
    <Recipient recipient_data={record_data} />
{:else if current_input_type === INPUT_T.MEDICAL}
    <MedicalHistories mh_data={record_data} />
{/if}
