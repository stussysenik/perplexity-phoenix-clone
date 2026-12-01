defmodule PerplexityClone.SearchService do
  @moduledoc false

  alias PerplexityClone.Answer.Mock, as: AnswerMock
  alias PerplexityClone.Search.Mock, as: SearchMock

  def search(query) when is_binary(query) do
    query = String.trim(query)

    if query == "" do
      {:error, :empty_query}
    else
      sources = SearchMock.search(query)
      answer_chunks = AnswerMock.stream(query, sources)
      {:ok, %{query: query, sources: sources, answer_chunks: answer_chunks}}
    end
  end
end
