# HEXA+ Mobile UI Kit

**Documentação de Requisitos e Estrutura — v1.0**

**Projeto:** HEXA+ Mobile UI Kit  
**Tecnologia:** Flutter / Dart  
**Objetivo:** Criar uma biblioteca reutilizável de interfaces mobile para acelerar o desenvolvimento de novos aplicativos.

---

## 1. Visão geral

O HEXA+ Mobile UI Kit será uma biblioteca de telas e componentes visuais desenvolvidos em Flutter.

A proposta é construir uma coleção de interfaces padronizadas que possam ser reutilizadas e personalizadas em diferentes projetos.

A primeira versão será **exclusivamente visual (UI)**.

### Escopo inicial

- Desenvolver interfaces completas.
- Padronizar componentes visuais.
- Criar layouts responsivos.
- Permitir personalização de temas.
- Organizar telas por categorias.
- Criar uma galeria para visualização das telas.

### Fora do escopo inicial

- Integração com APIs.
- Banco de dados.
- Autenticação real.
- Regras de negócio.
- Processamento de pagamentos.
- Persistência de informações.
- Integrações externas.

Os dados apresentados nas interfaces deverão ser **fictícios e estáticos**.

---

## 2. Catálogo de telas

### 2.1. Autenticação

| ID    | Tela                  | Descrição                                           |
|-------|-----------------------|-----------------------------------------------------|
| MOB-001 | Splash Screen         | Tela inicial com logotipo e identidade visual.      |
| MOB-002 | Onboarding 1          | Primeira apresentação do aplicativo.                |
| MOB-003 | Onboarding 2          | Apresentação dos principais benefícios.             |
| MOB-004 | Onboarding 3          | Última etapa de introdução e chamada para ação.     |
| MOB-005 | Login                 | Interface de acesso com e-mail e senha.             |
| MOB-006 | Cadastro              | Formulário de criação de conta.                     |
| MOB-007 | Recuperar senha       | Solicitação de recuperação de senha.                |
| MOB-008 | Nova senha            | Formulário para definição de nova senha.            |
| MOB-009 | Verificação OTP       | Interface para inserção de código de confirmação.   |
| MOB-010 | Perfil                | Visualização das informações do usuário.            |
| MOB-011 | Editar perfil         | Formulário de edição dos dados pessoais.            |
| MOB-012 | Configurações         | Preferências e opções do aplicativo.                |
| MOB-013 | Notificações          | Central de notificações.                            |
| MOB-014 | Ajuda e suporte       | Interface de atendimento e dúvidas.                 |
| MOB-015 | Sobre                 | Informações institucionais do aplicativo.           |

### 2.2. Navegação e estrutura

| ID    | Tela                | Descrição                                             |
|-------|---------------------|-------------------------------------------------------|
| MOB-016 | Home                | Página inicial do aplicativo.                         |
| MOB-017 | Dashboard           | Resumo de indicadores e informações relevantes.       |
| MOB-018 | Menu lateral        | Navegação por categorias em painel lateral.           |
| MOB-019 | Bottom Navigation   | Navegação inferior entre seções.                      |
| MOB-020 | Menu de opções      | Menu contextual de ações.                             |
| MOB-021 | Busca               | Campo de pesquisa e interface de busca.               |
| MOB-022 | Resultados de busca | Exibição dos resultados encontrados.                  |
| MOB-023 | Favoritos           | Lista de itens salvos.                                |
| MOB-024 | Histórico           | Registro visual de atividades anteriores.             |

### 2.3. Cadastros e gerenciamento

| ID    | Tela              | Descrição                                           |
|-------|-------------------|-----------------------------------------------------|
| MOB-025 | Listagem          | Exibição de registros em lista ou cards.            |
| MOB-026 | Detalhes          | Visualização completa de um registro.               |
| MOB-027 | Novo registro     | Formulário de criação.                              |
| MOB-028 | Editar registro   | Formulário de alteração.                            |
| MOB-029 | Filtros           | Interface de seleção de filtros.                    |
| MOB-030 | Categorias        | Seleção de classificações.                          |
| MOB-031 | Seleção de data   | Calendário para escolha de datas.                   |
| MOB-032 | Seleção de horário| Interface de seleção de horários.                   |
| MOB-033 | Anexos            | Visualização de arquivos anexados.                  |
| MOB-034 | Confirmação       | Interface de confirmação de ações.                  |

