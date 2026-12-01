<script lang="ts">
    import { goto } from '$app/navigation';
    import { page } from '$app/state';

    import Donor from './views/Donor.svelte';
    import Vial from './views/Vial.svelte';
    import Request from './views/Request.svelte';
    import Recipient from './views/Recipient.svelte';
    import MedicalHistories from './views/MedicalHistories.svelte';
    import UpdateDelete from './UpdateDelete.svelte';

    const INPUT_T = {
        PENDING: 'pending',
        DONOR: 'donor_profiles',
        VIAL: 'sperm_vials',
        REQUEST: 'sperm_requests',
        RECIPIENT: 'recipients',
        MEDICAL: 'medical_histories'
    };

    let props = $props();
    let record_data = $derived(props);
    let auth_level = $derived(props.data.authlevel);
    let fields = $derived(
        record_data?.data?.fields ?? record_data?.fields ?? {}
    );

    let current_input_type = $state(
        page.url.searchParams.get('table_name') ?? 'pending'
    );
    let current_table = $derived(current_input_type);

    async function loadTable(table_name: string) {
        current_table = table_name;
        await goto('?table_name=' + table_name, { reset: false });
    }

    function hasPermissions() {
        // if has update/delete perms
        return auth_level >= 2;
    }
</script>

<div class="main-container">
    <div class="page-header">
        <text>View | Manage</text>
        <div class="button-row">
            <button
                onclick={() => {
                    current_input_type = INPUT_T.DONOR;
                    loadTable('donor_profiles');
                }}
            >
                Sperm Donor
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
        </div>
    </div>

    <div>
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

        <!-- allow modification of medical history ONLY on individual donor profiles -->
        {#if current_input_type !== INPUT_T.PENDING && current_input_type !== INPUT_T.MEDICAL}
            {#if hasPermissions()}<UpdateDelete {current_table} {fields} />{/if}

            {#if props.form?.error}<p>{props.form.error}</p>{/if}
        {/if}
    </div>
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
