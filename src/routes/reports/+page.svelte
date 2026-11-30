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
        <div>{row.name}</div>
        <div>{row.gender}</div>
        <div>{row.total_donation_id}</div>
        <div>{row.total_volume}</div>
        <div>{row.average_volume}</div>
        <div>{row.average_sperm_motility}</div>
        <div>{row.average_sperm_concentration}</div>
    {/each}
</div>

<div class="container">
    {#each requests as row}
        <div>{row.donor_id}</div>
        <div>{row.name}</div>
        <div>{row.total_requests}</div>
        <div>{row.total_ici}</div>
        <div>{row.total_iui}</div>
        <div>{row.total_ivf}</div>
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