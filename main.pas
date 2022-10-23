{$mode objfpc}
program exmin;
type seq = array[1..100] of integer;
var first, second:     seq;
    i, min_i, N, M:    integer;


{FreePascal инициализирует массивы нулями}
operator in (x: integer; A: seq): boolean;
var i: integer;
begin
    for i := 1 to 100 do begin
        result := x = A[i];
        if result then
            break
    end
end;


begin
    readln(N, M);
    for i := 1 to N do
        read(first[i])
    ;
    for i := 1 to M do
        read(second[i])
    ;
    i := 0;
    repeat
        i := i+1
    until not (first[i] in second);
    min_i := i;

    for i := min_i + 1 to N do
        if not(first[i] in second) then
            if first[i] < first[min_i] then
                min_i := i
    ;
    writeln(first[min_i])
end.