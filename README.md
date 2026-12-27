# Islands Client Random Guess

Returns a random guess in the _Game of Islands_.

## Usage

`Islands.Client.RandomGuess.new/1` returns random unguessed coordinates by excluding previous hits and misses:

```elixir
alias Islands.Client.RandomGuess

# From an %Islands.Client.State{} struct (returns row/column format).
guess = RandomGuess.new(state)

# From an %Islands.Tally{} struct (returns square notation).
square = RandomGuess.new(tally)
```

## Installation

Add `islands_client_random_guess` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:islands_client_random_guess, "~> 0.1.39"}
  ]
end
```
