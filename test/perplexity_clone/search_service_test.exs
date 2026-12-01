defmodule PerplexityClone.SearchServiceTest do
  use ExUnit.Case, async: true

  alias PerplexityClone.SearchService

  test "search returns sources for query" do
    assert {:ok, %{sources: sources, answer_chunks: chunks}} =
             SearchService.search("what is elixir")

    assert length(sources) >= 2
    assert Enum.all?(sources, &(&1.id && &1.title && &1.url && &1.snippet))
    assert length(chunks) >= 2
    assert Enum.all?(chunks, &is_binary(&1))
  end

  test "search rejects empty query" do
    assert {:error, :empty_query} = SearchService.search("   ")
  end
end
