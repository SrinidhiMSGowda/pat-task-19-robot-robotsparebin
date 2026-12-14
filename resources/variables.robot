*** Variables ***
# Application under test and browser
${URL}              https://robotsparebinindustries.com/
${BROWSER}          chrome
# Demo credentials - printed on the site's own login page
${USERNAME}         maria
${PASSWORD}         thoushallnotpass
# Locators
${USERNAME_FIELD}   id=username
${PASSWORD_FIELD}   id=password
${LOGIN_BUTTON}     css=button[type='submit']
${SALES_FORM}       id=sales-form
${LOGOUT_BUTTON}    id=logout
${TIMEOUT}          15s
