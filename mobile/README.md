# ZK App — Android

Aplicativo complementar oficial do ZK RP. Não é um launcher nem um cliente para executar GTA San Andreas.

## Escopo da primeira versão

- Login e recuperação de acesso.
- Visualização da conta.
- Lista de personagens vinculados à conta.
- Detalhes do personagem: nome, nível, experiência e saldo.
- Criação de personagem, respeitando limites e regras definidos pelo servidor.
- Futuramente: histórico de punições e sessões, quando houver API para esses dados.

## Arquitetura prevista

- Aplicativo Android nativo.
- API HTTPS autenticada como intermediária.
- O app não terá credenciais SQL nem acesso direto ao banco.
- Tokens de sessão armazenados em armazenamento seguro do Android.
- Dados sensíveis e operações econômicas sempre validados no backend/servidor.

## Dependências

O projeto Android executável será criado junto com a definição do backend/API, para evitar entregar telas que não consigam autenticar nem consultar dados reais.
