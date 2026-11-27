<script lang="ts">
	// importing styles
	import '../../global.css';

	/*
      DEBUGGING
      this is sample data from the database (except it's only the columns needed)
    */

	const DEBUG_ROWS_D = [
		{ id: '1', first_name: "Don't", middle_name: 'Kel', last_name: 'Yourself' },
		{ id: '2', first_name: 'Reyes', middle_name: 'Lynkait', last_name: 'Lek' },
		{ id: '3', first_name: 'Eryn', middle_name: '', last_name: 'Yay-ger' },
		{ id: '4', first_name: 'Erin', middle_name: 'Clire', last_name: 'Si' },
		{ id: '5', first_name: 'Go', middle_name: 'Stop', last_name: 'Pause' }
	];

	const DEBUG_ROWS_R = [
		{ id: '1', first_name: 'Henry', middle_name: 'Sy', last_name: 'Building' },
		{ id: '2', first_name: 'Cash', middle_name: 'Money', last_name: 'Moolah' },
		{ id: '3', first_name: 'Icert', middle_name: 'Money', last_name: 'Moolah' },
		{ id: '4', first_name: 'Spermanently', middle_name: '', last_name: 'Spermusoidal' },
		{ id: '5', first_name: 'Toko', middle_name: '', last_name: 'Fukawa' }
	];
	const USE_DEBUG = true; // true if you want to use debug data, false otherwise

	/*
      DEBUGGING
      this is sample data from the database (except it's only the columns needed)
    */
</script>

<form method="POST">
	<div>
		<p>Donor:</p>
		<div class="scrollable">
			<!-- if debug, use sample data. otherwise, use actual data -->
			{#if USE_DEBUG === true}
				{#each DEBUG_ROWS_D as row}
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
		<p>Recipient:</p>
		<div class="scrollable">
			<!-- if debug, use sample data. otherwise, use actual data -->
			{#if USE_DEBUG === true}
				{#each DEBUG_ROWS_R as row}
					<input required type="radio" id="recipient{row.id}" name="recipient" />
					<label for="recipient{row.id}">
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
		<label for="insemination-type">Insemination Type</label><br />
		<select required id="insemination-type" name="insemination_type">
			<option value="">--Choose an option--</option>
			<option value="ici">ICI</option>
			<option value="iui">IUI</option>
			<option value="ivf">IVF</option>
		</select>
	</div>

	<!-- NOTE THAT STATUS IS AUTOMATICALLY SET TO PENDING -->

	<div>
		<label for="request-date">Request Date</label><br />
		<input required type="date" id="request-date" name="request_date" />
	</div>

	<input required type="submit" id="submit_request" value="Submit" />
</form>
