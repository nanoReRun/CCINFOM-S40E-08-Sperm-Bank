<script>
    import ValueClean from '../../../components/ValueClean.svelte';

    let { id, name, required = false, values = [] } = $props();

    $inspect(values);
</script>

<select {required} {id} {name}>
    {#each values as value}
        <option {value}><ValueClean cell={value} /></option>
    {/each}
</select>
