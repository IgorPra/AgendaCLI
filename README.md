# Agenda CLI

Agenda CLI é uma aplicação de linha de comando feita em Elixir para cadastrar,
listar, buscar, editar, visualizar e remover contatos.

Os contatos são salvos no arquivo `contacts.json`, na raiz do projeto, usando o
formato JSON.

## Funcionalidades

- Adicionar contatos com nome, empresa, telefone e e-mail
- Listar todos os contatos cadastrados
- Buscar contatos por nome, telefone ou e-mail
- Exibir os dados completos de um contato pelo ID
- Editar dados de um contato existente
- Remover contatos
- Persistir os dados localmente em `contacts.json`

## Requisitos

- Elixir `1.14` ou superior compatível
- Mix, que já acompanha a instalação do Elixir

## Como instalar

Clone o projeto ou acesse a pasta do projeto:

```bash
cd agendacli
```

Instale as dependências:

```bash
mix deps.get
```

## Como executar

Execute a aplicação com:

```bash
mix run -e "AgendaCli.main([])"
```

Ao iniciar, o terminal mostrará o menu de comandos e abrirá o prompt:

```text
agenda:
```

Digite os comandos nesse prompt para gerenciar os contatos.

## Comandos disponíveis

### Adicionar contato

```text
add --name Bruno --company Unifor --phone 85912345678 --email bruno@gmail.com
```

### Listar contatos

```text
list
```

### Exibir um contato pelo ID

```text
show 1710000000000
```

Substitua `1710000000000` pelo ID real exibido na listagem.

### Editar contato

```text
edit 1710000000000 --name Carlos
```

Também é possível editar outros campos:

```text
edit 1710000000000 --company NovaEmpresa --phone 85999999999 --email novo@email.com
```

### Buscar contato

Busca por nome:

```text
search --name Bruno
```

Busca por telefone:

```text
search --phone 85912345678
```

Busca por e-mail:

```text
search --email bruno@gmail.com
```

### Remover contato

```text
del 1710000000000
```

### Sair da aplicação

```text
exit
```

## Estrutura do projeto

```text
lib/
  agenda_cli.ex           # Loop principal e interpretação dos comandos
  agenda_cli_contacts.ex  # Regras para criar, editar, buscar e remover contatos
  agenda_cli_store.ex     # Leitura e escrita dos contatos em JSON
contacts.json             # Arquivo onde os contatos são armazenados
mix.exs                   # Configuração do projeto Elixir
```

## Como executar os testes

```bash
mix test
```

## Observações

- O ID do contato é gerado automaticamente com base no horário do sistema.
- O arquivo `contacts.json` é criado ou atualizado sempre que contatos são
  adicionados, editados ou removidos.
- Para encerrar a aplicação corretamente, use o comando `exit`.
