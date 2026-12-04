defmodule Solution do
  def part1() do
    st = input()
    row = st |> Enum.max() |> elem(0)

    Enum.reduce(st, 0, fn {i, j}, acc ->
      Enum.count(1..row, fn k ->
        {i + k, j} in st and {i, j + k} in st and {i + k, j + k} in st
      end)
      |> Kernel.+(acc)
    end)
  end

  def part2() do
    input()
    |> Enum.sort()
    |> go(0)
  end

  def go([a | xs], ans) do
    if Enum.count(xs) < 3 do
      ans
    else
      {x1, y1} = a

      ct =
        for {x2, y2} <- xs, reduce: 0 do
          acc ->
            dx = x2 - x1
            dy = y2 - y1

            c = {x2 + dy, y2 - dx}
            d = {x1 + dy, y1 - dx}

            if c in xs and d in xs do
              acc + 1
            else
              acc
            end
        end

      go(xs, ans + ct)
    end
  end

  def input() do
    File.stream!("./input.txt")
    |> Stream.map(&String.trim/1)
    |> Stream.map(&String.graphemes/1)
    |> Enum.with_index()
    |> Enum.reduce(%MapSet{}, fn {row, i}, acc ->
      row
      |> Enum.with_index()
      |> Enum.reduce(acc, fn {c, j}, acc ->
        if c == "#" do
          MapSet.put(acc, {i, j})
        else
          acc
        end
      end)
    end)
  end
end
