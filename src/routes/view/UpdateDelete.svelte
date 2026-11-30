<script>
    import { page } from '$app/state';
    import ValueClean from '../components/ValueClean.svelte';

    // a list of all allowed columns that is changeable by the user
    // yes, it's sloppy. no, i'm not gonna be smart about this.
    // if columns are missing that you think should be here, recheck the proposal specs
    const ALLOWED_COLS = {
        donor_profiles: [
            'first_name',
            'middle_name',
            'last_name',
            'gender',
            'ancestry',
            'ethnicity',
            'hair_color',
            'hair_type',
            'hair_texture',
            'height_cm',
            'weight_kg',
            'complexion',
            'eye_color',
            'family_limit',
            'blood_type',
            'birthdate'
        ],
        sperm_vials: ['sperm_motility', 'sperm_concentration', 'volume'],
        sperm_requests: [
            'donor_id',
            'insemination_type',
            'status',
            'fulfillment_date'
        ],
        recipients: [
            'first_name',
            'middle_name',
            'last_name',
            'gender',
            'relationship_status'
        ]
    };

    let { current_table = $bindable(), field_keys = $bindable() } = $props();

    // i should really use regex for this
    function getPreviousQueries() {
        return page.url.searchParams
            .toString()
            .replaceAll('updateRows=', '')
            .replaceAll('deleteRows=', '')
            .replaceAll('&%2F', '');
    }

    function isEditableColumn(table_name, column_name) {
        if (ALLOWED_COLS[table_name]?.includes(column_name) ?? false)
            return true;

        return false;
    }
</script>

<form id="bulk-form" method="POST">
    <input type="hidden" name="table_name" value={current_table} />
    <!-- assume first field key is the primary key -->
    <input type="hidden" name="id_col_name" value={field_keys[0]} />

    <select id="field-select" name="field">
        <option value="">--Column to update--</option>
        {#each field_keys as col}
            {#if isEditableColumn(current_table, col)}
                <option value={col}><ValueClean cell={col} /></option>
            {/if}
        {/each}
    </select>

    <input name="value" placeholder="new value" />

    <button formaction="?{getPreviousQueries()}&/updateRows"
        >Update selected</button
    >
    <button
        formaction="?{getPreviousQueries()}&/deleteRows"
        onclick={(e) => {
            if (!confirm('Delete the selected records?')) e.preventDefault();
        }}
    >
        Delete selected
    </button>
</form>
