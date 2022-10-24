program letters;
var x:     char;
    counters: array['a'..'z'] of integer;
    i: char;


begin
    for i := 'a' to 'z' do
        counters[i] := 0
    ;
    repeat
        read(x);
        if x <> '.' then
            counters[x] := counters[x] + 1
    until x = '.';
    for i := 'a' to 'z' do
        if counters[i] = 1 then
            write(i, ' ')
end.