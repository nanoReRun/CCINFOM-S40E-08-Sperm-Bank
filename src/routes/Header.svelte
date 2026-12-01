<script lang="ts">
    import Logout from './login/Logout.svelte';

    let { data } = $props();
    $inspect(data);

    function loggedIn() {
        return data.authlevel > 0;
    }
</script>

<span class="header_text">
    <div>
        <h1>Sperminal of Kelifornia</h1>
        {#if loggedIn()}
            <Logout />
        {/if}
    </div>
    <hr />
</span>

<style>
    .header_text {
        text-align: center;
    }
</style>
