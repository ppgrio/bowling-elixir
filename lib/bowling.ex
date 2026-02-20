defmodule Bowling do
  def score([]), do: 0
  def score([[10,10,10]]), do: 30
  def score([[10 | _] | [[10, nil | _] = s | l]]) when l != [] do
    10+10+hd(hd(l))+score([s|l])
  end
  def score([[10|_]|others]) do
    [f,s|_] = hd(others)
    10 + f + s + score(others)
  end
  def score([[f,s|_]|others]) when f+s == 10, do: f + s + hd(hd(others)) + score(others)
  def score([[f,s|_]|others]), do: f + s + score(others)
end
