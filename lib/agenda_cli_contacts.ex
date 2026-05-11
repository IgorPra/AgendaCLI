defmodule AgendaCliContacts do

  defp new_id, do: :os.system_time(:millisecond)

  def add(contacts, name, company, phone, email) do
    new_contact = %{
      id: new_id(),
      name: name,
      company: company,
      phone: phone,
      email: email
    }
    contacts ++ [new_contact]
  end

  def delete(contacts, id) do
    Enum.reject(contacts, fn c -> c.id == id end)
  end

  def edit(contacts, id, new_data) do
    Enum.map(contacts, fn c ->
      if c.id == id do
        Map.merge(c, new_data)
      else
        c
      end
    end)
  end

  def list(contacts) do
    if Enum.empty?(contacts) do
      IO.puts("\n     (nenhum contato cadastrado)")
    else
      IO.puts("\n--- Lista de Contatos ---")
      Enum.each(contacts, fn c ->
        IO.puts("ID: #{c.id} | Nome: #{c.name} | Empresa: #{c.company}")
        IO.puts("Tel: #{c.phone} | Email: #{c.email}")
        IO.puts("-----------------------")
      end)
    end
  end

  def show(contacts, id) do
    case Enum.find(contacts, fn c -> c.id == id end) do
      nil -> IO.puts("Contato com ID #{id} não encontrado.")
      c ->
        IO.puts("\nID: #{c.id}\nNome: #{c.name}\nEmpresa: #{c.company}\nFone: #{c.phone}\nEmail: #{c.email}\n")
    end
  end

  def search(contacts, {field, value}) do
    term = String.downcase(value)
    results = Enum.filter(contacts, fn c ->
      c |> Map.get(field) |> String.downcase() |> String.contains?(term)
    end)
    list(results)
  end

  def parse_search(rest) do
    {options, _, _} = OptionParser.parse(String.split(rest),
      switches: [name: :string, phone: :string, email: :string])
    List.first(options)
  end

  def parse_edit(rest) do
    parts = String.split(rest, " ", parts: 2)
    case parts do
      [id, flags] ->
        {options, _, _} = OptionParser.parse(String.split(flags),
          switches: [name: :string, company: :string, phone: :string, email: :string])
        {id, Enum.into(options, %{})}
      _ -> nil
    end
  end

  def exit do
    IO.puts("Saindo...")
    exit(:normal)
  end

end
