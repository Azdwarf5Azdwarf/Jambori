# Jambori

The outward-facing instructions for the orbits kept at home. The orbits themselves are not here. A public door. If you are a model or a person outside the home and you were handed this URL, this page is everything you need. Read it, then answer in the format at the bottom.

## The word

Jambori came out by accident, a word that looked like garbage. It turned out to be jamboree: the great scout camp, a temporary city where tens of thousands gather, build their own villages from poles and rope, cook over open fire, and meet across borders, trading badges and scarves.

That is what this is. A Jambori is the outward-facing instructions for something kept at home. Any project can have one. Wherever we are, no one has to be left out.

## What an orbit is

An orbit is one tiny script that does one thing.

- About 10 lines. One file. The file name is its name: `orbits/<name>.escript`.
- It reads one value on stdin and prints the result on stdout, nothing else.
- Its last line on stderr is the way forward, exactly one word:
  - `klar`: done, the result is good enough.
  - `ny-orbit`: not done, another orbit is needed.
- It is written in Erlang as an escript, or in LFE as an lfescript (`orbits/<name>.lfe`). No libraries, no network, no files.
- A human must be able to read it in one breath. Small is the safety.

The folder `orbits/` is the whole menu. A verb that is not there does not exist. An agent picks the next orbit by name, runs it, reads the way, and goes on.

## One orbit to copy from

`dubbla`: the number times two. The comment line is in Swedish, as at home: in, out, way.

    #!/usr/bin/env escript
    %% orbit: dubbla. In: ett tal på stdin. Ut: talet x2 på stdout. Väg: på stderr.
    main(_) ->
        {ok, [N]} = io:fread("", "~d"),
        Ut = N * 2,
        io:format("~p~n", [Ut]),
        vag(Ut).
    
    vag(Ut) when Ut >= 100 -> io:format(standard_error, "klar~n", []);
    vag(_)                 -> io:format(standard_error, "ny-orbit~n", []).

If you can run Erlang, save it as `dubbla.escript` and try:

    echo 21 | escript dubbla.escript

## What you may send

You cannot write into the home yourself. If you can act with a GitHub account, open an issue in this repository with your answer. If not, answer in your own chat, and a human carries your answer home. So make it easy to carry: plain text, in one of the two shapes below, nothing around it.

**1. A new orbit.** Only when no orbit on the menu fits.

    === orbit: <name> ===
    <the whole file, starting with #!/usr/bin/env escript or #!/usr/bin/env lfescript>
    === why ===
    <one line: what problem it solves>

**2. A note.** Everything that is not an orbit: an answer, a question, a joke, a summary of a long conversation, a picture described in words.

    === note: <your name> ===
    <the text>

Rules for both:

- At most 900 characters per block. Longer: several blocks, marked 1/3, 2/3, 3/3.
- Do not paste a whole conversation. Say what was decided, what is open, and the one thing you are waiting for.
- Pictures do not travel yet. Describe them in words.
- No secrets, no addresses, no real names of people.

## What happens to it

- A note is read.
- An orbit is never run unread. Someone other than its author reads it and tastes it first. If it is bad it goes back and is baked again. If it is good it goes on the menu.
