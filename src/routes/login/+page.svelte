<script>
    import { enhance } from '$app/forms';
</script>

<div class="login-container">
    <h1>Login:</h1>

    <form method="POST" action="?/login" use:enhance>
        <div class="login-buttons">
            <div>
                <label>Username:</label><br />
                <input name="username" />
            </div>
            <div>
                <label>Password:</label><br />
                <input name="password" type="password" />
            </div>

            <input name="submit" type="submit" />
        </div>
    </form>
</div>

<style>
    input {
        display: block;
        box-sizing: border-box;
        width: 100%;
    }

    .login-container {
        width: 300px;
        margin: 10vh auto;
        padding: 20px;
    }

    .login-buttons {
        display: flex;
        flex-direction: column;
        gap: 50px;
    }
</style>
