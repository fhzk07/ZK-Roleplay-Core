# Estrutura planejada do gamemode

## Princípio

A versão atualmente validada permanece como ponto de partida. A organização será incremental: cada mudança deve compilar, ser enviada ao servidor e passar por um teste de conexão antes da próxima mudança.

## Estrutura-alvo

```text
server/
  gamemodes/
    zk_rp.pwn          # ponto de entrada e callbacks principais
  include/
    zk/
      core.inc         # inicialização e estado global
      player.inc       # conexão, desconexão e estado do jogador
      spawn.inc        # classes e pontos de spawn provisórios/definitivos
      messages.inc     # mensagens e textos do servidor
```

A estrutura é uma proposta, não uma alteração já aplicada. Antes de mover código para arquivos `.inc`, será confirmado como o compilador e o painel de hospedagem resolvem includes. Não serão criados módulos vazios nem dependências desnecessárias.

## Ordem de implementação

1. Manter `zk_rp.pwn` compilando e funcionando sem mudanças de comportamento.
2. Separar primeiro funções pequenas e independentes, mantendo os mesmos callbacks públicos.
3. Compilar a cada extração usando include path explícito.
4. Testar o `.amx` no servidor e confirmar as mensagens de inicialização.
5. Só então avançar para fluxo de cadastro e personagem.

## Regras

- Não colocar senhas, tokens ou credenciais no Pawn ou no Git.
- Não conectar ao MySQL antes de definir e testar o fluxo de conta/personagem e a estratégia de credenciais.
- Não considerar 50 slots como capacidade comprovada; isso depende de teste de carga e estabilidade.
- Preservar o backup `backups/zk_rp-first-online.pwn` como referência da primeira versão online confirmada.
