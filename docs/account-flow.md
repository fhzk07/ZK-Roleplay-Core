# ZK RP — Fluxo de registro e login

## Objetivo da primeira versão
Definir o comportamento de autenticação antes de conectar o gamemode ao banco. O fluxo deve funcionar para jogadores que entram pelo cliente SA-MP Mobile e não depende do aplicativo Android complementar.

## Estados de conexão
1. `CONNECTED`: jogador acabou de conectar; ainda não pode jogar.
2. `WAITING_AUTH`: servidor identificou se a conta existe e aguarda login ou registro.
3. `AUTHENTICATED`: credenciais verificadas no servidor; pode seguir para seleção de personagem.
4. `SELECTING_CHARACTER`: conta autenticada e aguardando escolha/criação de personagem.
5. `SPAWNED`: personagem carregado e jogador liberado no mundo.

Em qualquer falha de banco ou timeout, manter o jogador sem acesso ao mundo e apresentar erro recuperável ou desconectar com mensagem clara. Nunca liberar o spawn por falha de consulta.

## Registro
- Solicitar nome de usuário, senha e confirmação da senha.
- Validar tamanho e caracteres no servidor; normalizar o identificador antes de verificar duplicidade.
- Verificar se o nome já existe usando consulta parametrizada.
- Gerar hash de senha com algoritmo apropriado no backend; nunca salvar senha em texto puro nem usar hash rápido como SHA-256 isolado para senhas.
- Criar a conta em estado `active` somente após validação completa.
- Não retornar mensagens que revelem dados privados de outras contas.

## Login
- Receber identificador e senha em diálogo privado.
- Buscar a conta por identificador usando consulta parametrizada.
- Verificar o hash no backend/plugin apropriado, com proteção contra tentativas repetidas.
- Atualizar `last_login_at` somente após autenticação válida.
- Após sucesso, carregar a lista de personagens vinculados à conta.

## Regras de segurança
- Senhas nunca aparecem em logs, mensagens de debug ou arquivos de configuração.
- Não concatenar texto do jogador em SQL. Usar prepared statements/consultas parametrizadas.
- Limitar tentativas e aplicar pequeno atraso progressivo; evitar bloqueios permanentes por falhas de terceiros.
- Não armazenar senha em variável global além do tempo estritamente necessário para verificar o hash.
- Não permitir comandos de jogo, dinheiro, inventário ou spawn antes de `AUTHENTICATED` e da seleção de personagem.
- O aplicativo Android falará com uma API HTTPS autenticada; não terá acesso direto ao MySQL.

## Decisões pendentes antes da implementação
- Escolher e fixar a versão do servidor (SA-MP ou open.mp) e o plugin/conector MySQL compatível.
- Escolher a biblioteca de hash de senha compatível com o ambiente de execução.
- Confirmar o cliente Android alvo e testar comportamento de diálogos, teclado e reconexão.
- Definir política de recuperação de conta e verificação de e-mail; não solicitar e-mail obrigatório até existir fluxo seguro de recuperação.

## Critério de aceite
O fluxo só será considerado implementado quando registro/login forem persistidos no MySQL, tentativas inválidas forem rejeitadas, falhas do banco não liberarem o jogador, e os testes forem repetidos em cliente Android real. A documentação, por si só, não significa que a autenticação já esteja funcional.
