<script>
    let { id, name, required = false, textarea = false } = $props();
</script>

{#if textarea}
    <textarea {required} {id} {name} />
{:else}
    <input {required} type="text" {id} {name} />
{/if}

<style>
    textarea {
        resize: none; /* let's not. */
    }
</style>
