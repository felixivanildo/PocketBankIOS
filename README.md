# 🐷 Pocket Bank Kids

![Swift](https://img.shields.io/badge/Swift-F05138?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-007AFF?logo=swift&logoColor=white)
![Platform](https://img.shields.io/badge/Plataforma-iOS-black?logo=apple)
![API](https://img.shields.io/badge/API-Frankfurter-green)

## 📖 Sobre o projeto

O **Pocket Bank Kids** é um aplicativo iOS nativo voltado à educação financeira infantil. Sua proposta é ensinar crianças a administrar recursos, estabelecer objetivos e compreender a importância de poupar por meio de experiências interativas, missões e recompensas, com a participação dos responsáveis.

O aplicativo simula um ambiente bancário educativo, sem realizar transações financeiras reais.

## 🎯 Objetivos

- Incentivar hábitos financeiros saudáveis desde a infância.
- Ensinar a relação entre esforço, responsabilidade e recompensa.
- Estimular o planejamento financeiro e a economia.
- Aproximar pais e filhos do processo de educação financeira.
- Apresentar conceitos de câmbio e variação de moedas.

## 👥 Perfis de utilização

| Funcionalidade | Responsável | Criança |
|---|---|---|
| Alternar perfil | Sim | Sim |
| Cadastrar missões | Sim | Não |
| Aprovar ou reprovar missões | Sim | Não |
| Realizar missões | — | Sim |
| Solicitar recompensas | — | Sim |
| Consultar saldo e informações financeiras | Sim | Sim |

A alternância de perfil representa diferentes experiências de utilização e não deve ser confundida com autenticação ou controle de acesso seguro.

## 📱 Funcionalidades

### Início

Painel com resumo financeiro, saldo, indicadores de missões e acesso às informações de câmbio.

### Missões

Os responsáveis podem cadastrar atividades educativas e acompanhar seu andamento. A criança realiza as atividades, que podem ser submetidas à avaliação do responsável.

### Prêmios e recompensas

A criança pode utilizar o saldo virtual para solicitar recompensas. O valor correspondente é descontado do saldo, e o prêmio solicitado deixa de estar disponível para uma nova solicitação.

### Cofrinho

Área destinada a incentivar a economia e o planejamento financeiro, apresentando à criança o conceito de guardar recursos para objetivos futuros.

### Conversor de moedas

Consulta de taxas de câmbio por meio da API Frankfurter, com seleção de moedas e apresentação dos valores convertidos em relação ao real.

### Evolução cambial

Visualização gráfica da evolução das taxas de câmbio, permitindo compreender como o valor de uma moeda varia ao longo do tempo. A granularidade depende dos dados disponibilizados pela API.

## 📋 Regras de negócio

As regras abaixo descrevem o comportamento funcional previsto para o aplicativo.

| ID | Regra |
|---|---|
| RN01 | O aplicativo deve disponibilizar experiências distintas para responsáveis e crianças. |
| RN02 | O cadastro e a avaliação de missões são atribuições do responsável. |
| RN03 | A conclusão de uma missão deve passar pela avaliação do responsável antes da concessão da recompensa correspondente. |
| RN04 | Uma missão reprovada não deve gerar crédito de recompensa. |
| RN05 | Os indicadores de missões devem refletir as alterações de status. |
| RN06 | A solicitação de um prêmio deve descontar seu valor do saldo virtual. |
| RN07 | Um prêmio já solicitado não deve permitir nova solicitação indevida. |
| RN08 | A solicitação de prêmio deve respeitar o saldo disponível. |
| RN09 | As informações de câmbio devem ser obtidas da API externa e apresentadas na moeda selecionada. |
| RN10 | Os recursos financeiros do aplicativo são exclusivamente simulados, sem movimentação de dinheiro real. |

## 🛠️ Tecnologias

| Tecnologia | Finalidade |
|---|---|
| Swift | Linguagem de programação nativa |
| SwiftUI | Construção declarativa das interfaces |
| Xcode | Desenvolvimento e execução do aplicativo |
| REST / JSON | Integração com serviços externos |
| Frankfurter API | Consulta de taxas de câmbio |
| Git e GitHub | Versionamento e colaboração |

## 🏗️ Organização da aplicação

A aplicação utiliza telas e componentes SwiftUI, com elementos reutilizáveis, como cabeçalho, navegação inferior e cartão de saldo. A separação conceitual de responsabilidades compreende apresentação, estado e regras de negócio, modelos de dados e integração externa.

Estrutura principal disponível no repositório:

```text
PocketBankIOS/
├── PocketBankIOS.xcodeproj/
├── PocketBankIOS/
├── Untitled-Project-Info.plist
└── README.md
```

## 🌐 Integração com API externa

O projeto utiliza a [Frankfurter API](https://frankfurter.dev/) para consultar taxas de câmbio de referência. A API é pública e não exige chave de autenticação para o uso público padrão.

As taxas de referência não representam necessariamente cotações de mercado em tempo real. A consulta depende da disponibilidade da internet e do serviço externo.

## 🚀 Como executar

### Pré-requisitos

- Computador com macOS.
- Xcode compatível com o projeto.
- Simulador iOS ou dispositivo físico configurado.
- Conexão com a internet para consultar as cotações.

### Instalação

```bash
git clone https://github.com/felixivanildo/PocketBankIOS.git
cd PocketBankIOS
open PocketBankIOS.xcodeproj
```

No Xcode, selecione o esquema do aplicativo e um simulador iOS. Pressione **Command + R** para compilar e executar. Para execução em dispositivo físico, configure a assinatura do projeto, se necessário.

## 🔮 Possíveis evoluções

- Autenticação individual para responsáveis e crianças.
- Sincronização de dados entre dispositivos.
- Metas de economia personalizadas.
- Histórico de movimentações virtuais.
- Notificações sobre missões e recompensas.
- Testes unitários e de interface.
- Relatórios de evolução financeira.
- Melhorias de acessibilidade.

## 🤝 Contribuições

- Eduardo Henrique Nicolete Augusto
- Ivanildo Felix da Silva Filho
- Thomas Pozzer Moraes
- Willians Eduardo da Silva

## 🎓 Contexto acadêmico

Projeto desenvolvido no contexto da formação em desenvolvimento iOS, com foco na aplicação prática de SwiftUI, construção de interfaces, integração com APIs REST e implementação de regras de negócio.

## 📄 Licença

Nenhuma licença específica foi identificada na raiz do repositório consultado. Consulte os responsáveis pelo projeto antes de redistribuir ou reutilizar seu código.

---

**Pocket Bank Kids — Pequenas missões, grandes aprendizados.**
