*** Settings ***
Library           DataDriver    file=../data/Form.xlsx    sheet_name=sheet1
Resource          ../pages/form_page.robot
Library           SeleniumLibrary
Suite Setup       Open Google Form
Suite Teardown    Close All Browsers
Test Template     Fill Google Form Template

*** Test Cases ***
Fill Google Form With Data

*** Keywords ***
Fill Google Form Template
    [Arguments]    ${Name}   ${Email}    ${Address}    ${Phone}
    Fill Form Fields    ${Name}    ${Email}    ${Address}    ${Phone}
    Submit Google Form
    Go To       https://forms.gle/3k7J68rHfPtEoLoK8