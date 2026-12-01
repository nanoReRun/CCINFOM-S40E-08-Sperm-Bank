<script>
    let { data } = $props();

    let auth_level = $derived(data.authlevel);
</script>

<div class="container">
    <div class="welcome">
        <text>Welcome!</text>
    </div>
    <div class="links">
        <a href="./encode/"><div class="button-style">Encode Records</div></a>
        {#if auth_level > 0}
            <a href="./reports/"><div class="button-style">View Reports</div></a
            >
            <a href="./view/"><div class="button-style">Manage Records</div></a>
        {/if}
    </div>
</div>

<style>
    .container {
        width: 50vw;
        margin: 5vh auto;
    }

    .welcome {
        margin: 20px;
    }

    text {
        font-size: 75px;
    }

    .button-style {
        width: 600px;
        display: flex;
        justify-content: center;
        text-align: center;
        padding: 10px 10px 10px 10px;
        outline: 5px solid black;
        margin: 20px;
        font-size: 50px;
    }

    .links {
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
    }
</style>
