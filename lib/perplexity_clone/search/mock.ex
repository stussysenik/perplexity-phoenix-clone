defmodule PerplexityClone.Search.Mock do
  @moduledoc false

  def search(query) when is_binary(query) do
    q = String.downcase(query)

    base = [
      %{
        id: "1",
        title: "Elixir Programming Language",
        url: "https://elixir-lang.org",
        snippet:
          "Elixir is a dynamic, functional language for building scalable and maintainable applications."
      },
      %{
        id: "2",
        title: "Phoenix Framework Overview",
        url: "https://www.phoenixframework.org",
        snippet:
          "Phoenix is a web framework for Elixir that delivers high developer productivity and application performance."
      },
      %{
        id: "3",
        title: "LiveView Documentation",
        url: "https://hexdocs.pm/phoenix_live_view",
        snippet:
          "Phoenix LiveView enables rich, real-time user experiences with server-rendered HTML."
      }
    ]

    cond do
      String.contains?(q, "phoenix") or String.contains?(q, "liveview") ->
        Enum.take(base, 3)

      String.contains?(q, "elixir") ->
        Enum.take(base, 2)

      true ->
        [
          %{
            id: "1",
            title: "Search result for #{query}",
            url: "https://example.com/search?q=#{URI.encode(query)}",
            snippet: "Mock source summarizing key information related to #{query}."
          },
          %{
            id: "2",
            title: "Background on #{query}",
            url: "https://example.com/topics/#{URI.encode(query)}",
            snippet: "Additional mock context and references for #{query}."
          }
        ]
    end
  end
end
