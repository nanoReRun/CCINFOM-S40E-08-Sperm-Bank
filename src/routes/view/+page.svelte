<script lang="ts">
    import { goto } from '$app/navigation';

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

    let props = $props();
    let record_data = $derived(props);
	let field_keys = $derived(
		Object.keys(record_data?.data?.fields ?? record_data?.fields ?? {})
        .filter((col) => col !== 'is_deleted')
	);

    let current_input_type = $state(INPUT_T.PENDING);
    let current_table = $state('');

    async function loadTable(table_name: string) {
        current_table = table_name;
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

    <!-- Need help refactoring this -->
    {#if current_input_type !== INPUT_T.PENDING}
        <form id="bulk-form" method="POST">
            <input type="hidden" name="table_name" value={current_table} />

            <br />
            <select id="field-select" name="field" required>
				<option value="">--Column to update--</option>
				{#each field_keys as col}
					<option value={col}>{col}</option>
				{/each}
			</select>
            <input name="value" placeholder="new value" />

            {#if current_input_type === INPUT_T.DONOR}
                <button formaction="?/updateDonor">Update selected</button>
                <button
                formaction="?/deleteDonor"
                onclick={(e) => {
                    if (!confirm('Delete the selected records?')) e.preventDefault();
                }}
            >
                Delete selected
            </button>
            {:else if current_input_type === INPUT_T.VIAL}
                <button formaction="?/updateVial">Update selected</button>
                <button
                formaction="?/deleteVial"
                onclick={(e) => {
                    if (!confirm('Delete the selected records?')) e.preventDefault();
                }}
            >
                Delete selected
            </button>
            {:else if current_input_type === INPUT_T.REQUEST}
                <button formaction="?/updateRequest">Update selected</button>
                <button
                formaction="?/deleteRequest"
                onclick={(e) => {
                    if (!confirm('Delete the selected records?')) e.preventDefault();
                }}
            >
                Delete selected
            </button>
            {:else if current_input_type === INPUT_T.RECIPIENT}
                <button formaction="?/updateRecipient">Update selected</button>
                <button
                formaction="?/deleteRecipient"
                onclick={(e) => {
                    if (!confirm('Delete the selected records?')) e.preventDefault();
                }}
            >
                Delete selected
            </button>
            {/if}

            

            {#if props.form?.error}<p>{props.form.error}</p>{/if}
        </form>
    {/if}