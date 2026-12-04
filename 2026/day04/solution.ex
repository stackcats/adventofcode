defmodule Solution do
  def part1() do
    input()
    |> Enum.map(&find/1)
    |> Enum.sum()
  end

  def part2() do
    input() |> Enum.concat() |> find()
  end

  def find(s) do
    Enum.find(1..Enum.count(s), 0, fn i ->
      [x | xs] = Enum.chunk_every(s, i)
      !has_conflict(x, xs)
    end)
  end

  def has_conflict(pat, []), do: false

  def has_conflict(pat, [x | xs]) do
    lst = Enum.zip(pat, x)

    if Enum.all?(lst, fn {a, b} -> a == "?" or b == "?" or a == b end) do
      merge(lst) |> has_conflict(xs)
    else
      true
    end
  end

  def merge(lst) do
    Enum.map(lst, fn {a, b} ->
      cond do
        a == "?" -> b
        b == "?" -> a
        true -> a
      end
    end)
  end

  def input() do
    File.stream!("./input.txt")
    |> Stream.map(&String.trim/1)
    |> Stream.map(&String.graphemes/1)
    |> Enum.to_list()
  end
end
