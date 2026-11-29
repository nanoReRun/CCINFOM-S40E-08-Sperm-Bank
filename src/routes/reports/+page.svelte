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
    donations
</button>
<button onclick={() => (current_input_type = INPUT_T.REQUESTS)}>
    requests
</button>

<div class="container">
    {#each donations as row}
        <div>{row.donor_id}</div>
        <div>
            {row.first_name}
            {row.middle_name == null
                ? ''
                : row.middle_name + ' '}{row.last_name}
        </div>
        <div>{row.gender}</div>
        <div>{COUNT(row.donation_id)}</div>
        <div>{SUM(row.volume)}</div>
        <div>{AVG(row.volume)}</div>
        <div>{AVG(row.sperm_motility)}</div>
        <div>{AVG(row.sperm_concentration)}</div>
    {/each}
</div>

<div class="container">
    {#each requests as row}
        <div>{row.donor_id}</div>
        <div>
            {row.first_name}
            {row.middle_name == null
                ? ''
                : row.middle_name + ' '}{row.last_name}
        </div>
        <div>{COUNT(row.request_id)}</div>
        <div>{COUNT(row.insemination_type = ICI)}</div>
        <div>{COUNT(row.insemination_type = IUI)}</div>
        <div>{COUNT(row.insemination_type = IVF)}</div>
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