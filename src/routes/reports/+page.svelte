<script>
    const INPUT_T = {
        PENDING: 'pending',
        DONATIONS: 'donations',
        REQUESTS: 'requests'
    };

    let current_input_type = $state(INPUT_T.PENDING);

    let { donations, requests } = $props(); // sql results from server
</script>

<a href="../">Back</a><br />

<button onclick={() => (current_input_type = INPUT_T.DONATIONS)}>
    Donations
</button>
<button onclick={() => (current_input_type = INPUT_T.REQUESTS)}>
    Requests
</button>

<div class="container">
    {#each donations.data as row}
        <div>{row.donor_id}</div>
        <div>
            {row.first_name}
            {row.middle_name == null
                ? ''
                : row.middle_name + ' '}{row.last_name}
        </div>
        <div>{row.gender}</div>
        <div>{row.COUNT(donation_id)}</div>
        <div>{row.SUM(volume)}</div>
        <div>{row.AVG(volume)}</div>
        <div>{row.AVG(sperm_motility)}</div>
        <div>{row.AVG(sperm_concentration)}</div>
    {/each}
</div>

<div class="container">
    {#each requests.data as row}
        <div>{row.donor_id}</div>
        <div>
            {row.first_name}
            {row.middle_name == null
                ? ''
                : row.middle_name + ' '}{row.last_name}
        </div>
    {/each}
</div>

<style>
    .container {
        display: grid;
        grid-template-columns: auto auto auto auto auto auto auto auto auto auto auto auto auto auto auto;
        padding: 5px;
        outline: 1px solid #000000;
    }
</style>