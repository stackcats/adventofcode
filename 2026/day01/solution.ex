defmodule Solution do
  def part1() do
    go()
  end

  def part2() do
    go(:asc)
  end

  def go(sorter \\ :desc) do
    input()
    |> Enum.frequencies()
    |> Map.to_list()
    |> Enum.sort_by(&elem(&1, 1), sorter)
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.product()
  end

  def input() do
    File.stream!("./input.txt")
    |> Stream.map(&String.trim/1)
    |> Stream.map(&String.to_integer/1)
  end
end
