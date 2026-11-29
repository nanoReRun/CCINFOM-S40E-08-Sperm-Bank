<script>
    let { input_str = $bindable(), name } = $props();
</script>

<input
    required
    {name}
    type="text"
    placeholder="Search"
    autocomplete="off"
    id="searchInput"
    bind:value={input_str}
    on:input
/>
