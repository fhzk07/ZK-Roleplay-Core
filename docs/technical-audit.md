# ZK RP — Auditoria técnica da fundação

Data da revisão: 2026-11-30

## Estado verificado

- O gamemode inicial existe em `server/gamemodes/zk_rp.pwn`.
- O arquivo inclui `<open.mp>` e contém inicialização do modo, clima, horário, gravidade, classe provisória e callbacks básicos.
- O schema MySQL inicial contém as tabelas `accounts` e `characters`, com chave estrangeira entre personagem e conta.
- O fluxo de autenticação está documentado, mas ainda não foi implementado no gamemode.
- O aplicativo Android está definido como complementar; não substitui o cliente GTA SA-MP Mobile.
- A meta da Beta é 50 jogadores simultâneos, ainda sujeita a teste de carga.
- A compilação automatizada ainda não foi validada com sucesso. Portanto, não existe confirmação de um arquivo AMX utilizável nem de servidor inicializando.

## Riscos e pendências

1. **Compilação:** as execuções recentes do GitHub Actions terminaram como falha e a integração disponível não retornou etapas/logs. É necessário inspecionar o log diretamente na página da execução ou usar outro executor confiável antes de atribuir o erro ao código.
2. **Compatibilidade mobile:** open.mp no servidor não garante que todos os clientes SA-MP Mobile conectem. Precisamos testar com o cliente Android escolhido.
3. **Autenticação:** não implementar login/registro até definir e testar a biblioteca de hash de senha e o conector MySQL compatíveis.
4. **Banco:** o schema é apenas uma estrutura inicial; faltam migrações, política de backup, limites de personagens e validações de nomes.
5. **Segurança:** nenhum jogador deve ser liberado para spawn ou comandos de jogo antes de autenticação e seleção de personagem.
6. **Operação:** não contratar hospedagem até obter build funcional e estimar recursos com testes.

## Sequência técnica segura

1. Obter uma compilação Pawn bem-sucedida e guardar o artefato AMX.
2. Executar o servidor local/de teste e confirmar inicialização sem erros.
3. Testar conexão de um cliente Android real.
4. Implementar estados de conexão e diálogos de autenticação sem banco, usando dados de teste apenas no ambiente isolado.
5. Selecionar e validar conector MySQL e biblioteca de hash; só então integrar persistência.
6. Implementar seleção/criação de personagem e carregamento seguro.
7. Medir desempenho e capacidade antes de abrir a Beta de até 50 jogadores.

## Regra de qualidade

Nenhuma etapa será marcada como concluída apenas por existir documentação ou código escrito. Cada etapa exige evidência de compilação, execução ou teste correspondente.
