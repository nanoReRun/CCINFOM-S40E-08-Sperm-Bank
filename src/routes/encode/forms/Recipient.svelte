<script lang="ts">
    import { derived } from 'svelte/store';
</script>

<!-- TODO: match names to that of the database columns -->
<form method="POST" action="?/submitRecipient">
    <!-- learnign attributes for the first time lol dumping my notes here -->
    <!--
        label
            for: matches the id of an input
        input
            required type: self explanatory
            id: uniquely identifies the input (duh)
            name: the variable the input will be saved into
                not unqiue, can assign multiple inputs to one variable
                e.g. every input of a checklist can have different ids, but gets
                     settled to 1 variable in the script itself

    -->
    <div class="inputs">
        <div class="input-subsection">
            <div>
                <label for="first-name">First name</label><br />
                <input required type="text" id="first-name" name="first_name" />
            </div>

            <div>
                <label for="middle-name">Middle name</label><br />
                <input type="text" id="middle-name" name="middle_name" />
            </div>

            <div>
                <label for="last-name">Last name</label><br />
                <input required type="text" id="last-name" name="last_name" />
            </div>
        </div>

        <div class="input-subsection">
            <div>
                <label for="gender">Gender</label><br />
                <select required id="gender" name="gender">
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
                <select required id="civil-status" name="relationship_status">
                    <option value="">--Choose an option--</option>
                    <option value="single">Single</option>
                    <option value="married">Married</option>
                    <option value="widowed">Widowed</option>
                    <option value="annulled">Annulled</option>
                    <option value="separated">Legally Separated</option>
                    <option value="divorced">Divorced</option>
                </select>
            </div>
        </div>
    </div>

    <div class="input-endbuttons">
        <input required type="submit" id="submit_recipient" value="Submit" />
    </div>
</form>
