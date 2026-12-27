# ┌─────────────────────────────────────────────────────────────────┐
# │ Inspired by the course "Elixir for Programmers" by Dave Thomas. │
# └─────────────────────────────────────────────────────────────────┘
defmodule Islands.Client.RandomGuess do
  @moduledoc """
  Returns a random guess in the _Game of Islands_.

  ##### Inspired by the course [Elixir for Programmers](https://codestool.coding-gnome.com/courses/elixir-for-programmers) by Dave Thomas.
  """

  alias Islands.Client.State
  alias Islands.{Coord, Guesses, Tally}

  @col_range 1..10
  @row_range 1..10
  @board_set (for row <- @row_range, col <- @col_range, into: MapSet.new() do
                Coord.new!(row, col)
              end)

  @dialyzer {:no_opaque, new: 1}

  @doc """
  Returns an unguessed random coordinate from `client_state_or_tally`.

  Accepts either an `%Islands.Client.State{}` or an `%Islands.Tally{}` struct.
  """
  @spec new(State.t() | Tally.t()) :: String.t() | Coord.square()
  def new(client_state_or_tally)

  def new(%State{tally: %Tally{guesses: guesses}}),
    do: guesses |> random_coord() |> Coord.to_row_col()

  def new(%Tally{guesses: guesses}),
    do: guesses |> random_coord() |> Coord.to_square()

  ## Private functions

  @spec random_coord(Guesses.t()) :: Coord.t()
  defp random_coord(guesses) do
    @board_set
    |> MapSet.difference(guesses.hits)
    |> MapSet.difference(guesses.misses)
    |> Enum.random()
  end
end
