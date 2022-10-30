program doubles;
const SIZE_OF_STRING = 255;
      MAX_N = 100;
      MY_MAXINT = 32001;
type row = array[1..MAX_N] of integer;
     matrix = array[1..MAX_N] of row;
var A:         matrix;
    B:         row;
    i, N, M:   integer;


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


function find (x: integer; var A: row; M: integer): boolean;
var i: integer;
begin
    for i := 1 to M do begin
        find := x = A[i];
        if find then
            break
    end
end;


function contains_equal_items (var A: row; M: integer): boolean;
var met_items:         row;
    met_items_length:  integer;
    i:                 integer;
begin
    met_items[1] := A[1];
    met_items_length := 1;
    contains_equal_items := FALSE;
    for i := 2 to M do begin
        contains_equal_items := find(A[i], met_items, met_items_length);
        if contains_equal_items then
            break
        else begin
            met_items_length := met_items_length + 1;
            met_items[met_items_length] := A[i]
        end
    end
end;


begin
    readln(N,M);
    for i := 1 to N do 
        my_readln(A[i], M)
    ;
    for i := 1 to N do
        B[i] := ord(contains_equal_items(A[i], M))
    ;
    my_writeln(B, N)
end.