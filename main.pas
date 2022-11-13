{$mode objFPC}
program trace;
uses SysUtils;
const MAX_N = 100;
type 
    vector = class
    private
        length: integer;
        raw_values: array[1..MAX_N] of real;
        function getItem(j: integer): real;
        procedure setItem(j: integer; value: real);
        procedure my_readln;
        procedure my_writeln;
        property values [j: integer] : real read getItem write setItem; Default;
    public
        constructor create(n: integer);
    end;

    row = vector;

    matrix = class
    private
        length:     integer;
        raw_rows: array[1..MAX_N] of row;
        function getRow(i: integer): row;
        procedure setRow(i: integer; value: row);
        procedure my_read;
        procedure my_write;
        function trace: real;
        property rows [i: integer] : row read getRow write setRow; Default;
    public
        constructor create(m, n: integer);
    end;
var 
    A:    array[1..2] of matrix;
    i, N:           integer;




constructor vector.create(n: integer);
var i: integer;
begin
    length := n;
    for i := 1 to n do
        raw_values[i] := 0
end;


function vector.getItem(j: integer): real;
begin
    getItem := raw_values[j]
end;


procedure vector.setItem(j: integer; value: real);
begin
    raw_values[j] := value
end;


procedure vector.my_readln;
var i: integer;
    x: real;
begin
    for i := 1 to length do begin
        read(x);
        raw_values[i] := x
    end;
    readln()
end;


procedure vector.my_writeln;
var i: integer;
begin
    for i := 1 to length do
        write(raw_values[i]:10:5, ' ')
    ;
    writeln()
end;




constructor matrix.create(m, n: integer);
var i: integer;
begin
    length := m;
    for i := 1 to m do
        raw_rows[i] := vector.create(n)
end;


function matrix.getRow(i: integer): row;
begin
    getRow := raw_rows[i]
end;


procedure matrix.setRow(i: integer; value: row);
begin
    raw_rows[i] := value
end;


procedure matrix.my_read;
var i: integer;
begin
    for i := 1 to length do
        raw_rows[i].my_readln
end;


procedure matrix.my_write;
var i: integer;
begin
    for i := 1 to length do
        raw_rows[i].my_writeln
end;


function matrix.trace: real;
var i: integer;
    s: real;
begin
    s := 0;
    for i := 1 to N do
        s := s + self[i][i]
    ;
    trace := s
end;


operator * (A: matrix; B: matrix) prod: matrix;
var i, j, k: integer;
    s:       real;
    C:       matrix;
begin
    C := matrix.create(A[1].length, B.length);
    for i := 1 to A.length do
        for j := 1 to A[1].length do begin
            s := 0;
            for k := 1 to A[1].length do begin
                s := s + A[i][k] * B[k][j];
                
            end;
            C[i][j] := s
        end
    ;
    prod := C
end;


begin
    readln(N);
    for i := 1 to 2 do begin
        A[i] := matrix.create(N, N);
        A[i].my_read
    end;

    
    if A[1].trace < A[2].trace then
        (A[1]*A[1]).my_write
    else
        (A[2]*A[2]).my_write
        
end.