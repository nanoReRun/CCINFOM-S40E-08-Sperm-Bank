<div>
    <label for="recipient-id">Recipient ID</label><br />
    <input type="number" id="recipient-id" name="recipient_id" />
</div>

<div>
    <label for="first-name">First name</label><br />
    <input type="text" id="first-name" name="first_name" />
</div>

<div>
    <label for="middle-name">Middle name</label><br />
    <input type="text" id="middle-name" name="middle_name" />
</div>

<div>
    <label for="last-name">Last name</label><br />
    <input type="text" id="last-name" name="last_name" />
</div>

<div>
    <label for="gender">Gender</label><br />
    <select id="gender" name="gender">
        <option value="">--Choose an option--</option>
        <option value="man">Man</option>
        <option value="woman">Woman</option>
        <option value="nonbinary">Non-binary</option>
        <option value="transman">Transgender Man</option>
        <option value="transwoman">Transgender Woman</option>
        <option value="other">Other</option>
    </select>
</div>

<div>
    <label for="civil-status">Civil Status</label><br />
    <select id="civil-status" name="relationship_status">
        <option value="">--Choose an option--</option>
        <option value="single">Single</option>
        <option value="married">Married</option>
        <option value="widowed">Widowed</option>
        <option value="annulled">Annulled</option>
        <option value="separated">Legally Separated</option>
        <option value="divorced">Divorced</option>
    </select>
</div>

<input required type="submit" id="submit_recipient" value="Filter" />
