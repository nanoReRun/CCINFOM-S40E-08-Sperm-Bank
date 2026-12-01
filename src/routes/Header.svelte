<script lang="ts">
    import LogButton from './login/LogButton.svelte';
    import Kelifornia from '#lib/assets/Kelifornia.png';

    let { data } = $props();

    function loggedIn() {
        return data.authlevel > 0;
    }
</script>

<span>
    <div class="header">
        <img src={Kelifornia} />
        <text class="header_text">Sperminal of Kelifornia</text>
    </div>
    <div class="navbar">
        <div class="links">
            <a href="/">Home</a>
            <a href="/reports/">Reports</a>
            <a href="/encode/">Encode</a>
            <a href="/view/">Manage</a>
        </div>
        <!-- spacer: -->
        <div></div>
        <div class="logging">
            <LogButton is_logged={loggedIn()} />
        </div>
    </div>
</span>

<style>
    div {
        margin: 0;

        text-align: center;
    }

    text,
    a {
        color: var(--clr-black);
    }

    .header {
        display: flex;
        justify-content: center;
        background-color: var(--clr-lightcyan);
        padding: 20px;
    }

    .header_text {
        font-size: 50px;
        font-weight: 400;
        font-family: 'Cocogoose';
    }

    img {
        width: 50px;
        height: 50px;
        margin-right: 20px;
        padding-top: 10px;
    }

    .navbar {
        background-color: var(--clr-cyan);
        display: flex;
        font-size: 20px;
        font-weight: 800;
        justify-content: space-between;
        padding: 10px;
    }

    a {
        margin-right: 20px;
        margin-left: 20px;
    }
</style>
