program reverse;
var A: array[1..100] of real;
    t: real;
    i, N: integer;


begin
    readln(N);
    for i := 1 to N do
        read(A[i])
    ;
    for i := 1 to N div 2 do begin
        t := A[N-i+1];
        A[N-i+1] := A[i];
        A[i] := t
    end;
    for i := 1 to N do
        write(A[i], ' ')
end.