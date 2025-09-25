*** Settings ***
Library        RequestsLibrary
Library        JSONLibrary
Library        Collections
Resource       resources/resource.robot

*** Variables ***
${base_url}        https://thetestingworldapi.com/
${relative_url}    api/studentsDetails/
${student_ID}      10510451
${expected_status_code}    200
@{students_ids}        10510451    10510452    10510455
${required_value_from_response}    first_name
@{required_values}    first_name    middle_name    last_name    id
*** Test Cases ***
Fetch Students Details by ID
    ${response}=    Fetch and Validate Status Code   ${base_url}    ${relative_url}     ${student_ID}      ${expected_status_code}
    Log    Response is: ${response.content}
# This is how we can extract the user details from the response.
# Return a Value From the Response

Fetch Values From the Response
    Fetch A Value From The Response    ${required_value_from_response}


Fetch Multiple Students Details
    Fetch Same Value For Multiple Users    ${base_url}    ${relative_url}    ${students_ids}    ${required_value_from_response}    ${expected_status_code}


# What If we want fetch Multiple Values For A Single User
Fetch Multiple Values From Response
    Fetch Multiple Values For A User    ${base_url}    ${relative_url}     ${student_ID}      ${expected_status_code}    ${required_values}

# If we want Multiple Details of Multiple Users.
Fetch Multiple Values For Multiple Users
    Fetch Different For Different Users    ${base_url}    ${relative_url}     ${students_ids}      ${expected_status_code}    ${required_values}


