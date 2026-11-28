<script>
    // import all form types
    import Donor from './forms/Donor.svelte';
    import Vial from './forms/Vial.svelte';
    import Request from './forms/Request.svelte';
    import Recipient from './forms/Recipient.svelte';

    const INPUT_T = {
        PENDING: 'pending',
        DONOR: 'donor',
        VIAL: 'vial',
        REQUEST: 'request',
        RECIPIENT: 'recipient'
    };

    let current_input_type = $state(INPUT_T.PENDING);

    let { data } = $props(); // sql results from server
</script>

<a href="../">Back</a><br />

<button onclick={() => (current_input_type = INPUT_T.DONOR)}>
    Sperm Donor and Medical History
</button>
<button onclick={() => (current_input_type = INPUT_T.VIAL)}>
    Sperm Vial
</button>
<button onclick={() => (current_input_type = INPUT_T.REQUEST)}>
    Request
</button>
<button onclick={() => (current_input_type = INPUT_T.RECIPIENT)}>
    Recipient
</button>

<p>Type: {current_input_type}</p>

<br /><br />

{#if current_input_type === INPUT_T.DONOR}
    <Donor />
{:else if current_input_type === INPUT_T.VIAL}
    <Vial donor_data={data.data.donors} />
{:else if current_input_type === INPUT_T.REQUEST}
    <Request
        donor_data={data.data.donors}
        recipient_data={data.data.recipients}
    />
{:else if current_input_type === INPUT_T.RECIPIENT}
    <Recipient />
{/if}
