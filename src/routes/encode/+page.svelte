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

<div class="main-container">
    <div class="page-header">
        <text>Encode</text>
        <div class="button-row">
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
        </div>
    </div>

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
</div>

<style>
    text {
        font-size: 50px;
    }

    .button-row button {
        font-size: 30px;
    }

    .page-header {
        padding: 30px;
        display: flex;
        flex-direction: column;
        gap: 10px;
    }

    .main-container {
        width: 90vw;
        margin: 0px auto 100px auto;
    }
</style>
