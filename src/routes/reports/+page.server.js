import { db } from '#lib/server/db.ts';

export async function load() {
    return {}; // needed so that server hook runs
}

async function getReports(date1, date2) {
    try {
        const [donations, donations_fields] = await(
            db.query(`SELECT D.donor_id AS donor_id,
                D.first_name, D.middle_name, D.last_name,
                D.gender AS gender,
                COUNT(S.donor_id) AS total_donations,
                SUM(S.volume) AS total_volume,
                AVG(S.volume) AS average_volume,
                AVG(S.sperm_motility) AS average_sperm_motility,
                AVG(S.sperm_concentration) AS average_sperm_concentration,
                D.is_deleted
                FROM donor_profiles D
                JOIN sperm_vials S ON D.donor_id = S.donor_id
                WHERE S.donation_date BETWEEN ? AND ?
                GROUP BY D.donor_id, D.first_name, D.middle_name, D.last_name;`,
                [date1, date2])
        );
        const [requests, requests_fields] = await(
            db.query(`SELECT D.donor_id AS donor_id,
                D.first_name, D.middle_name, D.last_name,
                COUNT(R.request_id) AS total_requests,
                COUNT(CASE WHEN R.insemination_type = 'ici' THEN R.request_id END) AS total_ICI,
                COUNT(CASE WHEN R.insemination_type = 'iui' THEN R.request_id END) AS total_IUI,
                COUNT(CASE WHEN R.insemination_type = 'ivf' THEN R.request_id END) AS total_IVF,
                D.is_deleted
                FROM donor_profiles D
                JOIN sperm_requests R ON D.donor_id = R.donor_id
                WHERE R.fulfillment_date IS NOT NULL AND R.request_date > ? AND R.fulfillment_date < ?
                GROUP BY D.donor_id, D.first_name, D.middle_name, D.last_name;`,
                [date1, date2])
        );

        const parsed_requests_fields = Object.fromEntries(
          requests_fields.map(f => [f.name]
            ));
        const parsed_donation_fields = Object.fromEntries(
          donations_fields.map(f => [f.name]
            ));
        return {
            donations: donations, requests: requests,
            donations_fields: parsed_donation_fields,
            requests_fields: parsed_requests_fields
        };
    } catch (error) {
        console.error('OHHH NNNNOOOOOO WE HAD AN ERROR LOADIIIINNNGGG');
        console.error(error);
        return error;
    }
}

/** @type {import('./$types').Actions} */
export const actions = {
    loadReport: async ({ request }) => {
        const data = await request.formData();
        const date1 = data.get('start_date');
        const date2 = data.get('end_date');
        try {
            const {donations, requests, donations_fields, requests_fields} = await getReports(date1, date2);
            return {
                donations, requests,
                donations_fields, requests_fields,
                start_date: date1, end_date: date2
            };
        }
        catch (error) {
            console.error('OHHH NNNNOOOOOO WE HAD AN ERROR LOADIIIINNNGGG');
            console.error(error);
            return error;
        }
    }
}
