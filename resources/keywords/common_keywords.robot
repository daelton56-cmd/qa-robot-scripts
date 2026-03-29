*** Settings ***
Library     SeleniumLibrary
Library     RequestsLibrary
Resource    ../variables/variables.robot

*** Keywords ***
Abrir Navegador
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    ${TIMEOUT}

Fechar Navegador
    Close Browser

Fazer Login
    [Arguments]    ${email}    ${senha}
    Input Text      id=email        ${email}
    Input Text      id=password     ${senha}
    Click Button    id=btn-login

Verificar Mensagem de Erro
    [Arguments]    ${mensagem}
    Element Should Be Visible    css=.error-message
    Element Should Contain       css=.error-message    ${mensagem}

Aguardar Elemento
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    timeout=${TIMEOUT}

Tirar Screenshot
    [Arguments]    ${nome}=screenshot
    Capture Page Screenshot    ${nome}.png
