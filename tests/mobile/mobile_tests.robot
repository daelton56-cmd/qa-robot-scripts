*** Settings ***
Library     AppiumLibrary
Resource    ../../resources/variables/variables.robot

*** Variables ***
${PLATFORM}         Android
${DEVICE_NAME}      emulator-5554
${APP_PACKAGE}      com.exemplo.app
${APP_ACTIVITY}     .MainActivity

*** Keywords ***
Abrir App
    Open Application    http://localhost:4723/wd/hub
    ...    platformName=${PLATFORM}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    automationName=UiAutomator2

Fechar App
    Close Application

*** Test Cases ***
Login Mobile Com Credenciais Validas
    [Documentation]    Verifica login no app mobile com credenciais válidas
    [Tags]    mobile    login    smoke
    Abrir App
    Wait Until Element Is Visible    id=email    timeout=10s
    Input Text    id=email       ${VALID_USER}
    Input Text    id=password    ${VALID_PASS}
    Click Element    id=btn-login
    Wait Until Element Is Visible    id=home-screen    timeout=15s
    Element Should Be Visible    id=home-screen
    [Teardown]    Fechar App

Login Mobile Com Credenciais Invalidas
    [Documentation]    Verifica mensagem de erro no app mobile com credenciais inválidas
    [Tags]    mobile    login    negativo
    Abrir App
    Wait Until Element Is Visible    id=email    timeout=10s
    Input Text    id=email       ${INVALID_USER}
    Input Text    id=password    ${INVALID_PASS}
    Click Element    id=btn-login
    Wait Until Element Is Visible    id=error-message    timeout=10s
    Element Should Be Visible    id=error-message
    [Teardown]    Fechar App