### 2.4. Financeiro

| ID    | Tela                  | Descrição                                               |
|-------|-----------------------|---------------------------------------------------------|
| MOB-035 | Resumo financeiro     | Indicadores de saldo, receitas e despesas.              |
| MOB-036 | Receitas              | Listagem de entradas financeiras.                       |
| MOB-037 | Despesas              | Listagem de saídas financeiras.                         |
| MOB-038 | Nova movimentação     | Formulário de movimentação financeira.                  |
| MOB-039 | Detalhes da movimentação | Informações completas de uma transação.              |
| MOB-040 | Contas a pagar        | Listagem de obrigações financeiras.                     |
| MOB-041 | Contas a receber      | Listagem de valores a receber.                          |
| MOB-042 | Fluxo de caixa        | Visualização de entradas e saídas por período.          |
| MOB-043 | Gráficos financeiros  | Indicadores apresentados em gráficos.                   |
| MOB-044 | Relatórios            | Resumos e demonstrativos financeiros.                   |

### 2.5. Comercial e vendas

| ID    | Tela                  | Descrição                                           |
|-------|-----------------------|-----------------------------------------------------|
| MOB-045 | Catálogo de produtos  | Grade de produtos disponíveis.                      |
| MOB-046 | Detalhes do produto   | Informações, imagens e características.             |
| MOB-047 | Carrinho              | Resumo dos itens selecionados.                      |
| MOB-048 | Checkout              | Interface de finalização de pedido.                 |
| MOB-049 | Pagamento             | Apresentação de métodos de pagamento.               |
| MOB-050 | Confirmação do pedido | Resumo e confirmação visual da compra.              |
| MOB-051 | Pedidos               | Histórico de pedidos.                               |
| MOB-052 | Detalhes do pedido    | Informações e status do pedido.                     |
| MOB-053 | Clientes              | Listagem de clientes.                               |
| MOB-054 | Detalhes do cliente   | Perfil e informações comerciais.                    |

### 2.6. Comunicação

| ID    | Tela               | Descrição                                             |
|-------|--------------------|-------------------------------------------------------|
| MOB-055 | Conversas          | Lista de conversas disponíveis.                       |
| MOB-056 | Chat               | Interface de mensagens.                               |
| MOB-057 | Nova conversa      | Seleção de contato para iniciar conversa.             |
| MOB-058 | Contatos           | Listagem de contatos.                                 |
| MOB-059 | Detalhes do contato| Informações de um contato.                            |
| MOB-060 | Central de avisos  | Comunicados, alertas e avisos.                        |

### 2.7. Estados e feedback

| ID    | Tela              | Descrição                                           |
|-------|-------------------|-----------------------------------------------------|
| MOB-061 | Carregamento      | Indicadores visuais de carregamento.                |
| MOB-062 | Lista vazia       | Estado sem registros cadastrados.                   |
| MOB-063 | Erro de conexão   | Interface para falha de conexão.                    |
| MOB-064 | Erro genérico     | Apresentação de erros inesperados.                  |
| MOB-065 | Acesso negado     | Interface de permissão insuficiente.                |
| MOB-066 | Sucesso           | Confirmação visual de operação concluída.           |
| MOB-067 | Página não encontrada | Estado de conteúdo indisponível.                |
| MOB-068 | Sem resultados    | Pesquisa sem correspondências.                      |

### 2.8. Recursos do dispositivo

| ID    | Tela                  | Descrição                                               |
|-------|-----------------------|---------------------------------------------------------|
| MOB-069 | Permissão de câmera   | Apresentação da solicitação de acesso à câmera.         |
| MOB-070 | Captura de foto       | Interface visual de câmera.                             |
| MOB-071 | Seleção de imagem     | Interface de galeria e seleção de imagens.              |
| MOB-072 | Leitor QR Code        | Interface visual de leitura de códigos QR.              |
| MOB-073 | Localização           | Interface de mapa e localização.                        |
| MOB-074 | Upload de arquivo     | Seleção e apresentação de documentos.                   |

