<script>
    // import all form types
    import Donor from './forms/Donor.svelte';
    import Vial from './forms/Vial.svelte';
    import Request from './forms/Request.svelte';
    import Recipient from './forms/Recipient.svelte';
    import sperm from '#lib/assets/sperm.png';

    const INPUT_T = {
        PENDING: 'pending',
        DONOR: 'donor',
        VIAL: 'vial',
        REQUEST: 'request',
        RECIPIENT: 'recipient'
    };

    let current_input_type = $state(INPUT_T.PENDING);
    let current_button = $state(INPUT_T.PENDING);

    let { data } = $props(); // sql results from server

    function displaySperm(button) {
        if (current_input_type == INPUT_T.PENDING) {
            return current_button == button;
        } else {
            return current_input_type == button;
        }
    }
</script>

<div class="main-container">
    <div class="page-header">
        <text>Encode</text>
    </div>
    <div class="sub-container">
        <div class="button-col">
            <div class="button-row">
                <img
                    src={sperm}
                    class={[
                        'sperm',
                        { 'sperm-hide': !displaySperm(INPUT_T.DONOR) }
                    ]}
                />
                <button
                    onclick={() => (current_input_type = INPUT_T.DONOR)}
                    onmouseenter={() => (current_button = INPUT_T.DONOR)}
                    onmouseleave={() => (current_button = INPUT_T.DONOR)}
                >
                    Sperm Donor
                </button>
            </div>
            <div class="button-row">
                <img
                    src={sperm}
                    class={[
                        'sperm',
                        { 'sperm-hide': !displaySperm(INPUT_T.VIAL) }
                    ]}
                    name="sperm1"
                />
                <button
                    onclick={() => (current_input_type = INPUT_T.VIAL)}
                    onmouseenter={() => (current_button = INPUT_T.VIAL)}
                    onmouseleave={() => (current_button = INPUT_T.VIAL)}
                >
                    Sperm Vial
                </button>
            </div>
            <div class="button-row">
                <img
                    src={sperm}
                    class={[
                        'sperm',
                        { 'sperm-hide': !displaySperm(INPUT_T.REQUEST) }
                    ]}
                    name="sperm1"
                />
                <button
                    onclick={() => (current_input_type = INPUT_T.REQUEST)}
                    onmouseenter={() => (current_button = INPUT_T.REQUEST)}
                    onmouseleave={() => (current_button = INPUT_T.REQUEST)}
                >
                    Request
                </button>
            </div>
            <div class="button-row">
                <img
                    src={sperm}
                    class={[
                        'sperm',
                        { 'sperm-hide': !displaySperm(INPUT_T.RECIPIENT) }
                    ]}
                    name="sperm1"
                />
                <button
                    onclick={() => (current_input_type = INPUT_T.RECIPIENT)}
                    onmouseenter={() => (current_button = INPUT_T.RECIPIENT)}
                    onmouseleave={() => (current_button = INPUT_T.RECIPIENT)}
                >
                    Recipient
                </button>
            </div>
        </div>

        <div class="input-form">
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
    </div>
</div>

<style>
    button {
        width: 200px;
        padding: 10px;
        margin: 20px 0px;
    }

    text {
        font-size: 50px;
    }

    .sperm {
        max-width: 100px;
        margin: 15px;
        transform: translateY(-1000px);
        filter: drop-shadow(0px 1000px 0 var(--clr-gray))
            drop-shadow(4px 4px 0 var(--clr-lightcyan));
    }

    .sperm-hide {
        opacity: 0%;
    }

    .input-form {
        margin: 0px auto;
    }

    .button-col button {
        font-size: 20px;
        display: flex;
        flex-direction: column;
    }

    .button-row {
        display: flex;
        flex-direction: row;
        align-items: center;
    }

    .page-header {
        padding: 30px;
        display: flex;
        flex-direction: column;
        gap: 10px;
    }

    .main-container {
        width: 70vw;
        margin: 0px auto 100px auto;
    }

    .sub-container {
        display: flex;
    }
</style>
