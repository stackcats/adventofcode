defmodule Solution do
  def part1() do
    ["r" | input()]
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.map(&steps/1)
    |> IO.inspect()
    |> Enum.sum()
  end

  def steps([a, b]) do
    s = "roygbv" |> String.graphemes()
    n = Enum.count(s)

    if a == b do
      n
    else
      i = Enum.find_index(s, &(&1 == a))
      j = Enum.find_index(s, &(&1 == b))
      if i <= j, do: j - i, else: j + n - i
    end
  end

  def part2() do
    mp = input() |> Enum.frequencies()
    go("r", mp)
  end

  def go(_, mp) when mp == %{}, do: 0

  def go(curr, mp) do
    nxt = Map.keys(mp) |> Enum.max_by(fn k -> steps([curr, k]) end)
    steps([curr, nxt]) + (mp[nxt] - 1) * 6 + go(nxt, Map.delete(mp, nxt))
  end

  def input() do
    File.read!("./input.txt")
    |> String.trim()
    |> String.graphemes()
  end
end
