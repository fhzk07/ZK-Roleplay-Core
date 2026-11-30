# ZK RP — Roadmap da fase Beta

## Objetivo
Preparar uma primeira versão jogável de Roleplay brasileiro para SA-MP Mobile, com acesso controlado a **50 jogadores simultâneos**. O limite é uma meta de capacidade; só será considerado validado depois de testes de carga e sessões com clientes mobile.

## Princípios do projeto
- Desenvolver por etapas e priorizar estabilidade sobre quantidade de recursos.
- Manter a branch `main` protegida; o trabalho acontece em `feature/zk-foundation`.
- Não contratar hospedagem antes de existir uma build que precise ser testada online.
- Não definir orçamento mensal antecipadamente: registrar custos quando cada necessidade aparecer.
- O aplicativo Android será complementar para conta e personagem; não será launcher nem cliente GTA.
- O app nunca acessará o MySQL diretamente. Integrações externas deverão passar por API HTTPS autenticada.

## Etapas

### 1. Fundação técnica
- Organizar o gamemode e separar sistemas em módulos Pawn.
- Definir dependências e versões do servidor/plugin.
- Preparar configuração local de desenvolvimento e instruções de compilação.
- Validar compilação antes de chamar qualquer recurso de funcional.

### 2. Conta e personagem
- Fluxo de registro e login.
- Persistência segura de contas no banco de dados.
- Criação e seleção de personagem.
- Validação de entrada, limites e tratamento de falhas de banco.

### 3. Primeira experiência de jogo
- Spawn inicial e pontos essenciais de Los Santos adaptada ao Brasil.
- HUD e comandos básicos.
- Economia inicial e inventário em versão mínima.
- Salvamento seguro dos dados essenciais.

### 4. Preparação da Beta fechada
- Painel básico de administração e ferramentas de moderação.
- Logs de ações importantes e tratamento de denúncias.
- Testes de compatibilidade com os clientes SA-MP Mobile que serão aceitos.
- Testes de estabilidade, reconexão, banco de dados e carga.
- Escolha da hospedagem com base nos resultados, não apenas na quantidade de slots anunciada.

### 5. Beta com até 50 jogadores
- Liberar convites gradualmente.
- Monitorar uso de CPU/RAM, latência, crashes e erros de script.
- Coletar feedback e corrigir problemas críticos antes de aumentar o limite.

## Critérios mínimos antes de abrir
- Gamemode compila sem erros.
- Registro, login e personagens persistem corretamente.
- Dados críticos são validados no servidor.
- Testes de conexão e reconexão concluídos em dispositivos mobile compatíveis.
- Backup e procedimento de recuperação definidos.
- Capacidade para 50 jogadores demonstrada em teste; não presumida pelo plano contratado.

## Estado atual
A base inicial do gamemode, o schema SQL preliminar e a documentação de arquitetura foram criados. Ainda não há integração funcional com MySQL/API, nem validação de compilação ou teste em servidor/cliente mobile. Esses itens permanecem pendentes.
