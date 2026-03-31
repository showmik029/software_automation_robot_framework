*** Settings ***
# Import all the libraries required by the assignment
Library    OperatingSystem
Library    Collections
Library    String
Library    Dialogs
Library    FakerLibrary  locale=fi_FI

*** Variables ***
# Using a variable for the fixed file
${ADDRESS_FILE}    address.txt

*** Test Cases ***
Test Case 1: Remove The Address File
    [Documentation]    Removes an existing address file.
    ...                First, it creates a dummy file to ensure the
    ...                'Remove' keyword has something to remove.
    [Tags]    Test-1

    Create File    ${ADDRESS_FILE}    This is the first line to be logged
    Remove Existing Address File    ${ADDRESS_FILE}
    File Should Not Exist    ${ADDRESS_FILE}
    Remove Existing Address File    ${ADDRESS_FILE}

Test Case 2: Create A New Address File
    [Documentation]    Creates a new address file based on user input.
    [Tags]    Test-2

    # STEP 1: Get 5 random names
    ${name_options} =    Get Random Names    5

    # STEP 2: Show selection dialog to the user
    ${chosen_name} =    Get Selection From User
    ...    Choose a name
    ...    @{name_options}

    # STEP 3: Get random address details using FakerLibrary
    ${street} =    FakerLibrary.Street Address
    ${postcode} =    FakerLibrary.Postcode
    ${city} =    FakerLibrary.City
    ${city_line} =    Catenate  ${postcode}    ${city}

    # STEP 4: Format the content for the file
    ${file_content} =    Catenate    SEPARATOR=\n
    ...    ${chosen_name}
    ...    ${street}
    ...    ${city_line}

    # STEP 5: Create the file with the content
    Create File    ${ADDRESS_FILE}    ${file_content}

Test Case 3: Check Address File Content
    [Documentation]    Checks that the address file contains three lines.
    ...                This test relies on "Test Case 2" to run first.
    [Tags]    Test-3

    # STEP 1: Read the content of the file created in the previous test
    ${content} =    Get File    ${ADDRESS_FILE}

    # STEP 2: Get the number of lines from the content
    ${line_count} =    Get Line Count    ${content}

    # VERIFY: Check that the line count is exactly 3
    Should Be Equal As Integers    ${line_count}    3

*** Keywords ***
Get Random Names
    [Documentation]    Implements the "Get Random Names" keyword.
    [Arguments]    ${count}

    # Create an empty list
    ${names_list} =    Create List

    # Loop 'count' times
    FOR    ${i}    IN RANGE    ${count}
        # Get a random name from FakerLibrary
        ${random_name} =    FakerLibrary.Name
        # Add the name to our list
        Append To List    ${names_list}    ${random_name}
    END

    # Return the completed list
    RETURN    ${names_list}

Remove Existing Address File
    [Documentation]    Implements the "Remove Existing Address File" keyword.
    [Arguments]    ${filename}

    # Check if the file exists. Store the result (True/False) in ${status}
    ${status} =    Run Keyword And Return Status    File Should Exist    ${filename}

    # IF the file existed (${status} is True)
    IF    ${status}
        # Get the file's content to read the first line
        ${content} =    Get File    ${filename}
        ${lines} =    Split To Lines    ${content}
        ${first_line} =    Get From List    ${lines}    0

        # Log the first line as required
        Log    Removing file for person: ${first_line}

        # Remove the file
        Remove File    ${filename}
    ELSE
        Log    File '${filename}' does not exist, nothing to remove.
    END