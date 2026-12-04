# Plano de Produção — Telas Mobile HEXA+

**Versão:** 1.0  
**Tecnologia:** Flutter / Dart  
**Escopo:** Interface (UI) apenas, sem backend, banco de dados ou regras funcionais.

---

## Resumo de prioridades

- **Prioridade Alta:** Autenticação, Navegação/Estrutura, Cadastros/Gerenciamento, Estados e Feedback.
- **Prioridade Média:** Financeiro, Comercial/Vendas, Comunicação, Recursos do Dispositivo.
- **MVP:** As 20 telas fundamentais devem ser entregues primeiro.

Total de telas catalogadas: **74**  
Telas do MVP: **20**  
Demais telas prioridade alta: **34**  
Telas prioridade média: **20**

---

## Fase 1 — MVP (Primeiras 20 telas)

| Ordem | ID    | Tela                  | Categoria           | Prioridade |
|-------|-------|-----------------------|---------------------|------------|
| 01    | MOB-001 | Splash Screen         | Autenticação        | Alta       |
| 02    | MOB-002 | Onboarding            | Autenticação        | Alta       |
| 03    | MOB-005 | Login                 | Autenticação        | Alta       |
| 04    | MOB-006 | Cadastro              | Autenticação        | Alta       |
| 05    | MOB-007 | Recuperar senha       | Autenticação        | Alta       |
| 06    | MOB-016 | Home                  | Navegação           | Alta       |
| 07    | MOB-017 | Dashboard             | Navegação           | Alta       |
| 08    | MOB-019 | Bottom Navigation     | Navegação           | Alta       |
| 09    | MOB-010 | Perfil                | Autenticação        | Alta       |
| 10    | MOB-012 | Configurações         | Autenticação        | Alta       |
| 11    | MOB-025 | Listagem              | Cadastros           | Alta       |
| 12    | MOB-026 | Detalhes              | Cadastros           | Alta       |
| 13    | MOB-027 | Novo registro         | Cadastros           | Alta       |
| 14    | MOB-028 | Editar registro       | Cadastros           | Alta       |
| 15    | MOB-029 | Filtros               | Cadastros           | Alta       |
| 16    | MOB-013 | Notificações          | Autenticação        | Alta       |
| 17    | MOB-035 | Resumo financeiro     | Financeiro          | Média      |
| 18    | MOB-044 | Relatórios            | Financeiro          | Média      |
| 19    | MOB-062 | Lista vazia           | Estados             | Alta       |
| 20    | MOB-064 | Erro genérico         | Estados             | Alta       |

**Critério de entrega da Fase 1:**  
- Todas as 20 telas implementadas com Design System aplicado.  
- Galeria visual funcional para navegação entre as telas.  
- Projeto compilando sem erros em Android e iOS.

---

## Fase 2 — Demais telas Prioridade Alta (34 telas)

### 2.1. Autenticação (restantes)

| ID    | Tela                  |
|-------|-----------------------|
| MOB-003 | Onboarding 2          |
| MOB-004 | Onboarding 3          |
| MOB-008 | Nova senha            |
| MOB-009 | Verificação OTP       |
| MOB-011 | Editar perfil         |
| MOB-014 | Ajuda e suporte       |
| MOB-015 | Sobre                 |

### 2.2. Navegação e estrutura (restantes)

| ID    | Tela                |
|-------|---------------------|
| MOB-018 | Menu lateral        |
| MOB-020 | Menu de opções      |
| MOB-021 | Busca               |
| MOB-022 | Resultados de busca |
| MOB-023 | Favoritos           |
| MOB-024 | Histórico           |

### 2.3. Cadastros e gerenciamento (restantes)

| ID    | Tela              |
|-------|-------------------|
| MOB-030 | Categorias        |
| MOB-031 | Seleção de data   |
| MOB-032 | Seleção de horário|
| MOB-033 | Anexos            |
| MOB-034 | Confirmação       |

### 2.4. Estados e feedback (restantes)

| ID    | Tela              |
|-------|-------------------|
| MOB-061 | Carregamento      |
| MOB-063 | Erro de conexão   |
| MOB-065 | Acesso negado     |
| MOB-066 | Sucesso           |
| MOB-067 | Página não encontrada |
| MOB-068 | Sem resultados    |

**Critério de entrega da Fase 2:**  
- Todas as telas de alta prioridade implementadas.  
- Componentes compartilhados consolidados (botões, inputs, cards, modais, etc.).  
- Suporte a tema claro e escuro.

---

## Fase 3 — Telas Prioridade Média (20 telas)

### 3.1. Financeiro (10 telas)

