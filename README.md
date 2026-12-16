# 🐷 Pocket Bank Kids

<p align="center">
  <img src="PocketBankIOS/Assets.xcassets/AppIcon.appiconset/WhatsApp%20Image%202026-12-16%20at%2011.06.10.jpeg" alt="Logo do Pocket Bank Kids" width="180">
</p>

![Swift](https://img.shields.io/badge/Swift-F05138?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-007AFF?logo=swift&logoColor=white)
![Platform](https://img.shields.io/badge/Plataforma-iOS-black?logo=apple)
![APIs](https://img.shields.io/badge/APIs-Frankfurter%20%2B%20BCB-green)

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

### Investimentos simulados

O cofrinho também permite conhecer opções de renda fixa, como CDB e Tesouro Direto. As taxas CDI e Selic são consultadas no Banco Central quando disponíveis. As aplicações são educativas, retornam ao saldo no dia seguinte e alimentam uma previsão de rendimento baseada nos registros salvos. A previsão é uma simulação e não representa retorno garantido.

### Conversor de moedas

Consulta de taxas de câmbio por meio da API Frankfurter, com seleção de moedas e apresentação dos valores convertidos em relação ao real.

### Evolução cambial

Visualização gráfica da evolução das taxas de câmbio, permitindo compreender como o valor de uma moeda varia ao longo do tempo. A granularidade depende dos dados disponibilizados pela API.

## 🌐 APIs consultadas

As consultas são públicas e feitas pela internet, sem chave de API configurada no aplicativo.

| Serviço | Endpoint utilizado | Uso |
|---|---|---|
| Frankfurter | [`/v2/rates?base=BRL`](https://api.frankfurter.dev/v2/rates?base=BRL) | Consulta taxas de câmbio com base no real. |
| Banco Central — CDI | [`SGS série 12`](https://api.bcb.gov.br/dados/serie/bcdata.sgs.12/dados/ultimos/1?formato=json) | Obtém o último valor diário do CDI; o app calcula uma estimativa anual usando 252 dias úteis. |
| Banco Central — Selic | [`Taxa Selic mais recente`](https://bcb.gov.br/api/servico/sitebcb/taxaselic/ultima?withCredentialss=false) | Obtém a meta Selic e a data de referência para exibição e simulações. |

O Banco Central pode atualizar os dados em frequências diferentes; as taxas apresentadas são referências e não cotações garantidas. Embora existam códigos SGS para IPCA (443) e Selic (11) nas constantes do projeto, essas séries não são consultadas pelos serviços ativos atualmente.

## 💾 Armazenamento local

O estado da aplicação é codificado em JSON e salvo localmente em `UserDefaults`, pela implementação `UserDefaultsPocketBankStorage`. O registro `pocketbank.appState` inclui saldo, missões, recompensas, desafios do bingo, movimentações e investimentos. O armazenamento também reconhece a chave legada `pocketbank.balanceStorage` para recuperar saldos e movimentações de versões anteriores.

Os nomes personalizados dos perfis do responsável e da criança são salvos separadamente com `@AppStorage`. Os dados permanecem neste dispositivo; não há sincronização com nuvem nem transações financeiras reais.

## ✨ Animações e áudio

- Os desafios do bingo viram com animação de mola; concluir e desvirar um desafio atualiza o saldo e o extrato.
- Ao fechar o sheet de investimentos ou tocar no ícone de cifrões, símbolos de dinheiro voam ao redor do card.
- Ao solicitar um prêmio, cópias animadas do símbolo específico daquele prêmio saem do card.
- Os efeitos dos cifrões e dos prêmios incluem um breve som de moeda sintetizado em memória.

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
| API do Banco Central (SGS e taxa Selic) | Consulta de referências de CDI e Selic |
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

## 🎨 Constantes e conversão de cores

As definições compartilhadas ficam em [`PocketBankConstants.swift`](PocketBankIOS/Constants/PocketBankConstants.swift), agrupadas por finalidade:

- `Constants.Colors`: paleta de cores da interface.
- `Constants.Layout`: medidas e dimensões reutilizadas pelos componentes.
- `Constants.Strings`: textos exibidos nas telas.
- `Constants.API`: URLs e códigos de séries usados nas integrações.

As cores da paleta são escritas como valores hexadecimais e convertidas para `SwiftUI.Color` pela extensão [`ToHexColor.swift`](PocketBankIOS/Utils/ToHexColor.swift). Por exemplo, `Color("#078F98")` cria a cor verde-azulada. O inicializador aceita os formatos RGB de 3 dígitos, RGB de 6 dígitos e ARGB de 8 dígitos (alfa primeiro); quando o número de dígitos não corresponde a esses formatos, retorna preto opaco.

## 🌐 Integração com API externa

O projeto utiliza a [Frankfurter API](https://frankfurter.dev/) para consultar taxas de câmbio de referência. A API é pública e não exige chave de autenticação para o uso público padrão.

Também são utilizadas APIs públicas do Banco Central do Brasil (BCB), sem chave de autenticação. A série SGS 12 fornece o último valor diário do CDI, convertido pelo aplicativo em uma estimativa anual com base em 252 dias úteis. A API de taxa Selic fornece a meta Selic mais recente e sua data de referência. Esses dados são usados para exibir taxas e apoiar as simulações de investimentos; não realizam operações financeiras.

- [CDI — SGS série 12](https://api.bcb.gov.br/dados/serie/bcdata.sgs.12/dados/ultimos/1?formato=json)
- [Meta Selic mais recente](https://bcb.gov.br/api/servico/sitebcb/taxaselic/ultima?withCredentialss=false)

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
