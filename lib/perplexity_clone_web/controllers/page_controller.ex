defmodule PerplexityCloneWeb.PageController do
  use PerplexityCloneWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
