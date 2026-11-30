# ZK RP — Avaliação inicial de hospedagem

**Data da consulta:** 30/11/2026  
**Status:** pesquisa preliminar; nenhuma conta criada e nenhum plano contratado.

## Critérios

- Suporte explícito a SA-MP/open.mp.
- Painel de arquivos e console acessível pelo navegador do celular.
- Servidor no Brasil ou latência adequada para jogadores brasileiros.
- Porta de jogo acessível por UDP.
- Sem cobrança antes da validação técnica.
- Possibilidade de importar o gamemode compilado e, futuramente, usar MySQL.

## Candidata prioritária para teste: AtroxHost

A página pública apresenta um plano gratuito SA-MP/open.mp com 50 slots, 2 GB RAM e 3 GB SSD, importação de arquivos, MySQL interno e backup semanal. A hospedagem informa operação em São Paulo e administração centralizada por painel. O suporte do plano gratuito aparece como fila da comunidade.

Antes de usar, confirmar com o provedor:
1. Se o plano gratuito está aceitando novas instâncias no momento.
2. Se o painel e o gerenciador de arquivos funcionam bem em navegador mobile.
3. Se o servidor recebe conexões externas por UDP na porta atribuída.
4. Se open.mp é suportado na instância gratuita, e não apenas SA-MP clássico.
5. Se há limites de CPU, inatividade, reinício ou suspensão não destacados no resumo do plano.

Site: https://atroxhost.com/

## Alternativa gratuita, não recomendada para o teste com jogadores brasileiros: Torchlite

A página informa suporte ao open.mp, painel de arquivos e console, mas os servidores ficam em Bucareste, Romênia. O plano gratuito precisa ser renovado a cada 50 minutos (Lite) ou 40 minutos (Turbo). A localização e a renovação frequente tornam essa opção inadequada como primeira escolha para testar a experiência de jogadores no Brasil. Pode servir apenas como ambiente descartável de experimentação, se necessário.

Site: https://torchlite.host/games/openmp

## Decisão

Não contratar plano pago nesta fase. A próxima ação é verificar as condições do plano gratuito da AtroxHost, sem fornecer credenciais do GitHub nem dados de pagamento. Mesmo que o plano aceite 50 slots, isso não comprova que a gamemode suportará 50 jogadores simultâneos: a capacidade precisa ser medida em teste real.

## Observação técnica

A configuração padrão do open.mp usa a porta 7777, mas a hospedagem precisa liberar a porta de rede atribuída para tráfego do jogo. Não considerar o servidor testado até confirmar inicialização do gamemode e conexão por cliente SA-MP Mobile Android.
