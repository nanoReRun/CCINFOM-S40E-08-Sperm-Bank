<script>
    // import all report types
    import Donations from './Donations';
    import Requests from './Requests';

    const INPUT_T = {
        PENDING: 'pending',
        DONATIONS: 'donations',
        REQUESTS: 'requests'
    };

    let current_input_type = $state(INPUT_T.PENDING);

    let { data } = $props(); // sql results from server
</script>

<a href="../">Back</a><br />

<button onclick={() => (current_input_type = INPUT_T.DONATIONS)}>
    Donations
</button>
<button onclick={() => (current_input_type = INPUT_T.REQUESTS)}>
    Requests
</button>