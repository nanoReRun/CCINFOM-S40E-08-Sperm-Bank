import { db } from '#lib/server/db.ts';
import pkg from 'mysql2'; // to resolve typenames

const { Types } = pkg;
// use enum values from fields to look up into Types
const typeNames = Object.fromEntries(
  Object.entries(Types).map(([key, value]) => [value, key])
);


export async function load({ url }) {
    const table_name = url.searchParams.get('table_name');
    console.log("loading new table")

    if (table_name !== null && table_name !== '')
    {
        return await loadTable(table_name ?? '');
    }

    return { };
}

/*
    FOR LOADING OF DATA

    searching will be client side
*/

async function loadTable(table_name: string) {
    try {
        let [results, fields] = await db.query('SELECT * FROM ' + table_name);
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