---

## 3. MVP — Primeiras 20 telas

A primeira entrega deverá contemplar as seguintes telas:

| Ordem | ID    | Tela                  |
|-------|-------|-----------------------|
| 01    | MOB-001 | Splash Screen         |
| 02    | MOB-002 | Onboarding            |
| 03    | MOB-005 | Login                 |
| 04    | MOB-006 | Cadastro              |
| 05    | MOB-007 | Recuperar senha       |
| 06    | MOB-016 | Home                  |
| 07    | MOB-017 | Dashboard             |
| 08    | MOB-019 | Bottom Navigation     |
| 09    | MOB-010 | Perfil                |
| 10    | MOB-012 | Configurações         |
| 11    | MOB-025 | Listagem              |
| 12    | MOB-026 | Detalhes              |
| 13    | MOB-027 | Novo registro         |
| 14    | MOB-028 | Editar registro       |
| 15    | MOB-029 | Filtros               |
| 16    | MOB-013 | Notificações          |
| 17    | MOB-035 | Resumo financeiro     |
| 18    | MOB-044 | Relatórios            |
| 19    | MOB-062 | Lista vazia           |
| 20    | MOB-064 | Erro genérico         |

---

## 4. Design System

Todas as telas deverão utilizar um sistema visual compartilhado.

### 4.1. Cores

Criar tokens de cores configuráveis:

- Primary
- Secondary
- Background
- Surface
- Surface Secondary
- Text Primary
- Text Secondary
- Border
- Success
- Warning
- Error
- Info

**Não utilizar cores diretamente espalhadas pelos arquivos das telas.**

### 4.2. Tipografia

Definir estilos padronizados:

- Display
- Heading 1
- Heading 2
- Heading 3
- Body Large
- Body Medium
- Body Small
- Label
- Caption

### 4.3. Espaçamentos

Utilizar uma escala consistente de espaçamento:

- 4 px
- 8 px
- 12 px
- 16 px
- 20 px
- 24 px
- 32 px
- 40 px
- 48 px

### 4.4. Componentes compartilhados

Criar componentes reutilizáveis:

- Primary Button
- Secondary Button
- Text Button
- Input Field
- Password Field
- Search Field
- Dropdown
- Checkbox
- Radio Button
- Switch
- Cards
- Badges
- Avatars
- Bottom Navigation
- App Bar
- Modal
- Bottom Sheet
- Dialog
- Snackbar
- Loading Indicator
- Empty State
- Error State

### 4.5. Temas

A biblioteca deverá permitir:

- Tema claro.
- Tema escuro.
- Personalização das cores principais.
- Personalização da tipografia.
- Personalização de bordas e arredondamentos.
- Personalização de ícones.

---

## 5. Estrutura do projeto Flutter

Estrutura inicial sugerida:

```text
hexa_mobile_kit/
│
├── lib/
│   ├── main.dart
│   │
│   ├── core/
│   │   ├── theme/
│   │   │   ├── app_theme.dart
│   │   │   ├── app_colors.dart
│   │   │   ├── app_typography.dart
│   │   │   └── app_spacing.dart
│   │   │
│   │   ├── widgets/
│   │   └── constants/
│   │
│   ├── screens/
│   │   ├── authentication/
│   │   ├── navigation/
│   │   ├── dashboard/
│   │   ├── profile/
│   │   ├── management/
│   │   ├── financial/
│   │   ├── commerce/
│   │   ├── communication/
│   │   ├── states/
│   │   └── device/
│   │
│   └── showcase/
│       ├── screen_gallery.dart
│       ├── category_gallery.dart
│       └── screen_preview.dart
│
├── assets/
│   ├── images/
│   ├── icons/
│   └── illustrations/
│
├── docs/
│   ├── REQUIREMENTS.md
│   ├── DESIGN_SYSTEM.md
│   ├── SCREEN_CATALOG.md
│   └── DEVELOPMENT_STANDARDS.md
│
└── pubspec.yaml
```

