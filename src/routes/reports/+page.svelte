<script>
    const INPUT = {
        PENDING: 'pending',
        DONATIONS: 'donations',
        REQUESTS: 'requests'
    };
    let input_type = $state(INPUT.PENDING);

    let { data } = $props(); // sql results from server

    const END_DATE_LIMIT = new Date(Date.now);
    let start_date = $state(data.date1);
    let end_date = $state(data.date2);
</script>

<a href="../">Back</a><br />

<form method = "POST">
    <div>
        <label for="start_date">Start Date</label><br />
        <input
            required
            type="date"
            id="start_date"
            name="start_date"
            max={END_DATE_LIMIT}
        />
    </div>
    <div>
        <label for="end_date">End Date</label><br />
        <input
            required
            type="date"
            id="end_date"
            name="end_date"
            min={start_date}
            max={END_DATE_LIMIT}
        />
    </div>
    <input type="submit"/>
</form>

<button onclick={() => (input_type = INPUT.DONATIONS)}>
    Donations
</button>
<button onclick={() => (input_type = INPUT.REQUESTS)}>
    Requests
</button>

{#if input_type === INPUT.DONATIONS}
    <div class="container">
        {#each data.donations as row}
            <div>{row.donor_id}</div>
            <div>
                {row.first_name}
                {row.middle_name == null
                    ? ''
                    : row.middle_name + ' '}{row.last_name}
            </div>
            <div>{row.gender}</div>
            <div>{row.total_donations}</div>
            <div>{row.total_volume}</div>
            <div>{row.average_volume}</div>
            <div>{row.average_sperm_motility}</div>
            <div>{row.average_sperm_concentration}</div>
        {/each}
    </div>
{:else if input_type === INPUT.REQUESTS}
    <div class="container">
        {#each data.requests as row}
            <div>{row.donor_id}</div>
            <div>
                {row.first_name}
                {row.middle_name == null
                    ? ''
                    : row.middle_name + ' '}{row.last_name}
            </div>
            <div>{row.total_requests}</div>
            <div>{row.total_ici}</div>
            <div>{row.total_iui}</div>
            <div>{row.total_ivf}</div>
        {/each}
    </div>
{/if}

<style>
    .container {
        display: grid;
        grid-template-columns: repeat(10, auto);
        padding: 5px;
        outline: 1px solid #000000;
    }
</style>