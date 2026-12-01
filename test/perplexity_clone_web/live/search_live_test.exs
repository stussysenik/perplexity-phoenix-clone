defmodule PerplexityCloneWeb.SearchLiveTest do
  use PerplexityCloneWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  test "renders search form", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")
    assert has_element?(view, "form#search-form")
    assert has_element?(view, "input[name='q']")
  end

  test "submitting query shows sources and answer", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    view
    |> form("#search-form", q: "what is elixir")
    |> render_submit()

    Enum.each(1..10, fn _ ->
      send(view.pid, :stream_next_chunk)
      :timer.sleep(10)
    end)

    html = render(view)
    assert html =~ "Elixir Programming Language"
    assert html =~ "Sources"
    assert html =~ "Looking into"
    assert html =~ "mock answer"
  end

  test "empty query shows validation", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    html =
      view
      |> form("#search-form", q: "  ")
      |> render_submit()

    assert html =~ "Ask something"
  end
end
