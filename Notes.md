# Elixir Crash Course Notes

**Video**: [Elixir Crash Course](https://www.youtube.com/watch?v=-lgtb-YSUWE)

## Why Elixir?

- Designed for **scalable** and **resilient** applications
- Functional programming language
- Built-in fault tolerance - can reset parts of system and keep running
- **Phoenix framework** (for web development) is the most admired web framework according to 2023 Stack Overflow survey
- Elixir is one of the top paying programming languages
- Strong, enthusiastic community
- Built on the Erlang VM (BEAM)

## Installation

If you're running this repo on devcontainers, Elixir is already installed.

### Linux (Ubuntu/Debian)
```bash
sudo apt-get update
sudo apt-get install -y elixir
```

### Mac (using Homebrew)
```bash
brew install elixir
```

### Windows
- Download from [elixir-lang.org](https://elixir-lang.org)
- Run the Erlang installer

### Verify Installation
```bash
iex  # Interactive Elixir environment
```

## Three Ways to Run Elixir

### 1. Interactive Elixir (IEX)
```bash
iex
> "hello" <> "world"  # String concatenation
> Ctrl+C twice to exit
```

### 2. Single File
```elixir
# intro.exs
IO.puts("Hello world from Elixir")
```
```bash
elixir intro.exs
```

### 3. Mix Project (Recommended)
```bash
mix new example
cd example
mix compile
mix run
```

## Project Structure
Use `mix new <project_name>` to create a new project.
```
example/
├── lib/
│   └── example.ex       # Main code
├── test/                # Tests
├── mix.exs             # Project config & dependencies
├── .formatter.exs      # Code formatter config
├── README.md
└── _build/             # Build artifacts & dependencies
```

## File Extensions

- `.ex` - Compiled Elixir code
- `.exs` - Interpreted Elixir scripts

## Mix Build Tool

Mix is Elixir's build tool for:
- Creating new projects: `mix new project_name`
- Compiling: `mix compile`
- Running code: `mix run`
- Running tests: `mix test`
- Managing dependencies: `mix deps.get`

## Running Your Application

### Setting up Application Entry Point

**In mix.exs:**
```elixir
def application do
  [
    extra_applications: [:logger],
    mod: {Example, []}  # Entry point
  ]
end
```

**In lib/example.ex:**
```elixir
defmodule Example do
  use Application

  def start(_type, _args) do
    # Your code here
    Example.main()

    # Required supervisor setup
    Supervisor.start_link([], strategy: :one_for_one)
  end

  def main do
    IO.puts("Hello world")
  end
end
```

**Key Points:**
- Code at module level executes at **compile time**, not runtime
- Use `start/2` function as entry point
- Underscore prefix (`_args`) means parameter is unused
- Supervisor is required for application structure (enables fault tolerance)

## Dependencies (Hex Package Manager)

### Installing Hex
```bash
mix local.hex
```

### Adding Dependencies

**In mix.exs:**
```elixir
defp deps do
  [
    {:uuid, "~> 1.1"}
  ]
end
```

```bash
mix deps.get  # Install dependencies
```

**Using in code:**
```elixir
alias UUID

UUID.uuid4()  # Generate unique ID
```

Search packages at [hex.pm](https://hex.pm)

## Basic Types

### Variables
```elixir
x = 5        # Binding
x = 10       # Rebinding (allowed)
IO.puts(x)
```

### Module Attributes (Constants)
```elixir
defmodule Example do
  @x 5  # Constant at module level

  def main do
    IO.puts(@x)
    # @x = 10  # Error - cannot rebind
  end
end
```

### Atoms vs Strings

**Atoms** - Constants where name = value:
```elixir
:hello
:gold
:"hello world"  # Multi-word atom
```

**Strings:**
```elixir
"hello"
"hello world"
```

**When to use which:**
- **Atoms**: Fixed, hardcoded values (like enum values)
- **Strings**: Dynamic data, user input
- Atoms are faster for comparisons (memory address check vs character-by-character)

### String Operations

**Concatenation:**
```elixir
"hello" <> " " <> "world"
```

**Interpolation:**
```elixir
name = "Caleb"
"Welcome to the lounge, #{name}"
```

**Escape Characters:**
```elixir
"This\nis\na\nmessage"  # Newlines
"Use a \t tab"          # Tab
"Show \#{code}"         # Escape interpolation
```

**Unicode Code Points:**
```elixir
?a  # Returns 97 (ASCII/Unicode value)
?B  # Returns 66
```

### Numbers

**Integers vs Floats:**
```elixir
a = 10      # Integer
b = 3.0     # Float
a + b       # 13.0 (result is float if any operand is float)

# Underscores for readability
big_num = 1_000_000
```

**Division:**
```elixir
10 / 5      # 2.0 (always returns float)
div(10, 3)  # 3 (integer division)
rem(10, 3)  # 1 (remainder)
```

**Comparison:**
```elixir
x == y   # Less strict
x === y  # More strict (similar to JavaScript)
```

**Floating Point Precision Issues:**
```elixir
# Floats are 64-bit (like double in other languages)
# Be cautious with precision
:io.format("~.20f\n", [0.1])  # Shows precision issues

# Tip: Use integers for money (cents instead of dollars)
```

**Number Functions:**
```elixir
Float.ceil(0.5)              # 1.0
Float.ceil(0.5, 1)           # 0.5 (1 decimal place)
Integer.gcd(25, 10)          # 5
Integer.parse("123")         # {123, ""}
```

## Compound Types

### Date and Time

```elixir
# Time
time = Time.new!(16, 30, 0, 0)

# Date
date = Date.new!(2025, 1, 1)

# DateTime
date_time = DateTime.new!(date, time, "Etc/UTC")

# Access properties
date_time.year    # 2025
date_time.month   # 1

# Current time
DateTime.utc_now()

# Calculate difference
diff = DateTime.diff(future_time, DateTime.utc_now())  # In seconds

# Convert seconds to days
days = div(diff, 86_400)
remaining = rem(diff, 86_400)
hours = div(remaining, 3_600)
```

### Tuples

**Fixed-size collections:**
```elixir
# Creating tuples
memberships = {:bronze, :silver, :gold}
prices = {5, 10, 15}
user = {"Caleb", :gold}

# Accessing elements
elem(memberships, 0)  # :bronze

# Adding elements (returns new tuple)
tuple = Tuple.append(memberships, :platinum)

# Tuple functions
Tuple.sum(prices)           # 30
tuple_size(prices)          # 3

# Destructuring
{name, status} = user
IO.puts("#{name} has #{status}")
```

### Lists

**Dynamic collections:**
```elixir
# Creating lists
users = [
  {"Caleb", :gold},
  {"Kayla", :gold},
  {"Carrie", :silver}
]

# Prepending (fast)
new_list = [5 | users]

# Appending (slower)
new_list = users ++ [125, 150]

# Iterating
Enum.each(users, fn {name, membership} ->
  IO.puts("#{name} has a #{membership} membership")
end)

# Common operations
Enum.random([:gold, :silver, :bronze])
Enum.sum([1, 2, 3])
Enum.count([1, 2, 3])
```

### Maps (Key-Value Pairs)

```elixir
# Creating maps
memberships = %{
  gold: :gold,
  silver: :silver,
  bronze: :bronze,
  none: :none
}

prices = %{
  gold: 25,
  silver: 20,
  bronze: 15,
  none: 0
}

# Accessing values
memberships.gold          # :gold
memberships[:gold]        # :gold
prices[:silver]           # 20
```

### Structs (Custom Types)

**Defining structs:**
```elixir
defmodule Membership do
  defstruct [:type, :price]
end

defmodule User do
  defstruct [:name, :membership]
end
```

**Creating instances:**
```elixir
gold_membership = %Membership{
  type: :gold,
  price: 25
}

user = %User{
  name: "Caleb",
  membership: gold_membership
}

# Accessing properties
user.name                    # "Caleb"
user.membership.price        # 25
```

**Pattern matching with structs:**
```elixir
Enum.each(users, fn %User{name: name, membership: membership} ->
  IO.puts("#{name} has #{membership.type} paying #{membership.price}")
end)
```

## Control Flow

### If/Else

```elixir
status = :gold

if status === :gold do
  IO.puts("Welcome to the fancy lounge")
else
  IO.puts("Get lost")
end
```

### Case

```elixir
status = Enum.random([:gold, :silver, :bronze, :not_a_member])

case status do
  :gold ->
    IO.puts("Welcome to the fancy lounge #{name}")
  :not_a_member ->
    IO.puts("Get subscribed")
  _ ->  # Default case
    IO.puts("Get out bro")
end
```

**Case with pattern matching:**
```elixir
case Integer.parse(input) do
  {result, ""} ->
    IO.puts("Parse successful: #{result}")
  {result, _other} ->
    IO.puts("Partially successful: #{result}")
  :error ->
    IO.puts("Something went wrong")
end
```

## List Comprehensions

### Basic Iteration
```elixir
grades = [25, 50, 75, 100]

for n <- grades do
  IO.puts(n)
end
```

### Transforming Lists
```elixir
# Add 5 to each grade
new_grades = for n <- grades, do: n + 5
# [30, 55, 80, 105]
```

### Filtering
```elixir
# Get only even numbers
even = for n <- grades, rem(n, 2) == 0, do: n
# or
even = for n <- grades, Integer.is_even(n), do: n
```

### Combining Transform and Filter
```elixir
result = for n <- grades, Integer.is_even(n), do: n * 2
```

## Functions

### Defining Functions

```elixir
defmodule Example do
  # Public function
  def hello do
    :world
  end

  # Function with parameters
  def greet(name) do
    "Hello, #{name}"
  end

  # Private function
  defp private_helper do
    # only callable within module
  end
end
```

### Anonymous Functions

```elixir
# Defining anonymous function
multiply = fn a, b -> a * b end
multiply.(2, 3)  # 6

# Inline with Enum
Enum.each([1, 2, 3], fn num ->
  IO.puts(num)
end)
```

### Higher-Order Functions

Functions that take functions as arguments:

```elixir
numbers = ["1", "2", "3", "4", "5"]

# Using map with anonymous function
result = Enum.map(numbers, fn n -> String.to_integer(n) end)

# Using capture operator with existing function
result = Enum.map(numbers, &String.to_integer/1)
```

**Capture Operator (`&`):**
- Converts named functions to anonymous functions
- Must include arity (number of arguments)
- Example: `&String.to_integer/1`

### Common Higher-Order Functions

```elixir
# map - transform each element
Enum.map([1, 2, 3], fn x -> x * 2 end)  # [2, 4, 6]

# filter - keep elements matching condition
Enum.filter([1, 2, 3, 4], fn x -> rem(x, 2) == 0 end)  # [2, 4]

# reduce - accumulate to single value
Enum.reduce([1, 2, 3], 0, fn x, acc -> x + acc end)  # 6

# each - side effects only (returns :ok)
Enum.each([1, 2, 3], fn x -> IO.puts(x) end)
```

## Piping Operator (`|>`)

Chain function calls elegantly:

```elixir
# Without piping
String.trim(String.upcase("  hello  "))

# With piping
"  hello  "
|> String.upcase()
|> String.trim()

# More complex example
user_input
|> String.trim()
|> String.split(" ")
|> Enum.map(&String.to_integer/1)
```

## Pattern Matching

Pattern matching is fundamental in Elixir:

```elixir
# Variable binding
x = 5

# Tuple destructuring
{name, status} = {"Caleb", :gold}

# List destructuring
[first | rest] = [1, 2, 3, 4]  # first = 1, rest = [2, 3, 4]

# Map pattern matching
%{name: user_name} = %{name: "Caleb", age: 30}  # user_name = "Caleb"

# In function parameters
def process({:ok, result}), do: result
def process({:error, _}), do: "Error occurred"

# In case statements
case response do
  {:ok, data} -> data
  {:error, reason} -> reason
end
```

## Getting User Input

```elixir
# Basic input
guess = IO.gets("Guess a number between 0 and 10: ")

# Input with processing
guess = IO.gets("Guess a number: ")
|> String.trim()
|> String.to_integer()

# Using parse for safer conversion
case IO.gets("Enter number: ") |> String.trim() |> Integer.parse() do
  {num, _} -> num
  :error -> IO.puts("Invalid input")
end
```

## Example Projects

### Guessing Game

```elixir
defmodule GuessingGame do
  def play do
    correct = :rand.uniform(11) - 1  # 0-10

    guess = IO.gets("Guess a number between 0 and 10: ")
    |> String.trim()
    |> Integer.parse()

    case guess do
      {num, ""} when num == correct ->
        IO.puts("You win!")
      {_, ""} ->
        IO.puts("You lose!")
      :error ->
        IO.puts("Invalid input")
    end
  end
end
```

### Grade Calculator

```elixir
defmodule GradeCalculator do
  def get_numbers_from_user do
    IO.gets("Enter numbers separated by spaces: ")
    |> String.trim()
    |> String.split(" ")
    |> Enum.map(&String.to_integer/1)
  end

  def sum_and_average(numbers) do
    sum = Enum.sum(numbers)
    average = sum / Enum.count(numbers)
    {sum, average}
  end

  def print_numbers(numbers) do
    numbers
    |> Enum.join(" ")
    |> IO.puts()
  end

  def main do
    numbers = get_numbers_from_user()
    {sum, average} = sum_and_average(numbers)
    IO.puts("The sum is #{sum}, the average is #{average}")
  end
end
```

## Key Concepts

### Functional Programming
- Functions are first-class citizens
- Immutable data (can't modify variables, create new ones)
- Pure functions (same input → same output)
- Higher-order functions (functions that take/return functions)

### Arity
- Number after `/` indicates parameter count
- Example: `String.to_integer/1` means 1 parameter
- Same function name can have different arities (overloading)

### Erlang Interop
- Elixir runs on Erlang VM
- Can call Erlang functions with `:module_name`
- Example: `:rand.uniform(10)`

### Naming Conventions
- Variables/functions: `snake_case`
- Modules: `PascalCase`
- Atoms: `:lowercase` or `:snake_case`
- Unused variables: prefix with `_`

### Bang Functions (`!`)
- Functions ending with `!` raise exceptions on error
- Non-bang versions return `{:ok, result}` or `{:error, reason}`
- Example: `Date.new!` vs `Date.new`

## Best Practices

1. **Use atoms for fixed values**, strings for dynamic data
2. **Avoid floating point** for precise calculations (use integers)
3. **Pattern match** instead of multiple if/else statements
4. **Use pipe operator** for readable function chains
5. **Leverage list comprehensions** for data transformations
6. **Prefix unused variables** with underscore
7. **Use bang functions** carefully (they can crash your program)
8. **Take advantage of pattern matching** in function definitions

## VS Code Extensions

- **ElixirLS**: Language support, autocomplete, go-to-definition
- **Elixir Formatter**: Auto-format code with `mix format`

## Next Steps

- Learn **Elixir Phoenix** framework for web development
- Study **OTP** (Open Telecom Platform) for building fault-tolerant systems
- Explore **GenServer** for managing state and processes
- Learn about **Supervision trees** for fault tolerance
- Practice with real projects

## Resources

- Official site: [elixir-lang.org](https://elixir-lang.org)
- Package manager: [hex.pm](https://hex.pm)
- Documentation: [hexdocs.pm](https://hexdocs.pm)
- Phoenix framework: [phoenixframework.org](https://phoenixframework.org)

---

**Notes created from**: [Elixir Crash Course by Caleb Curry](https://www.youtube.com/watch?v=-lgtb-YSUWE)
