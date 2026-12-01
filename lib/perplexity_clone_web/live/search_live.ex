defmodule PerplexityCloneWeb.SearchLive do
  use PerplexityCloneWeb, :live_view

  alias PerplexityClone.SearchService

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:query, "")
     |> assign(:answer, "")
     |> assign(:sources, [])
     |> assign(:loading, false)
     |> assign(:error, nil)
     |> assign(:pending_chunks, [])}
  end

  @impl true
  def handle_event("search", %{"q" => query}, socket) do
    case SearchService.search(query) do
      {:ok, %{query: query, sources: sources, answer_chunks: chunks}} ->
        Process.send_after(self(), :stream_next_chunk, 30)

        {:noreply,
         socket
         |> assign(:query, query)
         |> assign(:answer, "")
         |> assign(:sources, sources)
         |> assign(:loading, true)
         |> assign(:error, nil)
         |> assign(:pending_chunks, chunks)}

      {:error, :empty_query} ->
        {:noreply,
         socket
         |> assign(:loading, false)
         |> assign(:error, "Ask something to get started.")
         |> assign(:pending_chunks, [])}
    end
  end

  @impl true
  def handle_info(:stream_next_chunk, socket) do
    case socket.assigns.pending_chunks do
      [chunk | rest] ->
        if rest != [], do: Process.send_after(self(), :stream_next_chunk, 30)

        {:noreply,
         socket
         |> assign(:answer, socket.assigns.answer <> chunk)
         |> assign(:pending_chunks, rest)
         |> assign(:loading, rest != [])}

      [] ->
        {:noreply, assign(socket, :loading, false)}
    end
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div class="mx-auto max-w-4xl px-4 py-10 sm:px-6 lg:px-8">
        <div class="mb-10 text-center">
          <p class="text-sm font-semibold uppercase tracking-[0.2em] text-primary">
            Perplexity Clone
          </p>
          <h1 class="mt-3 text-4xl font-bold tracking-tight text-base-content sm:text-5xl">
            Ask anything.
          </h1>
          <p class="mt-3 text-base text-base-content/70">
            Mock search + streaming answer with cited sources.
          </p>
        </div>

        <form
          id="search-form"
          phx-submit="search"
          class="rounded-2xl border border-base-300 bg-base-100 p-3 shadow-sm"
        >
          <div class="flex flex-col gap-3 sm:flex-row">
            <input
              type="text"
              name="q"
              value={@query}
              placeholder="What is Phoenix LiveView?"
              class="input input-bordered w-full text-base"
              autofocus
            />
            <button type="submit" class="btn btn-primary sm:min-w-32" disabled={@loading}>
              {if @loading, do: "Searching...", else: "Search"}
            </button>
          </div>
          <p :if={@error} class="mt-3 text-sm text-error">{@error}</p>
        </form>

        <div
          :if={@loading and @answer == ""}
          class="mt-8 rounded-2xl border border-base-300 bg-base-100 p-6"
        >
          <p class="animate-pulse text-sm text-base-content/60">
            Searching sources and generating answer...
          </p>
        </div>

        <div :if={@answer != "" or @sources != []} class="mt-8 grid gap-6 lg:grid-cols-[1.5fr_1fr]">
          <section class="rounded-2xl border border-base-300 bg-base-100 p-6 shadow-sm">
            <div class="mb-4 flex items-center justify-between">
              <h2 class="text-lg font-semibold">Answer</h2>
              <span :if={@loading} class="text-xs uppercase tracking-wide text-primary">
                Streaming
              </span>
            </div>
            <p class="whitespace-pre-wrap leading-7 text-base-content/90">{@answer}</p>
          </section>

          <section class="rounded-2xl border border-base-300 bg-base-100 p-6 shadow-sm">
            <h2 class="mb-4 text-lg font-semibold">Sources</h2>
            <div class="space-y-4">
              <article :for={source <- @sources} class="rounded-xl border border-base-200 p-4">
                <p class="text-xs font-semibold text-primary">[{source.id}]</p>
                <a
                  href={source.url}
                  target="_blank"
                  rel="noreferrer"
                  class="mt-1 block font-medium text-base-content hover:text-primary"
                >
                  {source.title}
                </a>
                <p class="mt-2 text-sm leading-6 text-base-content/70">{source.snippet}</p>
                <p class="mt-2 truncate text-xs text-base-content/50">{source.url}</p>
              </article>
            </div>
          </section>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
