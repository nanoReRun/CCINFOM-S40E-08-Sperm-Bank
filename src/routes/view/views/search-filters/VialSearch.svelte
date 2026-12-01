<div>
    <label for="donation-id">Donation ID</label><br />
    <input type="number" id="donation-id" name="donation_id" />
</div>

<div>
    <label for="donor-id">Donor ID</label><br />
    <input type="number" id="donor-id" name="donor_id" />
</div>

<div>
    <label for="donation-date">Donation Date</label><br />
    <input type="date" id="donation-date" name="donation_date" />
</div>

<div>
    <p>Sperm Motility</p>
    <div>
        <label for="min-sperm-motility">Min</label>
        <input
            class="input-size-limiter"
            type="number"
            id="min-sperm-motility"
            name="min_sperm_motility"
            step="0.01"
        />
        <label for="max-sperm-motility">Max</label>
        <input
            class="input-size-limiter"
            type="number"
            id="max-sperm-motility"
            name="max_sperm_motility"
            step="0.01"
        />
    </div>
    <br />
</div>

<div>
    <p>Sperm Concentration</p>
    <div>
        <label for="min-sperm-concentration">Min</label>
        <input
            class="input-size-limiter"
            type="number"
            id="min-sperm-concentration"
            name="min_sperm_concentration"
            step="0.01"
        />
        <label for="max-sperm-concentration">Max</label>
        <input
            class="input-size-limiter"
            type="number"
            id="max-sperm-concentration"
            name="max_sperm_concentration"
            step="0.01"
        />
    </div>
    <br />
</div>

<div>
    <p>Volume</p>
    <div>
        <label for="min-volume">Min</label>
        <input
            class="input-size-limiter"
            type="number"
            id="min-volume"
            name="min_volume"
            step="0.01"
        />
        <label for="max-volume">Max</label>
        <input
            class="input-size-limiter"
            type="number"
            id="max-volume"
            name="max_volume"
            step="0.01"
        />
    </div>
    <br />
</div>

<input required type="submit" id="submit_vial" value="Submit" />
