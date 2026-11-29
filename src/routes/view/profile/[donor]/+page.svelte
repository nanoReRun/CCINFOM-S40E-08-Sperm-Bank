<script lang="ts">
    import type { PageProps } from './$types';

    let { data } = $props();
    let donor = $derived(data.data[0]);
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
