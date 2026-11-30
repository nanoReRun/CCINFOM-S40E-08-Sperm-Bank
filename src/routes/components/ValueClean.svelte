<script lang="ts">
    let { cell } = $props();

    function readable_str(str: any) {
        if (typeof str === 'string') {
            // remove underscores, make first letter capital
            str =
                str.charAt(0).toUpperCase() + str.replaceAll('_', ' ').slice(1);
            // if has ID, then make ID capital
            str = str.replace(' id', ' ID');
            str = str.replace(' cm', ' (CM)');
            str = str.replace(' kg', ' (KG)');
            str = acronymize(str);

            return str;
        }
        return str;
    }

    function acronymize(str: string) {
        const acronyms = ['cmv', 'iui', 'ivf', 'ici'];

        if (acronyms.includes(str.toLowerCase()) ?? false)
            return str.toUpperCase();

        return str;
    }

    function isDate(cell: string) {
        // basically if cell follows Weekday Month Day Year GMTsmthnhere then it's a date
        // finally i'll use regex
        const dateFormat =
            /^(Mon|Tue|Wed|Thu|Fri|Sat|Sun) (Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec) \d{2} \d{4} \d{2}:\d{2}:\d{2} GMT[+-]\d{4}/;

        // if it doesn't follow the date format
        if (!dateFormat.test(cell)) return false;

        return !isNaN(Date.parse(cell));
    }
</script>

{#if isDate(cell)}
    {cell !== null ? new Date(cell).toLocaleDateString('en-CA') : 'N/A'}
{:else}
    <!-- Make first letter uppercase then replace all underscores with spaces-->
    {readable_str(cell)}
{/if}
