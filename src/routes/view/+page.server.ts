import { db } from '#lib/server/db.ts';
import pkg from 'mysql2'; // to resolve typenames
import { fail } from '@sveltejs/kit';
import type { PageServerLoad, Actions } from './$types';

const { Types } = pkg;
// use enum values from fields to look up into Types
const typeNames = Object.fromEntries(
  Object.entries(Types).map(([key, value]) => [value, key])
);


export async function load({ url }) {
    const url_copy = new URL(url);
    const table_name = url_copy.searchParams.get("table_name");
    const search_filters = url_copy.searchParams;

    console.log("loading new table")

    if (table_name !== null && table_name !== '')
    {
        return await loadTable(search_filters);
    }

    return { };
}

/*
    FOR LOADING OF DATA

    searching will be client side
*/

async function loadTable(search_filters: URLSearchParams) {
    const query: {sql: string, values: string[]} = buildQuery(search_filters);

    try {
        let [results, fields] = await db.query(query);
        let colmap = Object.fromEntries(
          fields.map(f => [f.name, typeNames[f.type ?? 0]]
        ));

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

function buildQuery(search_filters: URLSearchParams):  {sql: string, values: string[]} {
    const table_name = search_filters.get("table_name");
    let params: { clauses: string, values: string[] };

    switch (table_name) {
        case "recipients":
            params = buildRecipientClauses(search_filters);
            break;
        case "sperm_requests":
            params = buildRequestClauses(search_filters);
            break;
        case "sperm_vials":
            params = buildVialClauses(search_filters);
            break;
        case "donor_profiles":
            params = buildDonorClauses(search_filters);
            break;
        case "medical_histories":
            params = buildMedicalClauses(search_filters);
            break;
        default:
            params = { clauses: '20 = 20', values: [] };
    }

    return {
        sql: params.clauses,
        values: params.values
    };
}

function buildRecipientClauses(search_filters: URLSearchParams): {clauses: string, values: string[]} {
    const recipient_id = search_filters.get("recipient_id");
    const first_name = search_filters.get("first_name");
    const middle_name = search_filters.get("middle_name");
    const last_name = search_filters.get("last_name");
    const gender = search_filters.get("gender");
    const relationship_status = search_filters.get("relationship_status");

    const query = "SELECT * FROM recipients WHERE ";
    const search_conds = ['20 = 20']; // start with always true condition to prevent syntax error
    const search_vals = [];

    // add WHERE clause for each column
    if (recipient_id) {
        search_conds.push('recipient_id = ?');
        search_vals.push(recipient_id);
    }
    if (first_name) {
        search_conds.push('first_name LIKE ?');
        search_vals.push("%" + first_name + "%");
    }
    if (middle_name) {
        search_conds.push('middle_name LIKE ?');
        search_vals.push("%" + middle_name + "%");
    }
    if (last_name) {
        search_conds.push('last_name LIKE ?');
        search_vals.push("%" + last_name + "%");
    }
    if (gender) {
        search_conds.push('gender = ?');
        search_vals.push(gender);
    }
    if (relationship_status) {
        search_conds.push('relationship_status = ?');
        search_vals.push(relationship_status);
    }

    const where_clause = search_conds.join(" AND ");

    return {
        clauses: query + where_clause,
        values: search_vals
    };
}

function buildRequestClauses(search_filters: URLSearchParams): {clauses: string, values: string[]} {
    const request_id = search_filters.get("request_id");
    const donor_id = search_filters.get("donor_id");
    const recipient_id = search_filters.get("recipient_id");
    const insemination_type = search_filters.get("insemination_type");
    const status= search_filters.get("status");
    const request_date = search_filters.get("request_date");
    const fulfillment_date = search_filters.get("fulfillment_date");

    const query = "SELECT * FROM sperm_requests WHERE ";
    const search_conds = ['20 = 20']; // start with always true condition to prevent syntax error
    const search_vals = [];

    // add WHERE clause for each column
    if (request_id) {
        search_conds.push('request_id = ?');
        search_vals.push(request_id);
    }
    if (donor_id) {
        search_conds.push('donor_id = ?');
        search_vals.push(donor_id);
    }
    if (recipient_id) {
        search_conds.push('recipient_id = ?');
        search_vals.push(recipient_id);
    }
    if (insemination_type) {
        search_conds.push('insemination_type = ?');
        search_vals.push(insemination_type);
    }
    if (status) {
        search_conds.push('status = ?');
        search_vals.push(status);
    }
    if (request_date) {
        search_conds.push('request_date = ?');
        search_vals.push(request_date);
    }
    if (fulfillment_date) {
        search_conds.push('fulfillment_date = ?');
        search_vals.push(fulfillment_date);
    }

    const where_clause = search_conds.join(" AND ");

    return {
        clauses: query + where_clause,
        values: search_vals
    };
}

function buildVialClauses(search_filters: URLSearchParams): { clauses: string, values: string[] } {
    const donation_id = search_filters.get("donation_id");
    const donor_id = search_filters.get("donor_id");
    const donation_date = search_filters.get("donation_date");
    const min_sperm_motility = search_filters.get("min_sperm_motility");
    const max_sperm_motility = search_filters.get("max_sperm_motility");
    const min_sperm_concentration = search_filters.get("min_sperm_concentration");
    const max_sperm_concentration = search_filters.get("max_sperm_concentration");
    const min_volume = search_filters.get("min_volume");
    const max_volume = search_filters.get("max_volume");

    const query = "SELECT * FROM sperm_vials WHERE ";
    const search_conds = ['20 = 20']; // start with always true condition to prevent syntax error
    const search_vals = [];

    // add WHERE clause for each column
    if (donation_id) {
        search_conds.push('donation_id = ?');
        search_vals.push(donation_id);
    }
    if (donor_id) {
        search_conds.push('donor_id = ?');
        search_vals.push(donor_id);
    }
    if (donation_date) {
        search_conds.push('donation_date = ?');
        search_vals.push(donation_date);
    }
    if (min_sperm_motility) {
        search_conds.push('sperm_motility >= ?');
        search_vals.push(min_sperm_motility);
    }
    if (max_sperm_motility) {
        search_conds.push('sperm_motility <= ?');
        search_vals.push(max_sperm_motility);
    }
    if (min_sperm_concentration) {
        search_conds.push('sperm_concentration >= ?');
        search_vals.push(min_sperm_concentration);
    }
    if (max_sperm_concentration) {
        search_conds.push('sperm_concentration <= ?');
        search_vals.push(max_sperm_concentration);
    }
    if (min_volume) {
        search_conds.push('volume >= ?');
        search_vals.push(min_volume);
    }
    if (max_volume) {
        search_conds.push('volume <= ?');
        search_vals.push(max_volume);
    }

    const where_clause = search_conds.join(" AND ");

    return {
        clauses: query + where_clause,
        values: search_vals
    };
}

function buildDonorClauses(search_filters: URLSearchParams): { clauses: string, values: string[] } {
    const donor_id = search_filters.get("donor_id");
    const first_name = search_filters.get("first_name");
    const middle_name = search_filters.get("middle_name");
    const last_name = search_filters.get("last_name");
    const gender = search_filters.get("gender");
    const ancestry = search_filters.get("ancestry");
    const ethnicity = search_filters.get("ethnicity");
    const hair_color = search_filters.get("hair_color");
    const hair_type = search_filters.get("hair_type");
    const hair_texture = search_filters.get("hair_texture");
    const min_height = search_filters.get("min_height");
    const max_height = search_filters.get("max_height");
    const min_weight = search_filters.get("min_weight");
    const max_weight = search_filters.get("max_weight");
    const complexion = search_filters.get("complexion");
    const eye_color = search_filters.get("eye_color");
    const family_limit = search_filters.get("family_limit");
    const blood_type = search_filters.get("blood_type");
    const birthdate = search_filters.get("birthdate");

    const query = "SELECT * FROM donor_profiles WHERE ";
    const search_conds = ['20 = 20']; // start with always true condition to prevent syntax error
    const search_vals = [];

    // add WHERE clause for each column
    if (donor_id) {
        search_conds.push('donor_id = ?');
        search_vals.push(donor_id);
    }
    if (first_name) {
        search_conds.push('first_name LIKE ?');
        search_vals.push("%" + first_name + "%");
    }
    if (middle_name) {
        search_conds.push('middle_name LIKE ?');
        search_vals.push("%" + middle_name + "%");
    }
    if (last_name) {
        search_conds.push('last_name LIKE ?');
        search_vals.push("%" + last_name + "%");
    }
    if (gender) {
        search_conds.push('gender = ?');
        search_vals.push(gender);
    }
    if (ancestry) {
        search_conds.push('ancestry = ?');
        search_vals.push(ancestry);
    }
    if (ethnicity) {
        search_conds.push('ethnicity = ?');
        search_vals.push(ethnicity);
    }
    if (hair_color) {
        search_conds.push('hair_color = ?');
        search_vals.push(hair_color);
    }
    if (hair_type) {
        search_conds.push('hair_type = ?');
        search_vals.push(hair_type);
    }
    if (hair_texture) {
        search_conds.push('hair_texture = ?');
        search_vals.push(hair_texture);
    }
    if (min_height) {
        search_conds.push('height_cm >= ?');
        search_vals.push(min_height);
    }
    if (max_height) {
        search_conds.push('height_cm <= ?');
        search_vals.push(max_height);
    }
    if (min_weight) {
        search_conds.push('weight_kg >= ?');
        search_vals.push(min_weight);
    }
    if (max_weight) {
        search_conds.push('weight_kg <= ?');
        search_vals.push(max_weight);
    }
    if (complexion) {
        search_conds.push('complexion = ?');
        search_vals.push(complexion);
    }
    if (eye_color) {
        search_conds.push('eye_color = ?');
        search_vals.push(eye_color);
    }
    if (family_limit) {
        search_conds.push('family_limit = ?');
        search_vals.push(family_limit);
    }
    if (blood_type) {
        search_conds.push('blood_type = ?');
        search_vals.push(blood_type);
    }
    if (birthdate) {
        search_conds.push('birthdate = ?');
        search_vals.push(birthdate);
    }

    const where_clause = search_conds.join(" AND ");

    return {
        clauses: query + where_clause,
        values: search_vals
    };
}

function buildMedicalClauses(search_filters: URLSearchParams): { clauses: string, values: string[] } {
    const donor_id = search_filters.get("donor_id");
    const first_name = search_filters.get("first_name");
    const middle_name = search_filters.get("middle_name");
    const last_name = search_filters.get("last_name");
    const sex = search_filters.get("sex");
    const maternal_ancestry = search_filters.get("maternal_ancestry");
    const paternal_ancestry = search_filters.get("paternal_ancestry");
    const cmv_status = search_filters.get("cmv_status");
    const allergy = search_filters.get("allergy");
    const surgery = search_filters.get("surgery");

    // wallahi bro
    const query = "SELECT mh.donor_id, dp.first_name, dp.middle_name, dp.last_name, mh.sex, mh.maternal_ancestry, mh.paternal_ancestry, mh.cmv_status, dp.is_deleted " +
        "FROM medical_histories mh " +
        "JOIN donor_profiles dp ON dp.donor_id = mh.donor_id " +
        "LEFT JOIN allergies a ON a.donor_id = mh.donor_id " +
        "LEFT JOIN surgeries s ON s.donor_id = mh.donor_id " +
        "WHERE ";
    const search_conds = ['20 = 20']; // start with always true condition to prevent syntax error
    const search_vals = [];

    // add WHERE clause for each column
    if (donor_id) {
        search_conds.push('mh.donor_id = ?');
        search_vals.push(donor_id);
    }
    if (first_name) {
        search_conds.push('dp.first_name LIKE ?');
        search_vals.push("%" + first_name + "%");
    }
    if (middle_name) {
        search_conds.push('dp.middle_name LIKE ?');
        search_vals.push("%" + middle_name + "%");
    }
    if (last_name) {
        search_conds.push('dp.last_name LIKE ?');
        search_vals.push("%" + last_name + "%");
    }
    if (sex) {
        search_conds.push('mh.sex = ?');
        search_vals.push(sex);
    }
    if (maternal_ancestry) {
        search_conds.push('mh.maternal_ancestry = ?');
        search_vals.push(maternal_ancestry);
    }
    if (paternal_ancestry) {
        search_conds.push('mh.paternal_ancestry = ?');
        search_vals.push(paternal_ancestry);
    }
    if (cmv_status) {
        search_conds.push('mh.cmv_status = ?');
        search_vals.push(cmv_status);
    }
    if (allergy) {
        search_conds.push('a.allergy = ?');
        search_vals.push(allergy);
    }
    if (surgery) {
        search_conds.push('s.surgery = ?');
        search_vals.push(surgery);
    }

    const where_clause = search_conds.join(" AND ");

    console.log(query + where_clause);

    return {
        clauses: query + where_clause,
        values: search_vals
    };
}

function getIds(formData: FormData) {
    const ids = formData.getAll('ids').map(Number);
    return ids.every(Number.isInteger) ? ids : [];
}

/* TODO: Yoooo pls refactor u */
export const actions = {
    updateDonor: async ({ request }) => {
        const data = await request.formData();

        const field = String(data.get('field') ?? '');
        const value = String(data.get('value') ?? '');
        const ids = data.getAll('ids').map(String).filter(Boolean);

        await db.query("UPDATE donor_profiles "+
            "SET ?? = " + "? WHERE " +
            "donor_id IN (?)",
            [
            field,
            value,
            ids
            ])


    },    //await request.formData();

    updateVial: async ({ request }) => {
        const data = await request.formData();

        const field = String(data.get('field') ?? '');
        const value = String(data.get('value') ?? '');
        const ids = data.getAll('ids').map(String).filter(Boolean);

        await db.query("UPDATE sperm_vials "+
                        "SET ?? = " + "? WHERE " +
                        "donation_id IN (?)",
                        [
                        field,
                        value,
                        ids
                        ])

    },

    updateRecipient: async ({ request }) => {
        const data = await request.formData();

        const field = String(data.get('field') ?? '');
        const value = String(data.get('value') ?? '');
        const ids = data.getAll('ids').map(String).filter(Boolean);

        await db.query("UPDATE recipients "+
                        "SET ?? = " + "? WHERE " +
                        "recipient_id IN (?)",
                        [
                        field,
                        value,
                        ids
                        ])

    },

    updateRequest: async ({ request }) => {
        const data = await request.formData();

        const field = String(data.get('field') ?? '');
        const value = String(data.get('value') ?? '');
        const ids = data.getAll('ids').map(String).filter(Boolean);

        await db.query("UPDATE sperm_requests " +
                        "SET ?? = " + "? WHERE " +
                        "request_id IN (?)",
                        [
                        field,
                        value,
                        ids
                        ])

    },

    deleteDonor: async ({ request }) => {
        const data = await request.formData();
        const ids = data.getAll('ids').map(String).filter(Boolean);

        await db.query("UPDATE donor_profiles "+
            "SET is_deleted = " + "1 WHERE " +
            "donor_id IN (?)",
            [ ids ])


    },    //await request.formData();

    deleteVial: async ({ request }) => {
        const data = await request.formData();
        const ids = data.getAll('ids').map(String).filter(Boolean);

        await db.query("UPDATE sperm_vials "+
            "SET is_deleted = " + "1 WHERE " +
            "donor_id IN (?)",
            [ ids ])



    },

    deleteRecipient: async ({ request }) => {
        const data = await request.formData();
        const ids = data.getAll('ids').map(String).filter(Boolean);

        await db.query("UPDATE recipients "+
            "SET is_deleted = " + "1 WHERE " +
            "donor_id IN (?)",
            [ ids ])



    },

    deleteRequest: async ({ request }) => {
        const data = await request.formData();
        const ids = data.getAll('ids').map(String).filter(Boolean);

        await db.query("UPDATE sperm_requests "+
            "SET is_deleted = " + "1 WHERE " +
            "donor_id IN (?)",
            [ ids ])



    },

} satisfies Actions;

