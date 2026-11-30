<script lang="ts">
    import DateInput from '../encode/forms/encoders/DateInput.svelte';
    import EnumInput from '../encode/forms/encoders/EnumInput.svelte';
    import NumberInput from '../encode/forms/encoders/NumberInput.svelte';
    import StringInput from '../encode/forms/encoders/StringInput.svelte';

    let { field_name = $bindable(), fields } = $props();

    function transformEnum(enumstr: string) {
        if (!enumstr) return [];

        const csv = enumstr
            .replaceAll('enum(', '')
            .replaceAll(')', '')
            .replaceAll("'", '');
        return csv.split(',');
    }
</script>

<!-- if type is number -->
{#if fields[field_name] == 'int' || fields[field_name] == 'long'}
    <NumberInput id="value" name="value" />
{:else if fields[field_name]?.includes('decimal')}
    <NumberInput id="value" name="value" step={0.01} />
{:else if fields[field_name]?.includes('varchar')}
    <StringInput id="value" name="value" />
{:else if fields[field_name]?.includes('enum')}
    <EnumInput
        id="value"
        name="value"
        values={transformEnum(fields[field_name])}
    />
{:else if fields[field_name]?.includes('date')}
    <DateInput required id="value" name="value" />
{/if}
