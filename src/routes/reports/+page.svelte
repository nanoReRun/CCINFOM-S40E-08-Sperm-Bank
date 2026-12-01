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

<div class="main-container">
    <text>Reports</text>
    <form method="POST" action="?/loadReport">
        <div class="dates">
            <div>
                <label for="start_date">Start</label>
                <input
                    required
                    type="date"
                    id="start_date"
                    name="start_date"
                    max={DATE_LIMIT}
                />
            </div>
            <div>
                <label for="end_date">End</label>
                <input required type="date" id="end_date" name="end_date" />
            </div>
            <input type="submit" />
        </div>
    </form>

    <div class="sub-container">
        <div class="buttons">
            <button onclick={() => (input_type = INPUT.DONATIONS)}>
                Donations
            </button>
            <button onclick={() => (input_type = INPUT.REQUESTS)}>
                Requests
            </button>
        </div>

        <div class="container">
            {#if input_type === INPUT.DONATIONS}
                <div class="container">
                    <RecordSelector
                        resultset={{
                            data: donations,
                            fields: donations_fields
                        }}
                        id_name="donor_id"
                    />
                </div>
            {:else if input_type === INPUT.REQUESTS}
                <RecordSelector
                    resultset={{ data: requests, fields: requests_fields }}
                    id_name="donor_id"
                />
            {/if}
        </div>
    </div>
</div>

<style>
    text {
        font-size: 50px;
    }

    /*div {
        outline: solid 1px black;
    }*/

    button {
        margin: 10px;
        padding: 10px;
        width: 120px;
    }

    input[type='submit'] {
    }

    .main-container {
        width: 75vw;
        margin: 20px auto;
    }

    .sub-container {
        display: flex;
        flex-direction: row;
    }

    .dates {
        display: grid;
        grid-template-columns: auto auto;
        gap: 20px;
        max-width: 20vw;
        margin: 20px;
    }

    /*took me 30 minutes just to find this bru but it centers the last element if it's the only
      one in that row*/
    .dates > :last-child:nth-child(odd) {
        grid-column: 1 / -1;
        justify-self: center;
    }

    .buttons {
        display: flex;
        flex-direction: column;
        gap: 10px;
    }
</style>
