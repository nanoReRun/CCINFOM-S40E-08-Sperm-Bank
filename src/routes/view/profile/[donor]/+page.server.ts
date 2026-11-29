import { db } from '#lib/server/db.ts';
import pkg from 'mysql2'; // to resolve typenames
import type { PageServerLoad } from './$types';

const { Types } = pkg;
// use enum values from fields to look up into Types
const typeNames = Object.fromEntries(
  Object.entries(Types).map(([key, value]) => [value, key])
);

export const load: PageServerLoad = async ({ params }) => {
    try {
        let [results, fields] = await db.query('SELECT * FROM donor_profiles WHERE donor_id = ' + params.donor);
        let colmap = Object.fromEntries(
          fields.map(f => [f.name, typeNames[f.type ?? 0]]
        ));

        console.log(colmap)

        return {
            data: results,
            fields: colmap
        };
    } catch (error) {
        console.error('OHHH NNNNOOOOOO WE HAD AN ERROR LOADIIIINNNGGG');
        console.error(error);
        return error;
    }
}
