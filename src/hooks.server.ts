import { redirect } from '@sveltejs/kit';

const PATHS_AUTHLEVEL = {
    '/view': 1,
    '/reports': 1,
};

export async function handle({ event, resolve }) {
    const path = "/" + event.url.pathname.split("/")[1].replaceAll("?","");
    const authlevel = event.cookies.get('auth_level') ?? 0;
    const path_authlevel = PATHS_AUTHLEVEL[path] ?? 0;
    console.log(path)
    console.log(authlevel + " | " + path_authlevel)

    if (authlevel < path_authlevel) {
        throw redirect(303, '/login');
    }

    return resolve(event);
}
