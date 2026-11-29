<script lang="ts">
    import Searchbar from './DropdownSelect/Searchbar.svelte';
    let { rows, name } = $props();

    const parsed_rows = rows.map(parseRow);

    let menu_open = $state(false);
    let input_str = $state('');
    let filteredItems = $state([]);

    // function searchItems() {
    //     return rows.filter(row => )
    // }

    const handleInput = () => {
        if (input_str.length > 0) {
            menu_open = true;
        } else {
            menu_open = false;
        }

        filteredItems = [];
        const input_str_lower = input_str.toLowerCase();

        for (const x of parsed_rows) {
            // if input_str is in the pk or name
            if (
                x[0].toString().includes(input_str_lower) ||
                x[1].toLowerCase().includes(input_str_lower)
            )
                filteredItems.push(x);
        }

        return filteredItems;
    };

    function parseRow(row: any) {
        // get primary key
        const pk = Object.values(row)[0];
        const first_name = row.first_name + ' ';
        const middle_name =
            row.middle_name === '' || row.middle_name === null
                ? ''
                : row.middle_name + ' ';
        const last_name = row.last_name;

        return [pk, first_name + middle_name + last_name];
    }

    function selectItem(item: string) {
        input_str = item[0];
        menu_open = false;
    }
</script>

<div id="myDropdown" class="dropdown" onfocusout={() => (menu_open = false)}>
    <Searchbar name={name} bind:input_str on:input={handleInput} />
    <!-- MENU -->
    {#if filteredItems.length > 0}
        <div class="dropdown-content" class:show={!menu_open}>
            {#each filteredItems as item}
                <div
                    class="search-row"
                    onmousedown={(e) => e.preventDefault()}
                    onclick={() => selectItem(item)}
                >
                    {item[0]}: {item[1]}
                </div>
                <br />
            {/each}
        </div>
    {/if}
</div>

<style>
    .dropdown {
        max-width: 100px;
    }

    .show {
        visibility: hidden;
    }

    .dropdown-content {
        position: absolute;
        background-color: #f6f6f6;
        border: 1px solid #ddd;
        z-index: 1;
        max-width: 200px;
        max-height: 500px;
        overflow-y: auto;
        padding: 10px;
        padding-bottom: 0px;
    }

    .search-row {
        margin: 0px;
        display: block;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
        cursor: pointer;
    }
</style>
