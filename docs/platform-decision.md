# ZK RP — Decisão de plataforma

## Status

**Decisão aprovada:** usar open.mp como base do servidor, mantendo o foco em jogadores de GTA San Andreas Multiplayer Mobile.

Esta decisão define a plataforma-alvo do projeto. Ela não significa que o servidor já esteja configurado, compilado ou validado em clientes Android.

## Objetivos

- Manter a experiência de jogo compatível com o ecossistema SA-MP Mobile que será usado na Beta.
- Usar o ambiente open.mp para executar e evoluir o gamemode Pawn.
- Evitar dependências desnecessárias antes de validar a base.
- Manter o limite planejado da Beta em 50 jogadores simultâneos, condicionado a testes de carga e estabilidade.

## Compatibilidade: requisito de validação

A compatibilidade não será presumida apenas porque o servidor utiliza open.mp. Antes da Beta, será necessário testar com os clientes Android efetivamente escolhidos para o projeto, incluindo:

- Conexão, desconexão e reconexão.
- Diálogos de registro, login e seleção de personagem.
- Teclado virtual, foco e entrada de texto.
- Mensagens, comandos e sincronização básica.
- Comportamento em diferentes versões/dispositivos Android que a equipe decidir suportar.

A lista de clientes e dispositivos suportados será registrada após os testes, sem prometer compatibilidade universal.

## Dependências ainda não escolhidas

Não selecionar nem instalar plugins às pressas. Antes de integrar o banco, comparar e validar:

1. Versão estável do open.mp e requisitos do ambiente de hospedagem/desenvolvimento.
2. Plugin/conector MySQL, sua manutenção, documentação, compatibilidade e uso de consultas parametrizadas.
3. Biblioteca ou estratégia de hash de senha apropriada, evitando SHA-256 isolado e qualquer armazenamento de senha em texto puro.
4. Ferramentas de compilação e execução reproduzíveis.

## Próxima etapa

Preparar uma matriz técnica curta para comparar as opções de conector MySQL e estratégia de hash. Só depois da revisão será definida a combinação de dependências e implementada a conexão.

## Critério para avançar

A etapa de plataforma será considerada validada quando o gamemode compilar no ambiente escolhido, iniciar sem erros e passar pelos testes básicos de conexão em pelo menos um cliente Android alvo. A integração MySQL terá critérios de aceite próprios.

## Controle de mudanças

Esta documentação pertence à branch de desenvolvimento `feature/zk-foundation`. A branch principal `main` não deve receber alterações até que a equipe revise e aprove a entrega.
