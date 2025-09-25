
# Here I am performing the GET and DELETE Requests. That's why I am using the above script bcz we already added a book
# using it.

*** Settings ***
Library    Collections
Library    RequestsLibrary

*** Variables ***
#${base_url}         https://rahulshettyacademy.com
${base_url}         http://216.10.245.166
${book_id}
${book_name}        Na Istam

*** Test Cases ***

Playing Around With A Dictionary
    &{data}=     Create Dictionary    name=Harsha    lastName=Reddy    Age=28    website=www.namaskarambrother.com
    Log     ${data}
    Dictionary Should Contain Key    ${data}        name    lastName
    Log    ${data}[Age],${data}[name]

    ${url}=    Get From Dictionary    ${data}        website
    Log    ${url}

# Here below I am adding a book to the data base.

Validate Add Request For Books In To Library DataBase
    [Tags]    API
    &{req_body}=     Create Dictionary    name=${book_name}    isbn=HR5B098    aisle=0A13    author=Neekendhuku
    ${response}=     POST    ${base_url}/Library/Addbook.php    json=${req_body}        expected_status=200
    Log    ${response.json()}
    Dictionary Should Contain Key    ${response.json()}    ID
    ${book_id}=     Get From Dictionary    ${response.json()}    ID
    Set Global Variable    ${book_id}
    Log    ${book_id}
    Log    ${response.json()}[Msg]    # I am just logging it here to see in the reports.
    Should Be Equal As Strings    successfully added    ${response.json()}[Msg]
    Status Should Be    200        ${response}

# Retrieving a book which we just added to the database.
# To Retrieve the data we need to use the book ID. Here book id is defined inside a test cases so we need to make it
# a global variable, to do that we need to create a variable in the *** Variables *** section with empty value and
# set this in here as global variable (Set Global Variable).

Validate Get Request For Books Details From the Data Base
    [Tags]    API
    ${get_response}=     GET    ${base_url}/Library/GetBook.php    paramsID=${book_id}    expected_status=200
    Log    ${get_response.json()}
    Should Be Equal As Strings    ${book_name}     ${get_response.json()}[0][book_name]

# Response: [{'book_name': 'Na Istam', 'isbn': 'HR0102', 'aisle': '113', 'author': 'Neekendhuku'}]
# Here when we retrieve the response it was not just a json/dictionary it is a list of dictionary.
# That's why I have given 0th index to point to the dictionary and then extracted the name.
# Here I have put a validation on the book name to verify it.

Delete The Book From the Data Base
    [Tags]    API
    &{delete_req_body}=     Create Dictionary    ID=${book_id}
    ${delete_response}=     POST    ${base_url}/Library/DeleteBook.php    json=${delete_req_body}    expected_status=200
    Log    ${delete_response.json()}
    Should Be Equal As Strings    book is successfully deleted    ${delete_response.json()}[msg]
