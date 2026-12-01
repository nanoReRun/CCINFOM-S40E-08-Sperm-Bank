<script>
    import RecordSelector from '../components/RecordSelector.svelte';

    const INPUT = {
        PENDING: 'pending',
        DONATIONS: 'donations',
        REQUESTS: 'requests'
    };
    let input_type = $state(INPUT.PENDING);

    let { data, form } = $props(); // sql results from server

    const donations = $derived(form?.donations);
    const requests = $derived(form?.requests);
    // swap keys with values
    const donations_fields = $derived(form?.donations_fields);
    $inspect(donations, donations_fields);
    const requests_fields = $derived(form?.requests_fields);

    const DATE_LIMIT = new Date(Date.now);
</script>

<form method="POST" action="?/loadReport">
    <div>
        <label for="start_date">Start Date</label><br />
        <input
            required
            type="date"
            id="start_date"
            name="start_date"
            max={DATE_LIMIT}
        />
    </div>
    <div>
        <label for="end_date">End Date</label><br />
        <input required type="date" id="end_date" name="end_date" />
    </div>
    <br /><input type="submit" />
</form>

<br />

<button onclick={() => (input_type = INPUT.DONATIONS)}> Donations </button>
<button onclick={() => (input_type = INPUT.REQUESTS)}> Requests </button>

{#if input_type === INPUT.DONATIONS}
    <style>
        .container {
            display: grid;
            grid-template-columns: repeat(8, auto);
            padding: 3px;
            outline: 1px solid #000000;
        }
    </style>
    <div class="container">
        <RecordSelector
            resultset={{ data: donations, fields: donations_fields }}
            id_name="donor_id"
        />
    </div>
{:else if input_type === INPUT.REQUESTS}
    <style>
        .container {
            display: grid;
            grid-template-columns: repeat(6, auto);
            padding: 3px;
            outline: 1px solid #000000;
        }
    </style>
    <div class="container">
        <RecordSelector
            resultset={{ data: requests, fields: requests_fields }}
            id_name="donor_id"
        />
    </div>
{/if}
