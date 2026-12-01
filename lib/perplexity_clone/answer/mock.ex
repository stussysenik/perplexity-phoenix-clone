defmodule PerplexityClone.Answer.Mock do
  @moduledoc false

  def stream(query, sources) when is_binary(query) and is_list(sources) do
    source_refs = Enum.map(sources, & &1.id)

    [
      "Looking into \"#{query}\" using #{length(sources)} sources. ",
      "Key points: #{summary(sources)}. ",
      "In short, #{direct_answer(query)}",
      citation_suffix(source_refs)
    ]
  end

  defp summary(sources) do
    sources
    |> Enum.map(& &1.title)
    |> Enum.join("; ")
  end

  defp direct_answer(query) do
    "the mock answer synthesizes available snippets to address #{query}."
  end

  defp citation_suffix([]), do: ""
  defp citation_suffix(ids), do: " [" <> Enum.join(ids, ",") <> "]"
end
