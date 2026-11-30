# ZK RP — Arquitetura inicial

## Objetivo

Servidor de GTA San Andreas Multiplayer com foco em jogadores Android, Roleplay brasileiro realista e mapa de Los Santos adaptado à identidade do ZK RP.

## Componentes

- **ZK Core:** gamemode Pawn e sistemas executados no servidor.
- **ZK Database:** MySQL para contas, personagens e progresso.
- **ZK App:** aplicativo Android complementar para conta e gerenciamento de personagens.
- **ZK Admin:** ferramentas administrativas. Será desenvolvido em uma etapa posterior.
- **API:** camada autenticada entre o aplicativo e os dados do servidor. Não expor credenciais do banco no aplicativo.

## Regras técnicas

1. O servidor é a autoridade para dinheiro, inventário, posição, empregos e demais estados do jogo.
2. O aplicativo nunca altera diretamente o banco de dados; solicita operações à API.
3. Senhas nunca são armazenadas em texto puro. Usar hash apropriado no backend.
4. Validar no servidor todas as ações recebidas do cliente SA-MP.
5. Evitar dependências Pawn desnecessárias na primeira versão.
6. Testar em clientes Android SA-MP reais. Compatibilidade com open.mp no servidor não garante compatibilidade universal com launchers mobile.

## Primeira entrega

- Gamemode Pawn mínimo que inicializa.
- Esquema inicial de contas e personagens.
- Definição da arquitetura do aplicativo e da API.
- Próxima etapa: autenticação e fluxo de criação/seleção de personagem, integrando o banco ao servidor.

## Mapa

A base será Los Santos, com adaptação gradual de nomes, comunicação, serviços e pontos de interesse para uma ambientação brasileira. Alterações de objetos e interiores serão feitas por etapas, após validar desempenho nos dispositivos Android.
