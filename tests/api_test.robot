*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://reqres.in/api

*** Test Cases ***
API Workflow - Create And Retrieve User
    Create Session    api    ${BASE_URL}

    # Step 1: Create a new user
    ${payload}=    Create Dictionary    name=John    job=QA Tester
    ${response}=    Post Request    api    /users    json=${payload}
    Status Should Be    201    ${response}

    # Extract user ID from response
    ${user_id}=    Set Variable    ${response.json()["id"]}
    Should Not Be Empty    ${user_id}

    # Step 2: Retrieve the user data
    ${get_resp}=    Get Request    api    /users/${user_id}
    Status Should Be    200    ${get_resp}

    # Step 3: Validate data
    ${fetched_name}=    Set Variable    ${get_resp.json()["data"]["first_name"]}
    Should Not Be Empty    ${fetched_name}
