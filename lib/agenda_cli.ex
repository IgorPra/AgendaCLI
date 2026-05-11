defmodule AgendaCli do

  def main(_args) do
    IO.puts("""
    Agenda CLI
    -------------------------
    add --name Bruno --company Unifor --phone 85912345678 --email bruno@gmail.com
    edit <id> --campo valor
    del <id>
    show <id>
    search --campo valor
    list
    exit
    """)

    contacts = AgendaCliStore.load()
    loop(contacts)
  end

  def loop(contacts) do
    input = IO.gets("agenda: ") |> String.trim()

    case parse(input) do
      {:add, params} ->
        updated = AgendaCliContacts.add(
          contacts,
          params[:name],
          params[:company],
          params[:phone],
          params[:email]
        )
        AgendaCliStore.save(updated)
        IO.puts("Contato adicionado.")
        loop(updated)

      {:edit, id, changes} ->
        updated = AgendaCliContacts.edit(contacts, id, changes)
        AgendaCliStore.save(updated)
        loop(updated)

      {:del, id} ->
        updated = AgendaCliContacts.delete(contacts, id)
        AgendaCliStore.save(updated)
        IO.puts("Contato removido.")
        loop(updated)

      {:show, id} ->
        AgendaCliContacts.show(contacts, id)
        loop(contacts)

      {:search, query} ->
        AgendaCliContacts.search(contacts, query)
        loop(contacts)

      :list ->
        AgendaCliContacts.list(contacts)
        loop(contacts)

      :exit ->
        AgendaCliContacts.exit()

      :unknown ->
        IO.puts("Comando inválido.")
        loop(contacts)
    end
  end


  defp parse("add " <> rest) do
    {opts, _, _} = OptionParser.parse(String.split(rest),
      switches: [name: :string, company: :string, phone: :string, email: :string])
    {:add, Enum.into(opts, %{})}
  end

  defp parse("edit " <> rest) do
    case AgendaCliContacts.parse_edit(rest) do
      {id, changes} -> {:edit, parse_id(id), changes}
      _ -> :unknown
    end
  end

  defp parse("del " <> id), do: {:del, parse_id(id)}

  defp parse("show " <> id), do: {:show, parse_id(id)}

  defp parse("search " <> rest) do
    case AgendaCliContacts.parse_search(rest) do
      {field, value} -> {:search, {field, value}}
      _ -> :unknown
    end
  end

  defp parse("list"), do: :list
  defp parse("exit"), do: :exit
  defp parse_id(str) do
    str |> String.trim() |> String.to_integer()
  end
  defp parse(_), do: :unknown

end
