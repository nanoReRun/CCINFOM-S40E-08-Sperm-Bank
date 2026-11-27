<script lang="ts">
	// importing styles
	import '../../global.css';

	/*
      DEBUGGING
      this is sample data from the database (except it's only the columns needed)
    */

	const DEBUG_ROWS = [
		{ id: '1', first_name: "Don't", middle_name: 'Kel', last_name: 'Yourself' },
		{ id: '2', first_name: 'Reyes', middle_name: 'Lynkait', last_name: 'Lek' },
		{ id: '3', first_name: 'Eryn', middle_name: '', last_name: 'Yay-ger' },
		{ id: '4', first_name: 'Erin', middle_name: 'Clire', last_name: 'Si' },
		{ id: '5', first_name: 'Go', middle_name: 'Stop', last_name: 'Pause' },
		{ id: '6', first_name: 'Henry', middle_name: 'Sy', last_name: 'Building' },
		{ id: '7', first_name: 'Cash', middle_name: 'Money', last_name: 'Moolah' },
		{ id: '8', first_name: 'Icert', middle_name: 'Money', last_name: 'Moolah' },
		{ id: '9', first_name: 'Spermanently', middle_name: '', last_name: 'Spermusoidal' },
		{ id: '10', first_name: 'Toko', middle_name: '', last_name: 'Fukawa' }
	];
	const USE_DEBUG = true; // true if you want to use debug data, false otherwise

	/*
      DEBUGGING
      this is sample data from the database (except it's only the columns needed)
    */
</script>

<!-- TODO: match names to that of the database columns -->
<form method="POST">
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
                     settled to 1 variable in the script itself

    -->
	<div>
		<p>Donor:</p>
		<div class="scrollable">
			<!-- if debug, use sample data. otherwise, use actual data -->
			{#if USE_DEBUG === true}
				{#each DEBUG_ROWS as row}
					<input required type="radio" id="donor{row.id}" name="donor" />
					<label for="donor{row.id}">
						{row.id} | {row.first_name}
						{row.middle_name}
						{row.last_name}
					</label><br />
				{/each}
			{:else}
				<!-- TODO add in handling for real data -->
			{/if}
		</div>
		<br />
	</div>

	<div>
		<label for="donation-date">Donation Date</label><br />
		<input required type="date" id="donation-date" name="donation_date" />
	</div>

	<div>
		<label for="sperm-motility">Sperm Motility (in percentage %)</label><br />
		<input required type="number" id="sperm-motility" name="sperm_motility" />
	</div>

	<div>
		<label for="sperm-concentration">Sperm Concentration (in million/mL)</label><br />
		<input required type="number" id="sperm-concentration" name="sperm_concentration" />
	</div>

	<div>
		<label for="volume">Volume in vial (in mL)</label><br />
		<input required type="number" id="volume" name="volume" />
	</div>

	<input required type="submit" id="submit_vial" value="Submit" />
</form>
