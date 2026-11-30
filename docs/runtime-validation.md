# ZK RP — Plano de validação em servidor

## Objetivo

Validar que o arquivo AMX compilado pode ser carregado pelo servidor open.mp e que o gamemode inicializa sem erros. Esta etapa é um teste técnico, não uma hospedagem de produção.

## Estado atual

- O usuário informou que o arquivo `server/gamemodes/zk_rp.pwn` compilou sem erros no compilador Pawn online da samp.directory.
- O compilador online usa Pawn 3.10.10 em WebAssembly. Essa confirmação valida a compilação nessa ferramenta, mas não substitui o teste com o servidor open.mp e sua versão de runtime.
- O arquivo AMX precisa estar disponível no ambiente de teste. Não presumir que ele já foi enviado ao repositório.

## Ambiente temporário proposto

Usar GitHub Codespaces em uma conta pessoal, se a cota gratuita estiver disponível, apenas para iniciar o servidor e observar o console. A documentação oficial informa uma cota mensal de 120 horas-core e 15 GB-mês de armazenamento para contas pessoais GitHub Free. Em uma máquina de 2 núcleos, 120 horas-core equivalem a até 60 horas de execução; o armazenamento também é limitado. O Codespace deve ser interrompido quando não estiver em uso.

**Limitação importante:** o encaminhamento de portas do Codespaces oferece acesso a portas TCP. O servidor SA-MP/open.mp usa UDP para o tráfego do jogo. Portanto, Codespaces pode servir para verificar inicialização e logs, mas não deve ser tratado como prova de conexão do cliente Android nem como hospedagem pública do ZK RP.

## Preparação

1. Abrir o repositório `fhzk07/ZK-Roleplay-Core` na branch `feature/zk-foundation`.
2. Criar um Codespace para essa branch usando a máquina menor disponível (2 núcleos).
3. Disponibilizar o arquivo compilado `zk_rp.amx` no diretório `server/gamemodes/`.
4. Baixar a distribuição Linux oficial do open.mp e extrair seus arquivos no Codespace.
5. Configurar o servidor de teste para carregar o gamemode `zk_rp` e usar a porta padrão apenas localmente.

## Critérios de aprovação

A etapa só será considerada aprovada quando houver evidência de que:

- o executável do servidor inicia sem falha;
- o servidor encontra e carrega `zk_rp.amx`;
- o console exibe as mensagens `ZK RP | Mobile Roleplay` e `[ZK RP] Base inicial pronta.`;
- não há erro de plugin, include ou carregamento do gamemode.

Isso ainda não comprova compatibilidade com o cliente mobile. A conexão real por Android será uma etapa separada, em ambiente que aceite tráfego UDP.

## Segurança e custos

- Não adicionar senha, token, chave ou credencial ao repositório.
- Não ativar orçamento pago nem adicionar cartão para este teste.
- Interromper o Codespace ao terminar.
- Não colocar o servidor em produção nem anunciar Beta nesta fase.
- Não integrar MySQL, autenticação ou dados reais até o teste de runtime ser aprovado.

## Próxima etapa após aprovação

Encontrar um ambiente de teste com UDP acessível para conectar um cliente SA-MP Mobile Android. Só depois disso avaliar hospedagem e custos de operação.
