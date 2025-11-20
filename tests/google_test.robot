*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}        https://www.google.com
${BROWSER}    chrome

*** Test Cases ***
Verify Google Page Title
    Open Browser    ${URL}    ${BROWSER}
    Title Should Be    Google
    Close Browser
