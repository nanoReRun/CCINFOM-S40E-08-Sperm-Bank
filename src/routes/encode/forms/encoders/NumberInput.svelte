<script>
    let {
        id,
        name,
        required = false,
        min = -Infinity,
        max = Infinity,
        step = 1
    } = $props();
</script>

<input {required} type="number" {id} {name} {min} {max} {step} />
