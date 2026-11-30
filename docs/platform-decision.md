# ZK RP — Decisão de plataforma

## Status

**Direção aprovada:** usar open.mp como base do servidor, MySQL como banco oficial e Argon2id como estratégia preferencial de hash de senhas.

As versões e bibliotecas abaixo são a base técnica recomendada para avaliação e testes. A escolha do conector MySQL continua pendente de auditoria e validação prática.

Esta decisão não significa que o servidor já esteja configurado, compilado ou validado em clientes Android.

## Base técnica recomendada

| Componente | Recomendação | Status |
|---|---|---|
| Servidor | open.mp v1.6.7.3218 | Versão de referência para preparar e testar |
| Linguagem | Pawn, usando o ambiente/includes compatíveis com a versão escolhida do open.mp | A validar na compilação |
| Banco de dados | MySQL 8.4 LTS; iniciar os testes na manutenção 8.4.13 | Direção aprovada; instalação ainda não feita |
| Hash de senha | Argon2id | Estratégia aprovada; implementação ainda precisa ser definida e testada |
| Conector Pawn/MySQL | Avaliar primeiro mysql_samp; comparar com BlueG SA-MP-MySQL R41-4 | Não escolhido nem instalado |
| Aplicativo | Android para gerenciamento de conta e personagem, comunicando-se com API HTTPS | Escopo aprovado; implementação futura |

### Por que essa combinação

- **open.mp v1.6.7.3218:** release estável mais recente identificada na consulta técnica de 29/11/2026. Deve ser tratada como versão de referência, não como prova de compatibilidade com todo cliente Android.
- **MySQL 8.4 LTS:** linha de suporte de longo prazo e comportamento mais conservador. A linha 9.7 LTS também existe, mas não será adotada nesta primeira base; evitamos acrescentar uma variável de compatibilidade enquanto o conector Pawn ainda está em avaliação.
- **Argon2id:** opção preferencial para armazenar hashes de senhas. O hash deve ser calculado por uma implementação confiável no backend/API ou por biblioteca auditada e compatível. Não usar SHA-256 simples, senha em texto puro ou hash implementado de forma improvisada.
- **mysql_samp:** primeiro candidato para avaliação, não uma dependência aprovada. Antes de adotar, revisar código-fonte, releases, licença, documentação, compatibilidade binária com open.mp, consultas parametrizadas, tratamento de erros e comportamento assíncrono.
- **BlueG R41-4:** alternativa de comparação. A idade da release e a compatibilidade com o ambiente escolhido devem ser consideradas, sem presumir que funcione apenas por ser conhecida.

## Objetivos

- Manter a experiência de jogo compatível com o ecossistema SA-MP Mobile que será usado na Beta.
- Usar o ambiente open.mp para executar e evoluir o gamemode Pawn.
- Evitar dependências desnecessárias antes de validar a base.
- Manter o limite planejado da Beta em 50 jogadores simultâneos, condicionado a testes de carga e estabilidade.
- Manter o aplicativo separado do banco de dados: o app acessará a API HTTPS, nunca o MySQL diretamente.

## Compatibilidade: requisito de validação

A compatibilidade não será presumida apenas porque o servidor utiliza open.mp. Antes da Beta, será necessário testar com os clientes Android efetivamente escolhidos para o projeto, incluindo:

- Conexão, desconexão e reconexão.
- Diálogos de registro, login e seleção de personagem.
- Teclado virtual, foco e entrada de texto.
- Mensagens, comandos e sincronização básica.
- Comportamento em diferentes versões/dispositivos Android que a equipe decidir suportar.

A lista de clientes e dispositivos suportados será registrada após os testes, sem prometer compatibilidade universal.

## Segurança e limites de responsabilidade

- O servidor permanece autoridade sobre dinheiro, inventário, posição, empregos, veículos e demais dados de jogo.
- O aplicativo Android não terá acesso direto ao MySQL; usará API HTTPS autenticada.
- Consultas SQL devem ser parametrizadas. Não concatenar entradas do jogador em comandos SQL.
- Bloquear spawn e ações de jogo até que o jogador conclua autenticação e seleção de personagem.
- Nunca armazenar senhas em texto puro.
- Definir limites de tentativas, respostas de erro que não revelem se uma conta existe e proteção contra abuso no fluxo de autenticação.
- Guardar segredos e credenciais fora do repositório.

## Etapas antes da integração

1. Preparar ambiente local reproduzível com a versão de referência do open.mp.
2. Compilar e iniciar o gamemode inicial, corrigindo includes e incompatibilidades sem alterar a branch `main`.
3. Criar uma matriz comparativa de mysql_samp e BlueG.
4. Auditar o candidato preferencial e testar conexão, consultas parametrizadas, consultas assíncronas, reconexão e tratamento de falhas.
5. Definir onde Argon2id será executado e validar parâmetros de custo no ambiente disponível.
6. Só então registrar a escolha final do conector e implementar a integração.

## Critério para avançar

A etapa de plataforma será considerada validada quando o gamemode compilar no ambiente escolhido, iniciar sem erros e passar pelos testes básicos de conexão em pelo menos um cliente Android alvo.

O conector MySQL só será aprovado depois de testes automatizados e práticos de conexão, consultas parametrizadas, falhas/reconexão e encerramento limpo. A integração de autenticação terá critérios de aceite próprios.

## Controle de mudanças

Esta documentação pertence à branch de desenvolvimento `feature/zk-foundation`. A branch principal `main` não deve receber alterações até que a equipe revise e aprove a entrega.
