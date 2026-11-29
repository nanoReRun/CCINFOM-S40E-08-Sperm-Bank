<script>
    // import all report types
    import Donations from './reports/Donations.svelte';
    import Requests from './reports/Requests.svelte';

    const INPUT_T = {
        PENDING: 'pending',
        DONATIONS: 'donations',
        REQUESTS: 'requests'
    };

    let current_input_type = $state(INPUT_T.PENDING);

    let { data } = $props(); // sql results from server
</script>