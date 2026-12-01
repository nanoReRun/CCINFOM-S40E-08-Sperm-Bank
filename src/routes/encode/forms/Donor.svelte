<script lang="ts">
    // calculate the minimum date
    const REQUIRED_BDAY = new Date(Date.now());
    REQUIRED_BDAY.setFullYear(REQUIRED_BDAY.getFullYear() - 18);
    const REQUIRED_BDAY_TEXT = REQUIRED_BDAY.toISOString().substring(0, 10);

    // forms will be hidden via css instead of svelte if else to make sure that
    // no form data is lost
    let form_step = $state(1);
</script>

<form method="POST" action="?/submitDonor">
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
                    settled to 1 variable in the script itself -->

    <div class={{ inputs: true, hidden: form_step !== 1 }}>
        <div class="input-subsection">
            <div>
                <label for="first-name">First name</label><br />
                <input required type="text" id="first-name" name="first_name" />
            </div>

            <div>
                <label for="middle-name">Middle name</label><br />
                <input
                    required
                    type="text"
                    id="middle-name"
                    name="middle_name"
                />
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
                    <option value="nonbinary">Non-binary</option>
                    <option value="transwoman">Transgender Woman</option>
                    <option value="other">Other</option>
                </select>
            </div>

            <div>
                <label for="ancestry">Ancestry</label><br />
                <input required type="text" id="ancestry" name="ancestry" />
            </div>

            <div>
                <label for="ethnicity">Ethnicity</label><br />
                <input required type="text" id="ethnicity" name="ethnicity" />
            </div>
        </div>

        <div class="input-subsection">
            <!-- from: https://medlineplus.gov/genetics/understanding/traits/haircolor/ -->
            <div>
                <label for="hair-color">Hair Color</label><br />
                <select required id="hair-color" name="hair_color">
                    <option value="">--Choose an option--</option>
                    <option value="black">Black</option>
                    <option value="brown">Brown</option>
                    <option value="blond">Blond</option>
                    <option value="red">Red</option>
                </select>
            </div>

            <!-- taken from: https://www.seppic.com/article/natural-hair-types -->
            <div>
                <label for="hair-type">Hair Type</label><br />
                <select required id="hair-type" name="hair_type">
                    <option value="">--Choose an option--</option>
                    <option value="straight">Straight</option>
                    <option value="wavy">Wavy</option>
                    <option value="curly">Curly</option>
                    <option value="coily">Coily</option>
                </select>
            </div>

            <!-- from: https://www.md-factor.com/blogs/hair-care/what-is-my-hair-type-and-texture-lets-learn-how-you-determine-your-hair-type -->
            <div>
                <label for="hair-texture">Hair Texture</label><br />
                <select required id="hair-texture" name="hair_texture">
                    <option value="">--Choose an option--</option>
                    <option value="fine">Fine</option>
                    <option value="medium">Medium</option>
                    <option value="coarse">Coarse</option>
                </select>
            </div>
        </div>

        <div class="input-subsection">
            <div>
                <label for="height">Height (in cm)</label><br />
                <input required type="number" id="height" name="height" />
            </div>

            <div>
                <label for="weight">Weight (in kg)</label><br />
                <input required type="number" id="weight" name="weight" />
            </div>
        </div>

        <div class="input-subsection">
            <!-- taken from https://dermnetnz.org/topics/skin-phototype -->
            <div>
                <label for="complexion">Complexion</label><br />
                <select required id="complexion" name="complexion">
                    <option value="">--Choose an option--</option>
                    <option value="pale">Pale</option>
                    <option value="fair">Fair</option>
                    <option value="darker_white">Darker White</option>
                    <option value="light_brown">Light Brown</option>
                    <option value="brown">Brown</option>
                    <option value="black">Black/Dark Brown</option>
                </select>
            </div>

            <!-- from: https://www.medicalnewstoday.com/articles/eye-color-percentage#eye-color-around-the-world -->
            <div>
                <label for="eye-color">Eye Color</label><br />
                <select required id="eye-color" name="eye_color">
                    <option value="">--Choose an option--</option>
                    <option value="brown">Brown</option>
                    <option value="blue">Blue</option>
                    <option value="hazel">Hazel</option>
                    <option value="green">Green</option>
                    <option value="gray">Gray</option>
                    <option value="red">Red</option>
                </select>
            </div>
        </div>

        <div class="input-subsection">
            <!-- from: https://www.redcrossblood.org/donate-blood/blood-types.html -->
            <div>
                <label for="blood-type">Blood type</label><br />
                <select required id="blood-type" name="blood_type">
                    <option value="">--Choose an option--</option>
                    <option value="A+">A+</option>
                    <option value="A-">A-</option>
                    <option value="B+">B+</option>
                    <option value="B-">B-</option>
                    <option value="AB+">AB+</option>
                    <option value="AB-">AB-</option>
                    <option value="O+">O+</option>
                    <option value="O-">O-</option>
                </select>
            </div>

            <div>
                <label for="birthdate">Birth Date</label><br />
                <input
                    required
                    type="date"
                    id="birthdate"
                    name="birthdate"
                    max={REQUIRED_BDAY_TEXT}
                />
            </div>
        </div>

        <div class="input-subsection">
            <div>
                <label for="family-limit">Family Limit</label><br />
                <input
                    required
                    type="number"
                    id="family-limit"
                    name="family_limit"
                    min="1"
                />
            </div>
        </div>
    </div>

    <div class={{ 'input-endbuttons': true, hidden: form_step !== 1 }}>
        <button onclick={() => form_step++}>Next</button>
    </div>

    <div class={{ inputs: true, hidden: form_step !== 2 }}>
        <div>
            <label for="cmv-status">CMV Status</label><br />
            <select required id="cmv-status" name="cmv_status">
                <option value="">--Choose an option--</option>
                <option value="positive">Positive</option>
                <option value="negative">Negative</option>
            </select>
        </div>

        <div>
            <label for="sex">Sex</label><br />
            <select required id="sex" name="sex">
                <option value="">--Choose an option--</option>
                <option value="m">Male</option>
                <option value="f">Female</option>
            </select>
        </div>

        <div>
            <label for="maternal-ancestry">Maternal Ancestry</label><br />
            <input
                required
                type="text"
                id="maternal-ancestry"
                name="maternal_ancestry"
            />
        </div>

        <div>
            <label for="paternal-ancestry">Paternal Ancestry</label><br />
            <input
                required
                type="text"
                id="paternal-ancestry"
                name="paternal_ancestry"
            />
        </div>

        <div>
            <label for="allergies">Allergies (separate by line)</label><br />
            <textarea id="allergies" name="allergies"></textarea>
        </div>

        <div>
            <label for="surgeries">Surgeries (separate by line)</label><br />
            <textarea id="surgeries" name="surgeries"></textarea>
        </div>
    </div>
    <div class={{ 'input-endbuttons': true, hidden: form_step !== 2 }}>
        <button onclick={() => form_step--}>Back</button>
        <input
            class="input-endbutton"
            required
            type="submit"
            id="submit_donor"
            value="Submit"
        />
    </div>
</form>

<style>
    textarea {
        resize: none; /* let's not. */
    }
</style>
