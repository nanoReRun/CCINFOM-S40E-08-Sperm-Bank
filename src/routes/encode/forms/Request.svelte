<script lang="ts">
    // importing styles
    import '../../global.css';
    import DropdownSelect from '../../components/DropdownSelect.svelte';

    /*
      DEBUGGING
      this is sample data from the database (except it's only the columns needed)
    */

    const DEBUG_ROWS_D = [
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
        }
    ];

    const DEBUG_ROWS_R = [
        {
            recipient_id: '1',
            first_name: 'Henry',
            middle_name: 'Sy',
            last_name: 'Building'
        },
        {
            recipient_id: '2',
            first_name: 'Cash',
            middle_name: 'Money',
            last_name: 'Moolah'
        },
        {
            recipient_id: '3',
            first_name: 'Icert',
            middle_name: 'Money',
            last_name: 'Moolah'
        },
        {
            recipient_id: '4',
            first_name: 'Spermanently',
            middle_name: '',
            last_name: 'Spermusoidal'
        },
        {
            recipient_id: '5',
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

    let { donor_data, recipient_data } = $props();
</script>

<form method="POST" action="?/submitRequest">
    <div class="inputs">
        <div class="input-subsection">
            <div>
                <text>Donor:</text>
                {#if USE_DEBUG === true}
                    <DropdownSelect rows={DEBUG_ROWS_D} name="donor_id" />
                {:else}
                    <DropdownSelect rows={donor_data} name="donor_id" />
                {/if}
                <br />
            </div>
        </div>

        <div class="input-subsection">
            <div>
                <text>Recipient:</text>
                {#if USE_DEBUG === true}
                    <DropdownSelect rows={DEBUG_ROWS_R} name="recipient_id" />
                {:else}
                    <DropdownSelect rows={recipient_data} name="recipient_id" />
                {/if}
                <br />

                <br />
            </div>
        </div>

        <div class="input-subsection">
            <div>
                <label for="insemination-type">Insemination Type</label><br />
                <select
                    required
                    id="insemination-type"
                    name="insemination_type"
                >
                    <option value="">--Choose an option--</option>
                    <option value="ici">ICI</option>
                    <option value="iui">IUI</option>
                    <option value="ivf">IVF</option>
                </select>
            </div>
        </div>

        <!-- NOTE THAT STATUS IS AUTOMATICALLY SET TO PENDING -->

        <div class="input-subsection">
            <div>
                <label for="request-date">Request Date</label><br />
                <input
                    required
                    type="date"
                    id="request-date"
                    name="request_date"
                />
            </div>
        </div>
    </div>

    <div class="input-endbuttons">
        <input required type="submit" id="submit_request" value="Submit" />
    </div>
</form>
