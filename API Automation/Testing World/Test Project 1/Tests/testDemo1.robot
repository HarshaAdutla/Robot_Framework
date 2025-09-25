*** Settings ***
Library    RequestsLibrary
Library    Collections
Library    String


*** Variables ***
${base_url}         http://216.10.245.166

*** Test Cases ***
Playing Around With A Dictionary
    &{data}=     Create Dictionary    name=Harsha    lastName=Reddy    Age=28    website=www.namaskarambrother.com
    Log     ${data}
    Dictionary Should Contain Key    ${data}        name    lastName
    Log    ${data}[Age],${data}[name]

    ${url}=    Get From Dictionary    ${data}        website
    Log    ${url}


# Here below I am adding a book to the data base.
Add Book In To Library DataBase
    &{req_body}=     Create Dictionary    name=Na Karma    isbn=HR    aisle=10012    author=Cheppanu
    ${response}=     POST    ${base_url}/Library/Addbook.php    json=${req_body}        expected_status=200
    Log    ${response.json()}
    Dictionary Should Contain Key    ${response.json()}    ID
    ${book_id}=     Get From Dictionary    ${response.json()}    ID
    Log    ${book_id}
    Log    ${response.json()}[Msg]    # I am just logging it here to see in the reports.
    Should Be Equal As Strings    successfully added    ${response.json()}[Msg]
    Status Should Be    200        ${response}


# First we are adding book to the data base, this POST request will give us some response right, so I am storing that
# in to a variable called ${response} so that we can perform some operations on the response.
# The RESPONSE holds everything success code, message, json body, headers, cookies everything.
# So we need to extract the JSON body from the response then we need to perform the validations.


