#!/usr/bin/env escript
%% orbit: dubbla. In: ett tal på stdin. Ut: talet x2 på stdout. Väg: på stderr.
main(_) ->
    {ok, [N]} = io:fread("", "~d"),
    Ut = N * 2,
    io:format("~p~n", [Ut]),
    vag(Ut).

vag(Ut) when Ut >= 100 -> io:format(standard_error, "klar~n", []);
vag(_)                 -> io:format(standard_error, "ny-orbit~n", []).
