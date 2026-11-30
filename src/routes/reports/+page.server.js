import { db } from '#lib/server/db.ts';

export async function load() {
    try {
        const [donations, requests] = await Promise.all([
            db.query(
                `SELECT D.donor_id, D.name, D.gender, 
                COUNT(DISTINCT S.donation_id), SUM(S.volume), 
                AVG(S.volume), AVG(S.sperm_motility), AVG(S.sperm_concentration) 
                FROM donor_profiles D 
                JOIN sperm_vials S 
                ON D.donor_id = S.donor_id 
                WHERE S.donation_date BETWEEN date_1 AND date_2
                GROUP BY D.donor_id`
            ),
            db.query(
                `SELECT D. donor_id, D.name, 
                COUNT(DISTINCT R.request_id), 
                COUNT(CASE WHEN R.insemination_type = 'ICI' THEN 1 END), 
                COUNT(CASE WHEN R.insemination_type = 'IUI' THEN 1), 
                COUNT(CASE WHEN R.insemination_type = 'IVF' THEN 1) 
                FROM donor_profiles D 
                JOIN sperm_requests R 
                ON D.donor_id = R.donor_id 
                WHERE R.fulfillment_date IS NOT NULL AND R.fulfillment_date BETWEEN date_1 AND date_2 
                GROUP BY D.name, D.donor_id`
            )
        ]);
        return {
            donations, requests
        };
    } catch (error) {
        console.error('OHHH NNNNOOOOOO WE HAD AN ERROR LOADIIIINNNGGG');
        console.error(error);
        return error;
    }
}