| ID    | Tela                  |
|-------|-----------------------|
| MOB-036 | Receitas              |
| MOB-037 | Despesas              |
| MOB-038 | Nova movimentação     |
| MOB-039 | Detalhes da movimentação |
| MOB-040 | Contas a pagar        |
| MOB-041 | Contas a receber      |
| MOB-042 | Fluxo de caixa        |
| MOB-043 | Gráficos financeiros  |
| MOB-044 | Relatórios            |

### 3.2. Comercial e vendas (10 telas)

| ID    | Tela                  |
|-------|-----------------------|
| MOB-045 | Catálogo de produtos  |
| MOB-046 | Detalhes do produto   |
| MOB-047 | Carrinho              |
| MOB-048 | Checkout              |
| MOB-049 | Pagamento             |
| MOB-050 | Confirmação do pedido |
| MOB-051 | Pedidos               |
| MOB-052 | Detalhes do pedido    |
| MOB-053 | Clientes              |
| MOB-054 | Detalhes do cliente   |

### 3.3. Comunicação (6 telas)

| ID    | Tela               |
|-------|--------------------|
| MOB-055 | Conversas          |
| MOB-056 | Chat               |
| MOB-057 | Nova conversa      |
| MOB-058 | Contatos           |
| MOB-059 | Detalhes do contato|
| MOB-060 | Central de avisos  |

### 3.4. Recursos do dispositivo (6 telas)

| ID    | Tela                  |
|-------|-----------------------|
| MOB-069 | Permissão de câmera   |
| MOB-070 | Captura de foto       |
| MOB-071 | Seleção de imagem     |
| MOB-072 | Leitor QR Code        |
| MOB-073 | Localização           |
| MOB-074 | Upload de arquivo     |

**Critério de entrega da Fase 3:**  
- Todas as 74 telas catalogadas implementadas.  
- Documentação atualizada com status de cada tela.  
- Revisão visual e responsividade final.

---

## Cronograma sugerido de produção

| Semana | Foco | Entrega |
|--------|------|---------|
| 1      | Configuração Flutter + Design System | Projeto base, tema, cores, tipografia, componentes |
| 2      | MVP — Autenticação e Navegação | Telas MOB-001, MOB-002, MOB-005, MOB-006, MOB-007, MOB-016, MOB-017, MOB-019 |
| 3      | MVP — Perfil, Listagem, Estados | Telas MOB-010, MOB-012, MOB-025, MOB-026, MOB-027, MOB-028, MOB-029, MOB-013, MOB-035, MOB-044, MOB-062, MOB-064 |
| 4      | Revisão MVP + Galeria visual | Galeria funcional, ajuste de responsividade |
| 5      | Alta prioridade — Autenticação e Navegação restantes | Telas MOB-003, MOB-004, MOB-008, MOB-009, MOB-011, MOB-014, MOB-015, MOB-018, MOB-020, MOB-021, MOB-022, MOB-023, MOB-024 |
| 6      | Alta prioridade — Cadastros e Estados restantes | Telas MOB-030, MOB-031, MOB-032, MOB-033, MOB-034, MOB-061, MOB-063, MOB-065, MOB-066, MOB-067, MOB-068 |
| 7      | Média prioridade — Financeiro e Comercial | Telas MOB-036 a MOB-054 |
| 8      | Média prioridade — Comunicação e Dispositivo + Revisão final | Telas MOB-055 a MOB-074, documentação, versionamento |

---

## Regras de produção

1. Cada tela deve ter seu **ID identificado** no código e na documentação.
2. Nenhuma tela deve conter regras de backend, persistência ou integração com API.
3. Reutilizar componentes do `core/widgets/` sempre que possível.
4. Manter dados **fictícios e estáticos** em todas as telas.
5. Atualizar o status da tela na galeria (Pendente → Em desenvolvimento → Concluída → Revisão necessária).
6. O projeto deve compilar após cada tela entregue.

---

## Status de desenvolvimento por tela

