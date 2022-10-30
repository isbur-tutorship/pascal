program quarter;
const MAX_N = 100;
type row = array[1..MAX_N] of integer;
     matrix = array[1..MAX_N] of row;
var A:         matrix;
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


procedure swap(var a: integer; var b: integer);
var t: integer;
begin
    t := a;
    a := b;
    b := t
end;


begin
    readln(N);
    for i := 1 to N do 
        my_readln(A[i], N)
    ;
    for i := 1 to N do
        for j := 1 to N do
            swap(A[i][j], A[N-j+1][i])
    ;
    for i := 1 to N do
        my_writeln(A[i], N)
end.