#Jogo Incremental no Roblox (Luau)

Projeto de um jogo incremental desenvolvido do zero no **Roblox Studio** usando **Luau**. 

Criei este projeto como um desafio pessoal para sair da minha zona de conforto, aprender uma linguagem nova na prática e aplicar conceitos reais de engenharia de software 
como bancos de dados, segurança contra fraudes e comunicação cliente-servidor em um ambiente divertido e interativo.

---

##O que eu aprendi e como isso se conecta com outras áreas da programação

Mesmo sendo um jogo, os problemas que enfrentei aqui são os mesmos de qualquer sistema web ou aplicativo moderno:

### 1. Banco de Dados, Concorrência e *Race Conditions*
* **Trava de Sessão:** Usei a biblioteca `ProfileStore` para salvar o progresso dos jogadores. O maior aprendizado foi entender como evitar condições de corrida
* garantindo que, se um jogador trocar de servidor rápido demais, dois servidores não alterem o banco de dados ao mesmo tempo e corrompam ou dupliquem os itens.
* **Ambiente de Testes vs. Produção:** Separei as chaves de salvamento (`Incremental_Test` e `Incremental_1`) para testar novas mecânicas sem risco de quebrar dados reais.

### 2. Blindagem contra Manipulações (Segurança Cliente-Servidor)
* **Nunca confiar no lado do cliente:** Em jogos multiplayer (assim como em sites e APIs), o usuário pode tentar manipular o que roda na máquina dele.
* Por isso, toda a lógica crítica roda exclusivamente no **Servidor**. O cliente apenas avisa *"cliquei para comprar"* ou *"encostei na moeda"*, e o servidor valida
* se o jogador realmente tem saldo, se o nível máximo não foi atingido e calcula quanto ele deve ganhar.
* **Proteção contra Spam:** Adicionei um tempo de espera de 0,25s por jogador nas requisições de compra para evitar que cliques repetidos ou scripts
* maliciosos sobrecarreguem o servidor ou gerem compras duplicadas.

### 3. Organização Modular e Ordem de Inicialização (*Race Conditions*)
* Quando um sistema cresce, vários scripts soltos tentando rodar ao mesmo tempo geram erros porque um módulo tenta ler um dado que ainda não carregou.
* Para evitar isso, adotei o padrão de **Single-Script Architecture** (via `Loader`), separando o ciclo de vida dos meus módulos em duas etapas:
* primeiro todos executam o método `Init` para preparar variáveis e registrar eventos, e só depois disparam o `OnStart` para rodar a lógica principal do jogo.

### 4. Ponte com Outras Linguagens (JavaScript, Python, C)
* Trabalhar com **Luau** reforçou conceitos que uso em outras linguagens:
  * **Tabelas como Dicionários/JSON:** Toda a estrutura de dados do jogador e configurações de upgrades funciona como objetos chave-valor, muito parecido com JSON em JavaScript/Node.js.
  * **Programação Orientada a Eventos:** Em vez de deixar loops pesados rodando o tempo todo, a interface só atualiza quando recebe um aviso do servidor (`RemoteEvents`),
  * exatamente como funciona a comunicação assíncrona entre frontend e backend.
  * **Otimização de Memória:** Deleguei animações e efeitos visuais apenas para o computador do jogador, usando limpeza automática de memória (`Debris`) e removendo
  * dados da sessão assim que o jogador sai.

---
