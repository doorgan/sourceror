# ExFuzz requires Elixir 1.16+.
if Version.match?(System.version(), ">= 1.16.0") do
  defmodule Sourceror.FuzzTest do
    use ExUnit.Case, async: true
    use ExFuzz

    @seeds [
      ~S'IO.puts("hi") # A trailing comment.',
      ~S'''
      # A leading comment.
      IO.puts(:ok)
      ''',
      ~S'''
      if true do
        :ok
      else
        :error
      end
      ''',
      ~S'[1, 2, 3] |> Enum.map(&(&1 * 2))',
      ~S'%{a: 1, b: [2, 3]}',
      ~S'1..10//2',
      ~S'"value: #{1 + 2}"',
      ~S'~r/a+b/i',
      ~S'~c"charlist"',
      ~S'''
      @moduledoc """
      Docs.
      """
      ''',
      ~S'fn {a, b} -> a + b end',
      ~S'''
      case :value do
        {:ok, value} -> value
        _ -> nil
      end
      '''
    ]

    fuzz "parse_string/1 never crashes", code <- string(), seeds: @seeds do
      if not new_atoms?(code), do: Sourceror.parse_string(code)
    end

    fuzz "to_string/1 never crashes", code <- string(), seeds: @seeds do
      with false <- new_atoms?(code),
           {:ok, quoted} <- Sourceror.parse_string(code) do
        Sourceror.to_string(quoted)
      end
    end

    # Avoid filling the atom table with made-up names.
    defp new_atoms?(code) do
      opts = [
        existing_atoms_only: true,
        columns: true,
        token_metadata: true,
        emit_warnings: false
      ]

      match?({:error, {_, "unsafe atom does not exist: ", _}}, Code.string_to_quoted(code, opts))
    end
  end
end
