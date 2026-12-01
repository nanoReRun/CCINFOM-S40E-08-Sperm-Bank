<script>
    import { enhance } from '$app/forms';
</script>

<h1>Login:</h1>

<form method="POST" action="?/login" use:enhance>
    <label>Username:</label>
    <input name="username" />
    <br />
    <label>Password:</label>
    <input name="password" type="password" />

    <input name="submit" type="submit" />
</form>
