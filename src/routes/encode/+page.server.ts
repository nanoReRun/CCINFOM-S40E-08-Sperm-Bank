import { db } from '#lib/server/db.ts';
import type { ResultSetHeader } from "mysql2";
import type { PageServerLoad, Actions } from './$types';

// pre-load
export async function load() {
    try {
        let donor_results = await(db.query('SELECT * FROM donor_profiles')
            .then(function ([rows, fields]) { // must do due to serialization issues idk
                return rows;
            }));
        let recipient_results = await(db.query('SELECT * FROM recipients')
            .then(function ([rows, fields]) { // must do due to serialization issues idk
                return rows;
            }));
        return {
            data: {
                donors: donor_results,
                recipients: recipient_results
            }
        };
    } catch (error) {
        console.error('OHHH NNNNOOOOOO WE HAD AN ERROR LOADIIIINNNGGG');
        console.error(error);
        return error;
    }
}

export const actions = {
    submitDonor: async ({ request }) => {
        const data = await request.formData();

        // console.log(data);

        // insert into donor_profiles
        const donor_profile_query: string = "INSERT INTO donor_profiles " +
            "(first_name, middle_name, last_name, gender, ancestry, ethnicity, hair_color, hair_type, hair_texture, height_cm, weight_kg, complexion, eye_color, family_limit, blood_type, birthdate, is_deleted) " +
            "VALUES(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);";

        const [donor_profile_result] = await db.query<ResultSetHeader>(donor_profile_query, [
                data.get("first_name"),
                data.get("middle_name"),
                data.get("last_name"),
                data.get("gender"),
                data.get("ancestry"),
                data.get("ethnicity"),
                data.get("hair_color"),
                data.get("hair_type"),
                data.get("hair_texture"),
                data.get("height"),
                data.get("weight"),
                data.get("complexion"),
                data.get("eye_color"),
                data.get("family_limit"),
                data.get("blood_type"),
                data.get("birthdate"),
                false
            ]
        );
        const inserted_donor_id = donor_profile_result.insertId;

        // insert into medical_history
        const medical_history_query: string = "INSERT INTO medical_histories " +
            "(donor_id, sex, maternal_ancestry, paternal_ancestry, cmv_status, is_deleted) " +
            "VALUES(?, ?, ?, ?, ?, ?);";

        const [medical_history_result] = await db.query<ResultSetHeader>(medical_history_query, [
            inserted_donor_id,
            data.get("sex"),
            data.get("maternal_ancestry"),
            data.get("paternal_ancestry"),
            data.get("cmv_status"),
            false
            ]
        );

        const form_allergy = data.get("allergies");
        const form_surgery = data.get("surgeries");

        // insert for allergies
        if (form_allergy !== null && form_allergy?.toString().trim() !== '') {
            const allergies_query = "INSERT IGNORE INTO allergies (donor_id, allergy) VALUES ?;"

            // break up allergies by line
            const allergies: string[] = form_allergy?.toString().split("\n") ?? [""];
            const allergy_rows: (number | string)[][] = [];

            // turn into array of rows for bulk insert
            for (const allergy of allergies) {
                const allergy_row: [number, string] = [inserted_donor_id, allergy];
                allergy_rows.push(allergy_row);
            }

            // bulk insert
            await db.query(allergies_query, [allergy_rows]);
        }

        // insert for surgeries
        if (form_surgery !== null && form_surgery?.toString().trim() !== '') {
            const surgeries_query = "INSERT IGNORE INTO surgeries (donor_id, surgery) VALUES ?;"

            // break up surgeries by line
            const surgeries: string[] = form_surgery?.toString().split("\n") ?? [];
            const surgery_rows: (number | string)[][] = [];

            // turn into array of rows for bulk insert
            for (const surgery of surgeries) {
                const surgery_row: [number, string] = [inserted_donor_id, surgery];
                surgery_rows.push(surgery_row);
            }

            // bulk insert
            await db.query(surgeries_query, [surgery_rows]);
        }

    },

    submitRecipient: async ({ request }) => {
        const data = await request.formData();

        // insert into donor_profiles
        const donor_profile_query: string = "INSERT INTO recipients " +
            "(first_name, middle_name, last_name, gender, relationship_status, is_deleted) " +
            "VALUES(?, ?, ?, ?, ?, ?);";

        const [donor_profile_result] = await db.query<ResultSetHeader>(donor_profile_query, [
                data.get("first_name"),
                data.get("middle_name"),
                data.get("last_name"),
                data.get("gender"),
                data.get("relationship_status"),
                false
            ]
        );


    },

    submitVial: async ({ request }) => {
        const data = await request.formData();

        // insert into donor_profiles
        const donor_profile_query: string = "INSERT INTO sperm_vials " +
            "(donor_id, donation_date, sperm_motility, sperm_concentration, volume, is_deleted) " +
            "VALUES(?, ?, ?, ?, ?, ?);";

        const [donor_profile_result] = await db.query<ResultSetHeader>(donor_profile_query, [
                data.get("donor_id"),
                data.get("donation_date"),
                data.get("sperm_motility"),
                data.get("sperm_concentration"),
                data.get("volume"),
                false
            ]
        );


    },

    submitRequest: async ({ request }) => {
        const data = await request.formData();

        console.log(data);

        // insert into donor_profiles
        const donor_profile_query: string = "INSERT INTO sperm_requests " +
            "(recipient_id, donor_id, insemination_type, status, request_date, is_deleted) " +
            "VALUES(?, ?, ?, ?, ?, ?);";

        const [donor_profile_result] = await db.query<ResultSetHeader>(donor_profile_query, [
                data.get("recipient_id"),
                data.get("donor_id"),
                data.get("insemination_type"),
                "ongoing",
                data.get("request_date"),
                false
            ]
        );


    },
} satisfies Actions;
