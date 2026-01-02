defmodule Example do
  use Application
  alias UUID

  def start(_type, _args) do
    # Your code here
    Example.main()

    # Required supervisor setup
    Supervisor.start_link([], strategy: :one_for_one)
  end

  def main do
    IO.puts("Hello world")
    IO.puts("Generated UUID: #{UUID.uuid4()}")
  end

end
