*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}               https://testautomationpractice.blogspot.com/
${CHROME_BINARY}     C:/Users/Raju/Downloads/chrome-win64/chrome-win64/chrome.exe
${DRIVER_PATH}       C:/Users/Raju/AppData/Local/Programs/Python/Python38/Scripts/chromedriver.exe

*** Keywords ***
Open Practice Site
    Open Browser    ${URL}    chrome    options=binary_location="${CHROME_BINARY}"    executable_path=${DRIVER_PATH}
    Maximize Browser Window
    
Close Practice Site
    Close All Browsers

