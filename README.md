# qa-robot-scripts

Scripts de automação de testes com Robot Framework cobrindo testes web, API e mobile. Estrutura organizada com keywords reutilizáveis, variáveis centralizadas e casos de teste documentados.

## Tecnologias

- [Robot Framework](https://robotframework.org/) — automação de testes
- [SeleniumLibrary](https://robotframework.org/SeleniumLibrary/) — testes web
- [RequestsLibrary](https://github.com/MarketSquare/robotframework-requests) — testes de API
- [AppiumLibrary](https://github.com/serhatbolsu/robotframework-appiumlibrary) — testes mobile
- Python 3.10+

## Estrutura de pastas

```
qa-robot-scripts/
├── tests/
│   ├── web/
│   │   └── login_tests.robot
│   ├── api/
│   │   └── api_tests.robot
│   └── mobile/
│       └── mobile_tests.robot
├── resources/
│   ├── keywords/
│   │   └── common_keywords.robot
│   └── variables/
│       └── variables.robot
├── requirements.txt
└── README.md
```

## Como usar

### Pré-requisitos

- Python 3.10+
- pip

### Instalação

```bash
git clone https://github.com/daelton56-cmd/qa-robot-scripts.git
cd qa-robot-scripts
pip install -r requirements.txt
```

### Executar testes

```bash
# Todos os testes
robot tests/

# Apenas testes web
robot tests/web/

# Apenas testes de API
robot tests/api/

# Apenas testes mobile
robot tests/mobile/

# Com relatório em pasta específica
robot --outputdir results/ tests/
```

## Tipos de teste cobertos

- **Web:** login, navegação, formulários, regressão via SeleniumLibrary
- **API:** GET, POST, validação de status code e corpo da resposta via RequestsLibrary
- **Mobile:** fluxos de autenticação e navegação mobile via AppiumLibrary

## Relatórios

Após a execução o Robot Framework gera automaticamente:
- `output.xml` — dados brutos da execução
- `log.html` — log detalhado com screenshots
- `report.html` — relatório resumido

## Licença

MIT
