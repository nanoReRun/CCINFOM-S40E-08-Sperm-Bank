<script>
	const INPUT_T = {
		PENDING: 'pending',
		DONOR: 'donor',
		VIAL: 'vial',
		REQUEST: 'request',
		RECIPIENT: 'recipient'
	};

	let current_input_type = $state(INPUT_T.PENDING);
</script>

<button onclick={() => (current_input_type = INPUT_T.DONOR)}>
	Sperm Donor and Medical History
</button>
<button onclick={() => (current_input_type = INPUT_T.VIAL)}> Sperm Vial </button>
<button onclick={() => (current_input_type = INPUT_T.REQUEST)}> Request </button>
<button onclick={() => (current_input_type = INPUT_T.RECIPIENT)}> Recipient </button>

<a>Type: {current_input_type}</a>
