<script lang="ts">
    import ListUpdateDelete from './AllergySurgeryUpdate/ListUpdateDelete.svelte';

    let { data } = $props();
    let donor = $derived(data.data[0]);
    let allergies = $derived(data.allergies);
    let surgeries = $derived(data.surgeries);
    let auth_level = $derived(data.data.authlevel);
    $inspect(auth_level);

    function getDonorID() {}
</script>

<a href="../">Back</a><br />

<h1>
    {donor.first_name}
    {donor.middle_name === '' || donor.middle_name === null
        ? ''
        : donor.middle_name + ' '}{donor.last_name}
</h1>
<hr />

<div>Donor ID: {donor.donor_id}</div>
<div>Gender: {donor.gender}</div>
<div>Ancestry: {donor.ancestry}</div>
<div>Ethnicity: {donor.ethnicity}</div>
<div>Hair Color: {donor.hair_color}</div>
<div>Hair Type: {donor.hair_type}</div>
<div>Hair Texture: {donor.hair_texture}</div>
<div>Height: {donor.height_cm}</div>
<div>Weight: {donor.weight_kg}</div>
<div>Complexion: {donor.complexion}</div>
<div>Eye color: {donor.eye_color}</div>
<div>Family limit: {donor.family_limit}</div>
<div>Blood type: {donor.blood_type}</div>
<div>Birthdate: {new Date(donor.birthdate).toLocaleDateString('en-CA')}</div>
<hr />

<h2>Medical History:</h2>
<div>Sex: {donor.sex}</div>
<div>Maternal Ancestry: {donor.maternal_ancestry}</div>
<div>Paternal Ancestry: {donor.paternal_ancestry}</div>
<div>CMV: {donor.cmv_status}</div>
<hr />

<h2>Allergies:</h2>
<ListUpdateDelete
    data={allergies}
    col_name="allergy"
    table_name="allergies"
    donor_id={donor.donor_id}
    {auth_level}
/>
<hr />

<h2>Surgeries:</h2>
<ListUpdateDelete
    data={surgeries}
    col_name="surgery"
    table_name="surgeries"
    donor_id={donor.donor_id}
    {auth_level}
/>
<hr />
