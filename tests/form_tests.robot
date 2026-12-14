*** Settings ***
Resource          ../resources/common.resource
Resource          ../resources/keywords/form_keywords.resource
Suite Setup       Open Practice Site
Suite Teardown    Close Practice Site

*** Test Cases ***
Verify Basic Form Entry
    [Tags]    smoke    form
    Fill User Details    Alex Doe    alex@example.com    9876543210    123 Automation St
    Select User Country    India
    Select Day Checkbox    Monday
    Textfield Value Should Be    ${NAME_INPUT}    Alex Doe
    Checkbox Should Be Selected    id:monday
    Sleep    60 	