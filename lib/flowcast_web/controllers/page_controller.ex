defmodule FlowcastWeb.PageController do
  use FlowcastWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
