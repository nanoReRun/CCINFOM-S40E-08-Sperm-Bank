import { db } from '#lib/server/db.ts';

export async function load() {
    try {
        let results = await(db.query('SELECT donor_id, name, gender FROM donor_profiles')
            .then(function ([rows, fields]) { // must do due to serialization issues idk
                return rows;
            }));
        return {
            data: results
        };
    } catch (error) {
        console.error('OHHH NNNNOOOOOO WE HAD AN ERROR LOADIIIINNNGGG');
        console.error(error);
        return error;
    }
}