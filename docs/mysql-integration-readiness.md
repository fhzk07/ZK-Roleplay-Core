# Preparação da integração MySQL

## Situação atual

O servidor ZK RP está online com o gamemode inicial. O schema SQL e o fluxo de autenticação estão documentados, mas ainda não existe conexão MySQL implementada no Pawn.

## Requisitos antes de instalar qualquer componente

- Confirmar com a AtroxHost se o plano atual permite instalar componentes open.mp personalizados em `components/` e se o componente é preservado após reinícios.
- Confirmar host Linux e arquitetura binária exigida pelo servidor (open.mp usa binários compatíveis com sua arquitetura; não presumir que um `.so` qualquer funcionará).
- Obter do painel os dados de conexão MySQL: host, porta, nome do banco, usuário e senha. Não publicar esses dados no GitHub nem enviá-los em capturas públicas.
- Confirmar se o MySQL interno do plano Free permite conexões locais e qual versão oferece.
- Escolher e fixar uma versão do conector, obter o include correspondente e validar que o componente carrega no log antes de escrever o sistema de contas.

## Opções pesquisadas em 30/11/2026

### mysql_samp

Projeto comunitário com binário Linux i686, include Pawn e suporte declarado a SA-MP/open.mp. A documentação descreve modo componente nativo em `components/`, sem dependências de sistema adicionais. Oferece consultas assíncronas, prepared statements e funções de hash/verificação de senha. É uma opção candidata para teste, não uma dependência aprovada nem instalada.

Referências: https://mysql-samp.nullsablex.com/installation/ e https://forum.open.mp/showthread.php?tid=3822

### omp-MySQL

Componente comunitário nativo para open.mp com prepared statements, TLS e funções de hash/verificação. O tópico consultado anuncia versão 1.0.0. Também é candidato, mas precisa de verificação de release, arquitetura e instalação no painel antes de qualquer escolha.

Referência: https://forum.open.mp/showthread.php?tid=4274

### imshooter/omp-mysql

Projeto mais recente com recursos interessantes, mas seu próprio README classifica a implementação como experimental e informa que as natives podem mudar. Não será escolhido para a primeira integração sem avaliação adicional.

Referência: https://github.com/imshooter/MySQL

## Recomendação provisória

Testar primeiro a possibilidade de instalar `mysql_samp` no ambiente AtroxHost, porque sua documentação descreve explicitamente o modo open.mp e o pacote Linux i686. Isso não significa que o painel Free permita instalação ou que o binário já esteja validado nessa hospedagem.

## Sequência segura

1. Confirmar suporte da AtroxHost a componentes personalizados e obter a documentação/limites do MySQL interno.
2. Instalar apenas o componente escolhido, sem alterar o gamemode funcional.
3. Reiniciar e verificar no log se o componente foi carregado sem erros.
4. Fazer um gamemode de teste isolado para abrir e fechar conexão, sem credenciais no código ou no repositório.
5. Só após teste bem-sucedido integrar consultas parametrizadas e hash forte ao fluxo de registro/login.
6. Testar falha de banco, timeout e reconexão; em qualquer falha, não liberar o jogador para o mundo.

## Segurança

Nunca salvar senhas em texto puro. Nunca versionar credenciais MySQL/RCON. Preferir prepared statements. O aplicativo Android complementar deverá usar uma API HTTPS e nunca conectar diretamente ao MySQL.

Este documento registra pesquisa e plano; nenhuma integração MySQL foi instalada ou testada ainda.
