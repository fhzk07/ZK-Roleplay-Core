# Preparação da integração MariaDB

## Situação atual

O servidor ZK RP está online com o gamemode inicial e o usuário confirmou conexão real pelo cliente Android. O schema SQL e o fluxo de autenticação estão documentados, mas ainda não existe conexão MariaDB implementada no Pawn.

Na AtroxHost, o usuário criou o banco exclusivo do servidor e o painel mostrou conexão disponível. O acesso externo aparece como indisponível; portanto, a conexão deve ser feita pelo próprio servidor, usando o host interno fornecido pelo painel. A senha foi redefinida após ter sido exposta em uma mensagem; nenhuma credencial deve ser registrada neste repositório.

## Requisitos antes de instalar qualquer componente

- Confirmar que o plano atual permite instalar componentes open.mp personalizados em `components/` e que o arquivo é preservado após reinícios.
- Confirmar a arquitetura do processo open.mp na hospedagem. O pacote Linux do `mysql_samp` é i686 (32 bits), e o próprio projeto exige servidor 32-bit.
- Confirmar a versão MariaDB do banco da AtroxHost. O `mysql_samp` declara suporte a MariaDB 10.3+ (10.6+ recomendado).
- Obter os dados de conexão diretamente do painel. Host, porta, nome do banco, usuário e senha são secretos operacionais; não publicar esses dados no GitHub nem enviá-los em capturas públicas.
- Escolher e fixar uma versão do conector, obter o include correspondente e validar que o componente carrega no log antes de escrever o sistema de contas.

## Conector candidato: mysql_samp 1.4.1

Verificação feita em 30/11/2026:
- Release mais recente consultada: v1.4.1.
- Binário Linux: `mysql_samp.so`, compilado para `i686-unknown-linux-gnu`.
- Include Pawn: `mysql_samp.inc`; há também `mysql_samp_omp.inc`, com aliases no padrão de nomes open.mp. Usar apenas um dos dois em cada gamemode.
- O projeto declara compatibilidade com SA-MP e open.mp, podendo ser carregado nativamente como componente na pasta `components/` sem alteração de `config.json`.
- Requisitos declarados: servidor Linux de 32 bits e MySQL 5.7+ / MariaDB 10.3+ (MariaDB 10.6+ recomendado).
- O projeto declara que o binário é autocontido, sem dependências externas de runtime.
- Recursos incluem consultas assíncronas, prepared statements, transações e hash Argon2id.

Fontes oficiais do projeto:
- https://github.com/NullSablex/mysql_samp/releases/tag/v1.4.1
- https://github.com/NullSablex/mysql_samp/blob/master/docs/installation.md
- https://github.com/NullSablex/mysql_samp

**Status:** candidato preferencial para teste, ainda não aprovado para produção. A arquitetura do servidor AtroxHost precisa ser confirmada antes do upload; não presumir que um binário i686 será aceito.

## Alternativas avaliadas

### omp-MySQL

Componente comunitário nativo para open.mp com prepared statements, TLS e funções de hash/verificação. É alternativa, mas precisa de verificação de release, arquitetura e instalação no painel antes de qualquer escolha.

Referência: https://forum.open.mp/showthread.php?tid=4274

### imshooter/omp-mysql

Projeto mais recente com recursos interessantes, mas seu próprio README classifica a implementação como experimental e informa que as natives podem mudar. Não será escolhido para a primeira integração sem avaliação adicional.

Referência: https://github.com/imshooter/MySQL

## Sequência segura

1. Confirmar arquitetura do servidor e versão MariaDB com a AtroxHost.
2. Confirmar que o painel permite enviar um componente personalizado para `components/`.
3. Instalar apenas o componente escolhido, sem alterar o gamemode funcional.
4. Reiniciar e verificar no log se o componente foi carregado sem erros.
5. Preparar um gamemode de teste isolado para abrir e fechar conexão, sem credenciais no código ou no repositório.
6. Só após teste bem-sucedido integrar consultas parametrizadas e hash forte ao fluxo de registro/login.
7. Testar falha de banco, timeout e reconexão; em qualquer falha, não liberar o jogador para o mundo.

## Segurança

Nunca salvar senhas em texto puro. Nunca versionar credenciais MariaDB/RCON. Preferir prepared statements. O aplicativo Android complementar deverá usar uma API HTTPS e nunca conectar diretamente ao MariaDB.

Este documento registra pesquisa e plano; nenhuma integração MariaDB foi instalada ou testada ainda.
