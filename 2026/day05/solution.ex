defmodule Solution do
  def part1() do
    btns = input()

    Enum.map(1..3, &perm(btns, &1))
    |> Enum.concat()
    |> Enum.map(fn btns ->
      Enum.reduce(btns, 0, fn f, acc -> f.(acc) end)
    end)
    |> Enum.uniq()
    |> Enum.sum()
  end

  def part2() do
    q = :queue.new()

    :queue.in(0, q)
    |> bfs(%MapSet{}, input())
    |> Enum.sum()
  end

  def bfs(q, st, buttons) do
    case :queue.out(q) do
      {:empty, _} ->
        st

      {{_, n}, q} ->
        if n in st do
          bfs(q, st, buttons)
        else
          st = MapSet.put(st, n)

          buttons
          |> Enum.reduce(q, fn f, q ->
            m = f.(n)

            if m < 10000, do: :queue.in(m, q), else: q
          end)
          |> bfs(st, buttons)
        end
    end
  end

  def perm(_, 0), do: [[]]
  def perm([], _), do: []

  def perm(list, n) do
    for h <- list, l <- perm(list, n - 1), do: [h | l]
  end

  def input() do
    File.read!("./input.txt")
    |> String.trim()
    |> String.split()
    |> Enum.map(fn s ->
      s = String.replace(s, ["[", "]"], "")
      t = Regex.scan(~r/(\d)/, s) |> Enum.map(&hd/1) |> Enum.map(&String.to_integer/1)

      cond do
        s == "oct" ->
          fn x -> Integer.to_string(x, 8) |> String.to_integer() end

        s == "bksp" ->
          fn x -> div(x, 10) end

        String.starts_with?(s, "/") ->
          fn x -> div(x, hd(t)) end

        String.starts_with?(s, "*") ->
          fn x -> x * hd(t) end

        String.contains?(s, "->") ->
          [a, b] = t
          fn x -> String.replace("#{x}", "#{a}", "#{b}") |> String.to_integer() end

        true ->
          fn x -> x * 10 + hd(t) end
      end
    end)
  end
end
