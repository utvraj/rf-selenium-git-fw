*** Settings ***
Library      SeleniumLibrary
Library      String
Variables    ../locators/form_locators.py

*** Keywords ***
Fill User Details
    [Arguments]    ${name}    ${email}    ${phone}    ${address}
    Input Text    ${NAME_INPUT}       ${name}
    Input Text    ${EMAIL_INPUT}      ${email}
    Input Text    ${PHONE_INPUT}      ${phone}
    Input Text    ${ADDRESS_INPUT}    ${address}

Select User Country
    [Arguments]    ${country}
    Select From List By Label    ${COUNTRY_DROPDOWN}    ${country}

Select Day Checkbox
    [Arguments]    ${day}
    ${day_lower}=    Convert To Lower Case    ${day}
    Select Checkbox    id:${day_lower}
