<script lang="ts">
    import type { PageProps } from './$types';

    let { data } = $props();
    let donor = $derived(data.data[0]);
    let allergies = $derived(data.allergies);
    let surgeries = $derived(data.surgeries);

    let allergyText = $derived(allergies.map(item => item.allergy).join('\n'));
    let surgeryText = $derived(surgeries.map(item => item.surgery).join('\n'));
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
{#each allergies as allergy}
    <div>{allergy.allergy}</div>
{/each}
<hr />

<h2>Surgeries:</h2>
{#each surgeries as surgery}
    <div>{surgery.surgery}</div>
{/each}
<hr />

<!-- Edit Donor's Surgeries and Allergies -->

<form method="POST" action="?/submitDonor">
    <!-- learnign attributes for the first time lol dumping my notes here -->
    <!--
        label
            for: matches the id of an input 
        input
            required type: self explanatory
            id: uniquely identifies the input (duh)
            name: the variable the input will be saved into
                not unqiue, can assign multiple inputs to one variable
                e.g. every input of a checklist can have different ids, but gets
                    settled to 1 variable in the script itself -->
		<input type="hidden" name="donor_id" value={donor.donor_id} />

        <div>
            <label for="allergies">Insert Allergies (separate by line)</label><br />
            <textarea id="allergies" name="allergies" bind:value={allergyText} rows="5", cols="40"></textarea>
        </div>

        <div>
            <label for="surgeries">Insert Surgeries (separate by line)</label><br />
            <textarea id="surgeries" name="surgeries" bind:value={surgeryText} rows="5", cols="40"></textarea>
        </div>

        <input required type="submit" id="submit_donor" value="Submit" />
</form>