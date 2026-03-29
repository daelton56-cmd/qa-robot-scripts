*** Settings ***
Library         SeleniumLibrary
Resource        ../../resources/keywords/common_keywords.robot
Resource        ../../resources/variables/variables.robot
Suite Setup     Abrir Navegador
Suite Teardown  Fechar Navegador

*** Test Cases ***
Login Com Credenciais Validas
    [Documentation]    Verifica que o login funciona com email e senha corretos
    [Tags]    login    smoke    regressao
    Go To               ${BASE_URL}/login
    Fazer Login         ${VALID_USER}    ${VALID_PASS}
    Location Should Contain    /dashboard
    Element Should Be Visible  id=welcome-message

Login Com Credenciais Invalidas
    [Documentation]    Verifica que o sistema exibe erro com credenciais incorretas
    [Tags]    login    negativo
    Go To               ${BASE_URL}/login
    Fazer Login         ${INVALID_USER}    ${INVALID_PASS}
    Verificar Mensagem de Erro    Credenciais inválidas

Login Com Campos Vazios
    [Documentation]    Verifica que o sistema exibe erro ao submeter formulário vazio
    [Tags]    login    negativo    validacao
    Go To               ${BASE_URL}/login
    Click Button        id=btn-login
    Element Should Be Visible    css=.error-message

Login E Logout
    [Documentation]    Verifica fluxo completo de login e logout
    [Tags]    login    smoke
    Go To               ${BASE_URL}/login
    Fazer Login         ${VALID_USER}    ${VALID_PASS}
    Location Should Contain    /dashboard
    Click Element       id=btn-logout
    Location Should Contain    /login
