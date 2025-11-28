*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${NAME_FIELD}     xpath=//div[@role='heading' and .//span[text()='Name']]/following::input[1]
${EMAIL_FIELD}        xpath=//div[@role='heading' and .//span[text()='Email']]/following::input[1]
${ADDRESS_FIELD}        xpath=//div[@role='heading' and .//span[text()='Address']]/following::textarea[1]
${PHONE_FIELD}        xpath=//div[@role='heading' and .//span[text()='Phone number']]/following::input[1]
${SUBMIT_BUTTON}      xpath=//div[@role='button' and @aria-label='Submit']

*** Keywords ***
Open Google Form
    Open Browser    https://forms.gle/3k7J68rHfPtEoLoK8   chrome
    Maximize Browser Window

Fill Form Fields
    [Arguments]    ${Name}    ${Email}    ${Address}    ${Phone}
    Input Text    ${NAME_FIELD}     ${Name}
    Input Text    ${EMAIL_FIELD}    ${Email}
    Input Text    ${ADDRESS_FIELD}  ${Address}
    Input Text    ${PHONE_FIELD}    ${Phone}
    Sleep    0.5s

Submit Google Form
    Click Element   ${SUBMIT_BUTTON}
    Sleep           1s