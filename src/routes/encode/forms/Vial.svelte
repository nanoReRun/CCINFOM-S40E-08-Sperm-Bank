<script lang="ts">
    // importing styles
    import '../../global.css';
    import DropdownSelect from '../../components/DropdownSelect.svelte';

    /*
      DEBUGGING
      this is sample data from the database (except it's only the columns needed)
    */

    const DEBUG_ROWS = [
        {
            donor_id: '1',
            first_name: "Don't",
            middle_name: 'Kel',
            last_name: 'Yourself'
        },
        {
            donor_id: '2',
            first_name: 'Reyes',
            middle_name: 'Lynkait',
            last_name: 'Lek'
        },
        {
            donor_id: '3',
            first_name: 'Eryn',
            middle_name: '',
            last_name: 'Yay-ger'
        },
        {
            donor_id: '4',
            first_name: 'Erin',
            middle_name: 'Clire',
            last_name: 'Si'
        },
        {
            donor_id: '5',
            first_name: 'Go',
            middle_name: 'Stop',
            last_name: 'Pause'
        },
        {
            donor_id: '6',
            first_name: 'Henry',
            middle_name: 'Sy',
            last_name: 'Building'
        },
        {
            donor_id: '7',
            first_name: 'Cash',
            middle_name: 'Money',
            last_name: 'Moolah'
        },
        {
            donor_id: '8',
            first_name: 'Icert',
            middle_name: 'Money',
            last_name: 'Moolah'
        },
        {
            donor_id: '9',
            first_name: 'Spermanently',
            middle_name: '',
            last_name: 'Spermusoidal'
        },
        {
            donor_id: '10',
            first_name: 'Toko',
            middle_name: '',
            last_name: 'Fukawa'
        }
    ];
    const USE_DEBUG = false; // true if you want to use debug data, false otherwise

    /*
      DEBUGGING
      this is sample data from the database (except it's only the columns needed)
    */

    let { donor_data } = $props();
</script>

<form method="POST" action="?/submitVial">
    <!-- learnign attributes for the first time lol dumping my notes here -->
    <!--
        label
            for: matches the donor_id of an input
        input
         type: self explanatory
            donor_id: uniquely identifies the input (duh)
            name: the variable the input will be saved into
                not unqiue, can assign multiple inputs to one variable
                e.g. every input of a checklist can have different ids, but gets
                     settled to 1 variable in the script itself

    -->
    <div class="inputs">
        <div class="input-subsection">
            <div>
                <text> Donor: </text>

                <!-- if debug, use sample data. otherwise, use actual data -->
                {#if USE_DEBUG}
                    <DropdownSelect rows={DEBUG_ROWS} name="donor_id" />
                {:else}
                    <DropdownSelect rows={donor_data} name="donor_id" />
                {/if}
            </div>

            <div>
                <label for="donation-date">Donation Date</label><br />
                <input
                    required
                    type="date"
                    id="donation-date"
                    name="donation_date"
                />
            </div>
        </div>

        <div class="input-subsection">
            <div>
                <label for="sperm-motility"
                    >Sperm Motility (in percentage %)</label
                ><br />
                <input
                    required
                    type="number"
                    id="sperm-motility"
                    name="sperm_motility"
                />
            </div>

            <div>
                <label for="sperm-concentration"
                    >Sperm Concentration (in million/mL)</label
                ><br />
                <input
                    type="number"
                    id="sperm-concentration"
                    name="sperm_concentration"
                />
            </div>

            <div>
                <label for="volume">Volume in vial (in mL)</label><br />
                <input required type="number" id="volume" name="volume" />
            </div>
        </div>
    </div>

    <div class="input-endbuttons">
        <input required type="submit" id="submit_vial" value="Submit" />
    </div>
</form>
