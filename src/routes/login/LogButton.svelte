<script>
    import { goto } from '$app/navigation';

    let { is_logged } = $props();
</script>

{#if is_logged}
    <form method="POST" action="/login?/logout">
        <button type="submit">Logout</button>
    </form>
{:else}
    <button onclick={() => goto('/login')}>Login</button>
{/if}

<style>
    button {
        color: var(--clr-black);
        font-size: 20px;
        margin: 0px 10px 0px 50px;
    }
</style>
