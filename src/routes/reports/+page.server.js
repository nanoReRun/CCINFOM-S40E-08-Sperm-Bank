import { db } from '#lib/server/db.ts';

async function getReports(date1, date2) {
    try {
        const [donations, d_fields] = await(
            db.query(`SELECT D.donor_id AS donor_id, D.first_name AS first_name, 
                D.middle_name AS middle_name, D.last_name AS last_name, 
                D.gender AS gender, 
                COUNT(DISTINCT S.donation_id) AS total_donations, 
                SUM(S.volume) AS total_volume, 
                AVG(S.volume) AS average_volume, 
                AVG(S.sperm_motility) AS average_sperm_motility, 
                AVG(S.sperm_concentration) AS average_sperm_concentration 
                FROM donor_profiles D 
                JOIN sperm_vials S ON D.donor_id = S.donor_id 
                WHERE S.donation_date BETWEEN ? AND ?
                GROUP BY D.donor_id, D.first_name, D.middle_name, D.last_name;`,
                [date1, date2])
        );
        const [requests, r_fields] = await(
            db.query(`SELECT D.donor_id AS donor_id, D.first_name AS first_name, 
                D.middle_name AS middle_name, D.last_name AS last_name, 
                COUNT(DISTINCT R.request_id) AS total_requests, 
                COUNT(CASE WHEN R.insemination_type = 'ici' THEN R.request_id END) AS total_ici, 
                COUNT(CASE WHEN R.insemination_type = 'iui' THEN R.request_id END) AS total_iui, 
                COUNT(CASE WHEN R.insemination_type = 'ivf' THEN R.request_id END) AS total_ivf 
                FROM donor_profiles D 
                JOIN sperm_requests R ON D.donor_id = R.donor_id 
                WHERE R.fulfillment_date IS NOT NULL AND R.request_date > ? AND R.fulfillment_date < ? 
                GROUP BY D.donor_id, D.first_name, D.middle_name, D.last_name;`,
                [date1, date2])
        );
        console.log(donations)
        console.log(requests)
        return {
            donations, requests
        };
    } catch (error) {
        console.error('OHHH NNNNOOOOOO WE HAD AN ERROR LOADIIIINNNGGG');
        console.error(error);
        return error;
    }
}

export async function load() {
    return {
        donations: [],
        requests: []
    }
}

/** @type {import('./$types').Actions} */
export const actions = {
    default: async ({ request }) => {
        const data = await request.formData();
        const date1 = data.get('start_date');
        const date2 = data.get('end_date');
        try {
            const {donations, requests} = await getReports(date1, date2);
            return {
                donations, requests,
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