---

## 6. Galeria visual

O aplicativo deverá possuir uma galeria interna para visualizar as telas desenvolvidas.

### Tela inicial da galeria

Deverá apresentar:

- Nome **HEXA+ Mobile UI Kit**.
- Campo de pesquisa.
- Categorias de telas.
- Quantidade de telas por categoria.
- Cards com prévias das interfaces.

### Navegação da galeria

Ao selecionar uma categoria, apresentar todas as telas disponíveis.

Ao selecionar uma tela, abrir sua visualização individual.

### Identificação

Cada tela deverá apresentar:

- ID.
- Nome.
- Categoria.
- Versão.
- Status de desenvolvimento.

**Status possíveis:**

- Pendente.
- Em desenvolvimento.
- Concluída.
- Revisão necessária.

---

## 7. Padrões de desenvolvimento

### 7.1. Independência das telas

Cada tela deverá ser desenvolvida como uma unidade visual independente.

### 7.2. Responsividade

As interfaces deverão considerar diferentes dimensões de dispositivos Android e iOS.

### 7.3. Componentização

Elementos visuais repetidos deverão ser extraídos para componentes compartilhados.

### 7.4. Dados demonstrativos

Utilizar dados fictícios para demonstrar o comportamento visual das interfaces.

### 7.5. Interações permitidas

Embora não existam funcionalidades reais nesta fase, poderão existir interações exclusivamente demonstrativas:

- Navegação entre telas.
- Abertura de modais.
- Expansão de menus.
- Seleção visual de opções.
- Alternância de abas.
- Pré-visualização de estados.

Essas interações não deverão depender de backend ou persistência.

### 7.6. Qualidade visual

Cada tela deverá possuir:

- Hierarquia visual clara.
- Boa legibilidade.
- Espaçamento consistente.
- Alinhamento adequado.
- Estados visuais coerentes.
- Compatibilidade com diferentes tamanhos de tela.

---

## 8. Regras para utilização de IA no desenvolvimento

Toda implementação assistida por IA deverá respeitar os seguintes princípios:

- Consultar a documentação antes de criar novos componentes.
- Reutilizar componentes existentes sempre que possível.
- Não duplicar estilos já definidos no Design System.
- Não adicionar funcionalidades de backend.
- Não criar dependências desnecessárias.
- Manter a estrutura de diretórios organizada.
- Identificar cada tela pelo seu ID.
- Atualizar a documentação quando houver mudanças nos padrões.
- Não modificar telas já aprovadas sem necessidade.
- Garantir que o projeto continue compilando após cada implementação.

---

## 9. Etapas de implementação

| Etapa | Entrega                                    |
|-------|--------------------------------------------|
| 01    | Configuração inicial do Flutter            |
| 02    | Design System                              |
| 03    | Componentes compartilhados                 |
| 04    | Galeria de telas                           |
| 05    | Implementação das 20 telas do MVP          |
| 06    | Revisão visual e responsividade            |
| 07    | Implementação das demais categorias        |
| 08    | Documentação e versionamento               |

---

## 10. Resultado esperado

Ao final da primeira versão, teremos um projeto Flutter independente contendo uma biblioteca visual de interfaces mobile.

Essa biblioteca deverá permitir:

- Consultar todas as telas disponíveis.
- Visualizar cada tela individualmente.
- Reutilizar componentes.
- Personalizar temas.
- Combinar diferentes telas para novos aplicativos.
- Utilizar a documentação como referência para agentes de IA.

**Objetivo final:** Transformar o desenvolvimento de interfaces mobile da HEXA+ em um processo padronizado, modular e reutilizável, reduzindo o tempo necessário para iniciar novos projetos sem comprometer a qualidade visual.

---

> **HEXA+ — Mobile UI Kit**  
> Uma base visual reutilizável para acelerar o desenvolvimento de aplicativos.

**Recomendação:** mantenha esse documento como `REQUIREMENTS.md`. Depois, crie separadamente o `DESIGN_SYSTEM.md` e o `DEVELOPMENT_STANDARDS.md`, para que a documentação não fique concentrada em um único arquivo gigante.