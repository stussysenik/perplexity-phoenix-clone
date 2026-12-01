defmodule PerplexityCloneWeb.PageControllerTest do
  use PerplexityCloneWeb.ConnCase

  test "GET / renders search live", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "Ask anything"
  end
end
