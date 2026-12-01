import { db } from '#lib/server/db.ts';
import { redirect } from '@sveltejs/kit';

export const actions = {
    login: async ({ request, cookies }) => {
        const data = await request.formData();
        const username = data.get('username') ?? '';
        const password = data.get('password') ?? '';

        if (username == '' || password == '') return;

        let [results, fields] = await db.query(
            "SELECT auth_level FROM accounts WHERE " +
            "username = ? AND password = ?",
            [username, password]
        )

        // if we have an account with those credentials
        if (results?.length == 1) {
            cookies.set('auth_level', String(results[0]?.auth_level), {
                // literally everything below this point is boilerplate lol
                  path: '/',
                  httpOnly: true,
                  sameSite: 'lax',
                  secure: process.env.NODE_ENV === 'production',
                  maxAge: 60 * 60 * 2 // 2 hours
                });
            await redirect(303, '/');
        }
    },
    logout: async ({ cookies }) => {
        await cookies.delete('auth_level');

        await redirect(303, '/'); // go back to homepage
    }
}