| ID    | Tela                  | Status | Responsável | Data prevista | Data concluída |
|-------|-----------------------|--------|-------------|---------------|----------------|
| MOB-001 | Splash Screen         | Pendente |             |               |                |
| MOB-002 | Onboarding 1          | Pendente |             |               |                |
| MOB-003 | Onboarding 2          | Pendente |             |               |                |
| MOB-004 | Onboarding 3          | Pendente |             |               |                |
| MOB-005 | Login                 | Pendente |             |               |                |
| MOB-006 | Cadastro              | Pendente |             |               |                |
| MOB-007 | Recuperar senha       | Pendente |             |               |                |
| MOB-008 | Nova senha            | Pendente |             |               |                |
| MOB-009 | Verificação OTP       | Pendente |             |               |                |
| MOB-010 | Perfil                | Pendente |             |               |                |
| MOB-011 | Editar perfil         | Pendente |             |               |                |
| MOB-012 | Configurações         | Pendente |             |               |                |
| MOB-013 | Notificações          | Pendente |             |               |                |
| MOB-014 | Ajuda e suporte       | Pendente |             |               |                |
| MOB-015 | Sobre                 | Pendente |             |               |                |
| MOB-016 | Home                  | Pendente |             |               |                |
| MOB-017 | Dashboard             | Pendente |             |               |                |
| MOB-018 | Menu lateral          | Pendente |             |               |                |
| MOB-019 | Bottom Navigation     | Pendente |             |               |                |
| MOB-020 | Menu de opções        | Pendente |             |               |                |
| MOB-021 | Busca                 | Pendente |             |               |                |
| MOB-022 | Resultados de busca   | Pendente |             |               |                |
| MOB-023 | Favoritos             | Pendente |             |               |                |
| MOB-024 | Histórico             | Pendente |             |               |                |
| MOB-025 | Listagem              | Pendente |             |               |                |
| MOB-026 | Detalhes              | Pendente |             |               |                |
| MOB-027 | Novo registro         | Pendente |             |               |                |
| MOB-028 | Editar registro       | Pendente |             |               |                |
| MOB-029 | Filtros               | Pendente |             |               |                |
| MOB-030 | Categorias            | Pendente |             |               |                |
| MOB-031 | Seleção de data       | Pendente |             |               |                |
| MOB-032 | Seleção de horário    | Pendente |             |               |                |
| MOB-033 | Anexos                | Pendente |             |               |                |
| MOB-034 | Confirmação           | Pendente |             |               |                |
| MOB-035 | Resumo financeiro     | Pendente |             |               |                |
| MOB-036 | Receitas              | Pendente |             |               |                |
| MOB-037 | Despesas              | Pendente |             |               |                |
| MOB-038 | Nova movimentação     | Pendente |             |               |                |
| MOB-039 | Detalhes da movimentação | Pendente |         |               |                |
| MOB-040 | Contas a pagar        | Pendente |             |               |                |
| MOB-041 | Contas a receber      | Pendente |             |               |                |
| MOB-042 | Fluxo de caixa        | Pendente |             |               |                |
| MOB-043 | Gráficos financeiros  | Pendente |             |               |                |
| MOB-044 | Relatórios            | Pendente |             |               |                |
| MOB-045 | Catálogo de produtos  | Pendente |             |               |                |
| MOB-046 | Detalhes do produto   | Pendente |             |               |                |
| MOB-047 | Carrinho              | Pendente |             |               |                |
| MOB-048 | Checkout              | Pendente |             |               |                |
| MOB-049 | Pagamento             | Pendente |             |               |                |
| MOB-050 | Confirmação do pedido | Pendente |             |               |                |
| MOB-051 | Pedidos               | Pendente |             |               |                |
| MOB-052 | Detalhes do pedido    | Pendente |             |               |                |
| MOB-053 | Clientes              | Pendente |             |               |                |
| MOB-054 | Detalhes do cliente   | Pendente |             |               |                |
| MOB-055 | Conversas             | Pendente |             |               |                |
| MOB-056 | Chat                  | Pendente |             |               |                |
| MOB-057 | Nova conversa         | Pendente |             |               |                |
| MOB-058 | Contatos              | Pendente |             |               |                |
| MOB-059 | Detalhes do contato   | Pendente |             |               |                |
| MOB-060 | Central de avisos     | Pendente |             |               |                |
| MOB-061 | Carregamento          | Pendente |             |               |                |
| MOB-062 | Lista vazia           | Pendente |             |               |                |
| MOB-063 | Erro de conexão       | Pendente |             |               |                |
| MOB-064 | Erro genérico         | Pendente |             |               |                |
| MOB-065 | Acesso negado         | Pendente |             |               |                |
| MOB-066 | Sucesso               | Pendente |             |               |                |
| MOB-067 | Página não encontrada | Pendente |             |               |                |
| MOB-068 | Sem resultados        | Pendente |             |               |                |
| MOB-069 | Permissão de câmera   | Pendente |             |               |                |
| MOB-070 | Captura de foto       | Pendente |             |               |                |
| MOB-071 | Seleção de imagem     | Pendente |             |               |                |
| MOB-072 | Leitor QR Code        | Pendente |             |               |                |
| MOB-073 | Localização           | Pendente |             |               |                |
| MOB-074 | Upload de arquivo     | Pendente |             |               |                |

*(Preencher à medida que o desenvolvimento avança.)*

---

> **HEXA+ — Mobile UI Kit**  
> Plano de produção de todas as telas por prioridade.