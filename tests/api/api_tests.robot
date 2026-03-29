*** Settings ***
Library     RequestsLibrary
Library     Collections
Resource    ../../resources/variables/variables.robot
Suite Setup    Criar Sessao API

*** Keywords ***
Criar Sessao API
    Create Session    api    ${API_URL}    verify=True

*** Test Cases ***
GET Usuarios Retorna Status 200
    [Documentation]    Verifica que o endpoint de usuários retorna status 200
    [Tags]    api    get    smoke
    ${response}=    GET On Session    api    /users
    Should Be Equal As Numbers    ${response.status_code}    200

GET Usuario Por ID Retorna Dados Corretos
    [Documentation]    Verifica que os dados do usuário retornados estão corretos
    [Tags]    api    get    regressao
    ${response}=    GET On Session    api    /users/1
    Should Be Equal As Numbers    ${response.status_code}    200
    ${body}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${body}    id
    Dictionary Should Contain Key    ${body}    email

POST Criar Usuario Com Sucesso
    [Documentation]    Verifica que é possível criar um novo usuário
    [Tags]    api    post    smoke
    ${payload}=    Create Dictionary
    ...    name=Teste Usuario
    ...    email=teste@email.com
    ${response}=    POST On Session    api    /users    json=${payload}
    Should Be Equal As Numbers    ${response.status_code}    201

GET Endpoint Inexistente Retorna 404
    [Documentation]    Verifica que endpoint inválido retorna 404
    [Tags]    api    negativo
    ${response}=    GET On Session    api    /rota-inexistente
    ...    expected_status=404
    Should Be Equal As Numbers    ${response.status_code}    404
