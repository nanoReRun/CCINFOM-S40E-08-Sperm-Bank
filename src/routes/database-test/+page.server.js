import { db } from '#lib/server/db.ts';

// for loading database date server-side
export async function load() {
    try {
        let results = await(db.query('SELECT * FROM donor_profiles')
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
