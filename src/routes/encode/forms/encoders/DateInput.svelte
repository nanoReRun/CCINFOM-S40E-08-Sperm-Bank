<script>
    let { id, name, required = false, max = null } = $props();
</script>

<input {required} type="date" {id} {name} {max} />