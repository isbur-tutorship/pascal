program quarter;
const MAX_N = 100;
type row = array[1..MAX_N] of integer;
     matrix = array[1..MAX_N] of row;
var A, B:      matrix;
    i, j, N:   integer;


procedure my_readln(var A: row; M: integer);
var i: integer;
begin
    for i := 1 to M do
        read(A[i])
    ;
    readln()
end;


procedure my_writeln(var A: row; M: integer);
var i: integer;
begin
    for i := 1 to M do
        write(A[i], ' ')
    ;
    writeln()
end;


begin
    readln(N);
    for i := 1 to N do 
        my_readln(A[i], N)
    ;
    for i := 1 to N do
        for j := 1 to N do
            B[j][N-i+1] := A[i][j]
    ;
    for i := 1 to N do
        my_writeln(B[i], N)
end.