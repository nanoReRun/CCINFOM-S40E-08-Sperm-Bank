import { db } from '#lib/server/db.ts';
import type { PageServerLoad } from './$types';


export const load: PageServerLoad = async ({ params }) => {
    const donor_id = params.donor;

    try {
        let [donor_results, fields] = await db.query(
            'SELECT * FROM donor_profiles dp JOIN medical_histories mh on dp.donor_id = mh.donor_id ' +
            'WHERE dp.donor_id = ' + donor_id);

        let [allergies_results, afields] = await db.query(
            "SELECT * FROM allergies WHERE donor_id = " + donor_id);

        let [surgeries_results, sfields] = await db.query(
            "SELECT * FROM allergies WHERE donor_id = " + donor_id);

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

// async functionloadText() {
//     try {
//         const response = await fetch('');
//     }
// }
