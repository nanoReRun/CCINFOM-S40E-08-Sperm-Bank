<script lang="ts">
    // calculate the minimum date
    const REQUIRED_BDAY = new Date(Date.now());
    REQUIRED_BDAY.setFullYear(REQUIRED_BDAY.getFullYear() - 18);
    const REQUIRED_BDAY_TEXT = REQUIRED_BDAY.toISOString().substring(0, 10);
</script>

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
        <option value="nonbinary">Non-binary</option>
        <option value="transwoman">Transgender Woman</option>
        <option value="other">Other</option>
    </select>
</div>

<div>
    <label for="ancestry">Ancestry</label><br />
    <input type="text" id="ancestry" name="ancestry" />
</div>

<div>
    <label for="ethnicity">Ethnicity</label><br />
    <input type="text" id="ethnicity" name="ethnicity" />
</div>

<!-- from: https://medlineplus.gov/genetics/understanding/traits/haircolor/ -->
<div>
    <label for="hair-color">Hair Color</label><br />
    <select id="hair-color" name="hair_color">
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
    <select id="hair-type" name="hair_type">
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
    <select id="hair-texture" name="hair_texture">
        <option value="">--Choose an option--</option>
        <option value="fine">Fine</option>
        <option value="medium">Medium</option>
        <option value="coarse">Coarse</option>
    </select>
</div>

<div>
    <text>Height</text>
    <div>
        <label for="min-height">Min</label>
        <input
            class="input-size-limiter"
            type="number"
            id="min-height"
            name="min_height"
            step="0.01"
        />
        <label for="max-height">Max</label>
        <input
            class="input-size-limiter"
            type="number"
            id="max-height"
            name="max_height"
            step="0.01"
        />
    </div>
    <br />
</div>

<div>
    <text>Weight</text>
    <div>
        <label for="min-weight">Min</label>
        <input
            class="input-size-limiter"
            type="number"
            id="min-weight"
            name="min_weight"
            step="0.01"
        />
        <label for="max-weight">Max</label>
        <input
            class="input-size-limiter"
            type="number"
            id="max-weight"
            name="max_weight"
            step="0.01"
        />
    </div>
    <br />
</div>

<!-- taken from https://dermnetnz.org/topics/skin-phototype -->
<div>
    <label for="complexion">Complexion</label><br />
    <select id="complexion" name="complexion">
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
    <select id="eye-color" name="eye_color">
        <option value="">--Choose an option--</option>
        <option value="brown">Brown</option>
        <option value="blue">Blue</option>
        <option value="hazel">Hazel</option>
        <option value="green">Green</option>
        <option value="gray">Gray</option>
        <option value="red">Red</option>
    </select>
</div>

<div>
    <label for="family-limit">Family Limit</label><br />
    <input type="number" id="family-limit" name="family_limit" min="1" />
</div>

<!-- from: https://www.redcrossblood.org/donate-blood/blood-types.html -->
<div>
    <label for="blood-type">Blood type</label><br />
    <select id="blood-type" name="blood_type">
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
        type="date"
        id="birthdate"
        name="birthdate"
        max={REQUIRED_BDAY_TEXT}
    />
</div>

<input required type="submit" id="submit_donor" value="Filter" />
