import { db } from '#lib/server/db.ts';
import { fail } from '@sveltejs/kit';
import type { PageServerLoad, Actions } from './$types';

export async function load({ cookies }) {
    // load whether user is logged in or not
    const authlevel = cookies.get('auth_level') ?? 0;
    console.log("reload triggered");

    return {
        authlevel: authlevel
    };
}
