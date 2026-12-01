import { db } from '#lib/server/db.ts';
import pkg from 'mysql2'; // to resolve typenames
import { fail } from '@sveltejs/kit';
import type { PageServerLoad, Actions } from './$types';


export const load: PageServerLoad = async ({ params }) => {
    const donor_id = params.donor;

    try {
        let [donor_results, fields] = await db.query(
            'SELECT * FROM donor_profiles dp JOIN medical_histories mh on dp.donor_id = mh.donor_id ' +
            'WHERE dp.donor_id = ' + donor_id);

        let [allergies_results, afields] = await db.query(
            "SELECT * FROM allergies WHERE donor_id = " + donor_id);

        let [surgeries_results, sfields] = await db.query(
            "SELECT * FROM surgeries WHERE donor_id = " + donor_id);

        return {
            data: donor_results,
            allergies: allergies_results,
            surgeries: surgeries_results
        };
    } catch (error) {
        console.error('OHHH NNNNOOOOOO WE HAD AN ERROR LOADIIIINNNGGG');
        console.error(error);
        return error;
    }
}

export const actions = {
    submitDonor: async ({ request, params }) => {
		const data = await request.formData();
		const donor_id = String(data.get('donor_id') ?? params.donor ?? '').trim();

		const allergies_text = String(data.get('allergies') ?? '')
			.split(/\r?\n/)
			.map((line) => line.trim())
			.filter(Boolean)
			.join(', ');

		const surgeries_text = String(data.get('surgeries') ?? '')
			.split(/\r?\n/)
			.map((line) => line.trim())
			.filter(Boolean)
			.join(', ');

		await db.query('DELETE FROM allergies WHERE donor_id = ?', [donor_id]);
		await db.query('DELETE FROM surgeries WHERE donor_id = ?', [donor_id]);

		if (allergies_text) {
			await db.query(
				'INSERT INTO allergies (donor_id, allergy) VALUES (?, ?)',
				[donor_id, allergies_text]
			);
		}

		if (surgeries_text) {
			await db.query(
				'INSERT INTO surgeries (donor_id, surgery) VALUES (?, ?)',
				[donor_id, surgeries_text]
			);
		}

		return { success: true };
	}
} satisfies Actions;

// async functionloadText() {
//     try {
//         const response = await fetch('');
//     }
// }
