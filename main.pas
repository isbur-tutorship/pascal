program summ;
var A: array[1..100] of integer;
    i, max_i, min_i, N, t: integer;
    sum: longint;


begin
    readln(N);
    for i := 1 to N do
        read(A[i])
    ;
    max_i := 1;
    min_i := 1;
    for i := 1 to N do begin
        if A[i] > A[max_i] then
            max_i := i
        ;
        if A[i] < A[min_i] then
            min_i := i
    end;
    if min_i > max_i then begin
        t := min_i;
        min_i := max_i;
        max_i := t;
    end;        
    sum := 0;
    for i := min_i to max_i do
        sum := sum + A[i]
    ;
    writeln(sum)
end.