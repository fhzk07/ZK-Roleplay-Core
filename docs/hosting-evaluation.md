# ZK RP — Avaliação inicial de hospedagem

**Última verificação:** 30/11/2026  
**Status:** pesquisa pública concluída; nenhuma conta criada e nenhum plano contratado.

## Critérios

- Suporte explícito a SA-MP/open.mp.
- Painel de arquivos e console acessível pelo navegador do celular.
- Infraestrutura próxima dos jogadores brasileiros.
- Porta de jogo acessível por UDP.
- Sem cobrança antes da validação técnica.
- Possibilidade de importar o gamemode compilado e, futuramente, usar MySQL.

## Candidata prioritária: AtroxHost

A página atual de planos lista um plano SA-MP/open.mp Free:
- 50 slots anunciados;
- 2 GB de RAM;
- 3 GB SSD;
- importação de gamemode e arquivos permitida;
- MySQL interno;
- backup semanal automático;
- suporte por fila da comunidade;
- sem cobrança recorrente indicada.

A página institucional informa infraestrutura brasileira e afirma que o painel e o phpMyAdmin podem ser usados pelo navegador do celular. A página de produto descreve suporte a SA-MP clássico e open.mp, gerenciamento de arquivos e console em tempo real.

**Importante:** os 50 slots são um limite comercial anunciado, não uma medição de capacidade do nosso gamemode. Não há confirmação pública suficiente, nesta consulta, sobre a porta UDP atribuída a uma instância gratuita, eventuais limites de CPU/inatividade ou compatibilidade do cliente Android específico que usaremos.

Links consultados:
- https://atroxhost.com/
- https://atroxhost.com/plans?billing=monthly&product=minecraft
- https://atroxhost.com/register

## O que perguntar ao suporte antes de importar o projeto

1. O plano Free SA-MP/open.mp está aceitando novas instâncias agora?
2. A instância Free executa open.mp (não apenas SA-MP clássico)?
3. O servidor recebe tráfego externo UDP na porta de jogo atribuída?
4. O painel, console e gerenciador de arquivos funcionam em navegador mobile?
5. Existem limites de CPU, suspensão por inatividade, reinícios ou regras de renovação?
6. O MySQL interno está incluído no plano Free e pode ser acessado pelo servidor?

Não enviar senha, token do GitHub, chave privada ou dados de pagamento ao suporte.

## Alternativa: Torchlite

A página pública lista servidores open.mp gratuitos, mas exige renovação periódica pelo painel: Lite a cada 50 minutos e Turbo a cada 40 minutos. Por isso, não é nossa primeira escolha para um teste contínuo com jogadores no Brasil.

Site: https://torchlite.host/games/openmp

## Decisão

A AtroxHost é a primeira candidata para um teste controlado, mas ainda não está aprovada como hospedagem definitiva. Não contratar plano pago. Não importar dados reais. Não anunciar o Beta.

## Etapas de validação depois da criação da instância

1. Confirmar no painel o tipo de servidor, endereço e porta atribuída.
2. Fazer upload somente do gamemode de teste e dos arquivos mínimos necessários.
3. Iniciar o servidor e verificar no console se o gamemode carrega sem erros.
4. Confirmar com o suporte e/ou teste de rede que a porta UDP está acessível.
5. Testar conexão usando o cliente Android pretendido.
6. Só depois avaliar persistência, MySQL, desempenho e capacidade real.

A configuração padrão do open.mp usa a porta 7777, mas a hospedagem pode atribuir outra porta. Usar sempre o endereço e a porta mostrados no painel.
