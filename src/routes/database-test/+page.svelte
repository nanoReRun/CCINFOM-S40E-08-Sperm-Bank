<script>
    let result;
    let recorddata = $state('');

    let { data } = $props();

    // console.log(data); // you NEED this to access the server load function's return
</script>

<a href="../">Back</a>

<br />

<h1>Testing on donor_profiles</h1>
<h2>Bad formatting but you get the gist right</h2>

<div class="container">
    {#each data.data as row}
        <div>{row.donor_id}</div>
        <div>
            {row.first_name}
            {row.middle_name == null
                ? ''
                : row.middle_name + ' '}{row.last_name}
        </div>
        <div>{row.gender}</div>
        <div>{row.ancestry}</div>
        <div>{row.ethnicity}</div>
        <div>{row.hair_color}</div>
        <div>{row.hair_type}</div>
        <div>{row.hair_texture}</div>
        <div>{row.height_cm}</div>
        <div>{row.weight_kg}</div>
        <div>{row.complexion}</div>
        <div>{row.eye_color}</div>
        <div>{row.family_limit}</div>
        <div>{row.blood_type}</div>
        <div>{row.birthdate}</div>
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
