# ZK RP — Fluxo de desenvolvimento pelo celular

## Objetivo

Manter o desenvolvimento do ZK RP possível usando iPhone ou Android, sem depender do terminal do GitHub Codespaces no dia a dia.

## Regra de trabalho

- Desenvolver na branch `feature/zk-foundation`.
- Manter a branch `main` intacta.
- Fazer alterações pequenas, com uma finalidade por commit.
- Antes de alterar um arquivo existente, conferir seu conteúdo atual.
- Não pedir ao usuário para executar comandos de terminal quando houver uma alternativa pela interface web.
- Não contratar serviços pagos nem ativar cobrança sem aprovação explícita.

## Ferramentas por tarefa

| Tarefa | Caminho preferido |
|---|---|
| Consultar arquivos e histórico | GitHub pelo navegador do celular |
| Criar ou editar arquivos de texto | Interface web do GitHub; o assistente pode preparar alterações diretamente no repositório quando a integração estiver disponível |
| Compilar Pawn | Compilador web da samp.directory, selecionando includes open.mp quando aplicável |
| Guardar o arquivo AMX | Armazenamento local do celular durante a fase de desenvolvimento; enviar ao repositório apenas quando necessário para um teste específico |
| Testar inicialização do servidor | Ambiente temporário Linux, somente quando a etapa estiver preparada |
| Testar conexão pelo GTA SA-MP Mobile | Servidor de teste com tráfego UDP acessível; Codespaces não é considerado suficiente para esse teste |

## Limitações conhecidas

- O compilador web confirma que o código compila naquela ferramenta, mas não prova que o servidor open.mp carrega o AMX em runtime.
- GitHub Actions falhou em execuções anteriores antes de iniciar qualquer etapa, sem runner alocado. Isso não é evidência de erro no código Pawn.
- Codespaces pelo celular é difícil de operar e não será usado como ferramenta cotidiana.
- O encaminhamento TCP do Codespaces não comprova conectividade do jogo, que depende de UDP.

## Procedimento para cada alteração Pawn

1. Definir uma mudança pequena e seu objetivo.
2. Preparar o código e revisar possíveis impactos.
3. Atualizar o arquivo na branch de desenvolvimento.
4. Compilar no compilador web.
5. Se a compilação falhar, analisar a mensagem exata antes de alterar o código.
6. Registrar o resultado e só então avançar.

## Critérios para contratar hospedagem

Não contratar hospedagem até termos:
- gamemode compilando de forma reproduzível;
- servidor open.mp carregando o gamemode;
- conexão real pelo cliente Android;
- estimativa de recursos para o Beta de até 50 jogadores simultâneos;
- orçamento mensal apresentado e aprovado.

## Próximo marco

Concluir e validar a base inicial do gamemode sem depender do terminal do Codespaces. Depois, preparar um teste de runtime com o mínimo possível de ações manuais no celular.
