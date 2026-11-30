# ZK RP — Auditoria técnica da fundação

Data da revisão: 2026-11-30

## Estado verificado

- O gamemode inicial existe em `server/gamemodes/zk_rp.pwn`.
- O arquivo inclui `<open.mp>` e contém inicialização do modo, clima, horário, gravidade, classe provisória e callbacks básicos.
- **Compilação Pawn:** o usuário confirmou que a compilação do gamemode foi concluída sem erros no compilador online da samp.directory (Pawn 3.10.10 em WebAssembly).
- Essa compilação é uma validação inicial da sintaxe e da compatibilidade com os includes disponibilizados pela ferramenta. Ainda não prova que o AMX será carregado pelo runtime oficial do open.mp.
- O schema MySQL inicial contém as tabelas `accounts` e `characters`, com chave estrangeira entre personagem e conta.
- O fluxo de autenticação está documentado, mas ainda não foi implementado no gamemode.
- O aplicativo Android está definido como complementar; não substitui o cliente GTA SA-MP Mobile.
- A meta da Beta é 50 jogadores simultâneos, ainda sujeita a teste de carga.
- O servidor ainda não foi iniciado com o gamemode compilado; não há confirmação de conexão de cliente.

## Riscos e pendências

1. **Runtime:** testar o carregamento do arquivo AMX em uma distribuição Linux oficial do open.mp.
2. **Compatibilidade mobile:** open.mp no servidor não garante que todos os clientes SA-MP Mobile conectem. Precisamos testar com o cliente Android escolhido.
3. **Autenticação:** não implementar login/registro até definir e testar a biblioteca de hash de senha e o conector MySQL compatíveis.
4. **Banco:** o schema é apenas uma estrutura inicial; faltam migrações, política de backup, limites de personagens e validações de nomes.
5. **Segurança:** nenhum jogador deve ser liberado para spawn ou comandos de jogo antes de autenticação e seleção de personagem.
6. **Operação:** não contratar hospedagem até obter build funcional, conexão real e estimar recursos com testes.

## Sequência técnica segura

1. Compilar o gamemode e guardar o artefato AMX — **compilação online confirmada pelo usuário**.
2. Executar o servidor open.mp de teste e confirmar que carrega o AMX sem erros — pendente.
3. Testar conexão de um cliente Android real em ambiente com tráfego UDP — pendente.
4. Implementar estados de conexão e diálogos de autenticação sem banco, usando dados de teste apenas no ambiente isolado.
5. Selecionar e validar conector MySQL e biblioteca de hash; só então integrar persistência.
6. Implementar seleção/criação de personagem e carregamento seguro.
7. Medir desempenho e capacidade antes de abrir a Beta de até 50 jogadores.

## Regra de qualidade

Nenhuma etapa será marcada como concluída apenas por existir documentação ou código escrito. Cada etapa exige evidência de compilação, execução ou teste correspondente.

## Histórico do GitHub Actions

As execuções anteriores do workflow de compilação automatizada terminaram sem alocar runner e sem executar etapas. Isso não foi evidência de erro no código Pawn. A compilação online foi usada como validação independente inicial; a automação do GitHub Actions permanece uma pendência separada.
