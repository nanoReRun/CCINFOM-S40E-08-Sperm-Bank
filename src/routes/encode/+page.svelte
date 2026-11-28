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
</script>

<a href="../">Back</a><br />

<button onclick={() => (current_input_type = INPUT_T.DONOR)}>
	Sperm Donor and Medical History
</button>
<button onclick={() => (current_input_type = INPUT_T.VIAL)}> Sperm Vial </button>
<button onclick={() => (current_input_type = INPUT_T.REQUEST)}> Request </button>
<button onclick={() => (current_input_type = INPUT_T.RECIPIENT)}> Recipient </button>

<p>Type: {current_input_type}</p>

<br /><br />

{#if current_input_type === INPUT_T.DONOR}
	<Donor />
{:else if current_input_type === INPUT_T.VIAL}
	<Vial />
{:else if current_input_type === INPUT_T.REQUEST}
	<Request />
{:else if current_input_type === INPUT_T.RECIPIENT}
	<Recipient />
{/if}
