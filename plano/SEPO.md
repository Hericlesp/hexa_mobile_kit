# SEPO — Status de Execução e Pontos de Aberto

**Projeto:** HEXA+ Mobile UI Kit  
**Versão:** 1.0  
**Objetivo:** Registrar o que foi concluído, o que está em andamento e o que resta para finalizar a biblioteca de telas mobile.

---

## 1. Arquivos criados

| Arquivo | Caminho | Status |
|---------|---------|--------|
| Requisitos e estrutura | `plano/REQUIREMENTS.md` | Concluído |
| Plano de produção das telas | `plano/PLANO_PRODUCAO_TELAS.md` | Concluído |
| Status de execução (este arquivo) | `plano/SEPO.md` | Em andamento |

---

## 2. Checklist de conclusão por fase

### Fase 1 — MVP (20 telas)

| ID | Tela | Status | Observações |
|----|------|--------|-------------|
| MOB-001 | Splash Screen | Concluída | Criada |
| MOB-002 | Onboarding | Concluída | Criada |
| MOB-005 | Login | Concluída | Criada |
| MOB-006 | Cadastro | Concluída | Criada |
| MOB-007 | Recuperar senha | Concluída | Criada |
| MOB-016 | Home | Concluída | Criada |
| MOB-017 | Dashboard | Concluída | Criada |
| MOB-019 | Bottom Navigation | Concluída | Criada |
| MOB-010 | Perfil | Concluída | Criada |
| MOB-012 | Configurações | Concluída | Criada |
| MOB-025 | Listagem | Concluída | Criada |
| MOB-026 | Detalhes | Concluída | Criada |
| MOB-027 | Novo registro | Concluída | Criada |
| MOB-028 | Editar registro | Concluída | Criada |
| MOB-029 | Filtros | Concluída | Criada |
| MOB-013 | Notificações | Concluída | Criada |
| MOB-035 | Resumo financeiro | Concluída | Criada |
| MOB-044 | Relatórios | Concluída | Criada |
| MOB-062 | Lista vazia | Concluída | Criada |
| MOB-064 | Erro genérico | Concluída | Criada |

### Fase 2 — Prioridade alta restante (34 telas)

| ID | Tela | Status |
|----|------|--------|
| MOB-003 | Onboarding 2 | Pendente |
| MOB-004 | Onboarding 3 | Pendente |
| MOB-008 | Nova senha | Pendente |
| MOB-009 | Verificação OTP | Pendente |
| MOB-011 | Editar perfil | Pendente |
| MOB-014 | Ajuda e suporte | Pendente |
| MOB-015 | Sobre | Pendente |
| MOB-018 | Menu lateral | Pendente |
| MOB-020 | Menu de opções | Pendente |
| MOB-021 | Busca | Pendente |
| MOB-022 | Resultados de busca | Pendente |
| MOB-023 | Favoritos | Pendente |
| MOB-024 | Histórico | Pendente |
| MOB-030 | Categorias | Pendente |
| MOB-031 | Seleção de data | Pendente |
| MOB-032 | Seleção de horário | Pendente |
| MOB-033 | Anexos | Pendente |
| MOB-034 | Confirmação | Pendente |
| MOB-061 | Carregamento | Pendente |
| MOB-063 | Erro de conexão | Pendente |
| MOB-065 | Acesso negado | Pendente |
| MOB-066 | Sucesso | Pendente |
| MOB-067 | Página não encontrada | Pendente |
| MOB-068 | Sem resultados | Pendente |

### Fase 3 — Prioridade média (20 telas)

| ID | Tela | Status |
|----|------|--------|
| MOB-036 | Receitas | Pendente |
| MOB-037 | Despesas | Pendente |
| MOB-038 | Nova movimentação | Pendente |
| MOB-039 | Detalhes da movimentação | Pendente |
| MOB-040 | Contas a pagar | Pendente |
| MOB-041 | Contas a receber | Pendente |
| MOB-042 | Fluxo de caixa | Pendente |
| MOB-043 | Gráficos financeiros | Pendente |
| MOB-045 | Catálogo de produtos | Pendente |
| MOB-046 | Detalhes do produto | Pendente |
| MOB-047 | Carrinho | Pendente |
| MOB-048 | Checkout | Pendente |
| MOB-049 | Pagamento | Pendente |
| MOB-050 | Confirmação do pedido | Pendente |
| MOB-051 | Pedidos | Pendente |
| MOB-052 | Detalhes do pedido | Pendente |
| MOB-053 | Clientes | Pendente |
| MOB-054 | Detalhes do cliente | Pendente |
| MOB-055 | Conversas | Pendente |
| MOB-056 | Chat | Pendente |
| MOB-057 | Nova conversa | Pendente |
| MOB-058 | Contatos | Pendente |
| MOB-059 | Detalhes do contato | Pendente |
| MOB-060 | Central de avisos | Pendente |
| MOB-069 | Permissão de câmera | Pendente |
| MOB-070 | Captura de foto | Pendente |
| MOB-071 | Seleção de imagem | Pendente |
| MOB-072 | Leitor QR Code | Pendente |
| MOB-073 | Localização | Pendente |
| MOB-074 | Upload de arquivo | Pendente |

---

## 3. Checklist de infraestrutura

- [x] Configuração inicial do Flutter (pubspec, main.dart, dependências)
- [x] Design System (cores, tipografia, espaçamentos)
- [x] Componentes compartilhados (botões, inputs, cards, modais, etc.)
- [x] Galeria de telas (screen_gallery.dart, category_gallery.dart, screen_preview.dart)
- [x] Implementação das 20 telas do MVP
- [x] Padronização AppBarWidget (12 telas corrigidas)
- [x] Parâmetro centerTitle no AppBarWidget
- [x] BottomNavigation customizado (home_screen.dart)
- [x] Sistema de rotas nomeado (main.dart)
- [x] Navegação funcional entre telas de autenticação
- [x] Arquivos faltantes criados (app_routes.dart, category_gallery.dart, screen_preview.dart)
- [x] Correção de estilos hardcoded (configuracoes_screen.dart, notificacoes_screen.dart, onboarding_screen.dart, detalhes_screen.dart, resumo_financeiro_screen.dart)
- [ ] Revisão visual e responsividade
- [ ] Implementação das demais categorias (54 telas restantes)
- [ ] Documentação e versionamento

---

## 4. Pontos em aberto (preencher quando terminar)

- Telas concluídas: 20 / 74
- Telas em andamento: 0
- Telas pendentes: 54
- Componentes reutilizáveis criados: __
- Tema claro implementado: [ ] Sim [ ] Não
- Tema escuro implementado: [ ] Sim [ ] Não
- Galeria visual funcional: [ ] Sim [ ] Não
- Projeto compilando sem erros: [ ] Sim [ ] Não

---

## 5. Observações finais

Preencher esta seção quando todas as telas forem implementadas:

- Data de conclusão: ___________
- Responsável: ___________
- Versão final entregue: ___________
- Próximos passos (ex: adicionar backend, novos templates, outras stacks): ___________

---

> **HEXA+ — Mobile UI Kit**  
> SEPO — Status de Execução e Pontos de Aberto.