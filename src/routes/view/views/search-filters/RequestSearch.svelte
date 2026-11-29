<div>
    <label for="request-id">Request ID</label><br />
    <input type="number" id="request-id" name="request_id" />
    <br />
</div>

<div>
    <label for="donor">Donor ID</label><br />
    <input type="number" id="donor" name="donor_id" />
    <br />
</div>

<div>
    <label for="recipient-id">Recipient ID</label><br />
    <input type="number" id="recipient-id" name="recipient_id" />
    <br />
</div>

<div>
    <label for="insemination-type">Insemination Type</label><br />
    <select id="insemination-type" name="insemination_type">
        <option value="">--Choose an option--</option>
        <option value="ici">ICI</option>
        <option value="iui">IUI</option>
        <option value="ivf">IVF</option>
    </select>
</div>

<div>
    <label for="status">Status</label><br />
    <select id="status" name="status">
        <option value="">--Choose an option--</option>
        <option value="fulfilled">Fulfilled</option>
        <option value="ongoing">Ongoing</option>
        <option value="cancelled">Cancelled</option>
    </select>
</div>

<div>
    <label for="request-date">Request Date</label><br />
    <input type="date" id="request-date" name="request_date" />
</div>

<div>
    <label for="fulfillment-date">Fulfillment Date</label><br />
    <input type="date" id="fulfillment-date" name="fulfillment_date" />
</div>

<input required type="submit" id="submit_request" value="Filter" />
