import { db } from '#lib/server/db.ts';
import pkg from 'mysql2'; // to resolve typenames
import { fail } from '@sveltejs/kit';
import type { PageServerLoad, Actions } from './$types';


export const load: PageServerLoad = async ({ params }) => {
    const donor_id = params.donor;

    try {
        let [donor_results, fields] = await db.query(
            'SELECT * FROM donor_profiles dp JOIN medical_histories mh on dp.donor_id = mh.donor_id ' +
            'WHERE dp.donor_id = ?', [donor_id]);

        let [allergies_results, afields] = await db.query(
            "SELECT * FROM allergies WHERE donor_id = ?", [donor_id]);

        let [surgeries_results, sfields] = await db.query(
            "SELECT * FROM surgeries WHERE donor_id = ?", [donor_id]);

        return {
            data: donor_results,
            allergies: allergies_results,
            surgeries: surgeries_results
        };
    } catch (error) {
        console.error('OHHH NNNNOOOOOO WE HAD AN ERROR LOADIIIINNNGGG');
        console.error(error);
        return {};
    }
}

export const actions = {
    addMedical: async ({ request, params }) => {
		const data = await request.formData();
		const donor_id = String(data.get('donor_id') ?? params.donor ?? '').trim();
        const table_name = String(data.get('table_name') ?? params.donor ?? '').trim();
        const col_name = String(data.get('col_name') ?? params.donor ?? '').trim();
        const field = String(data.get(col_name) ?? params.donor ?? '').trim();

        await db.query('INSERT INTO ?? (donor_id, ??) VALUES (?, ?)',
            [table_name, col_name, donor_id, field]);

		return { success: true };
    },

	deleteMedical: async ({ request, params }) => {
    	const data = await request.formData();
    	const donor_id = String(data.get('donor_id') ?? params.donor ?? '').trim();
        const table_name = String(data.get('table_name') ?? params.donor ?? '').trim();
        const col_name = String(data.get('col_name') ?? params.donor ?? '').trim();
        const field = String(data.get('field') ?? params.donor ?? '').trim();

        await db.query('DELETE FROM ?? WHERE donor_id = ? AND ?? = ?',
            [table_name, donor_id, col_name, field]);

        return { success: true };
    }
} satisfies Actions;
