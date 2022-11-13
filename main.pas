{$mode objFPC}
program maxmin;
uses SysUtils, TypInfo;
const MAX_N = 100;
type BinaryRelation = function(const a: real; const b: real): boolean;
    vector = record
                values: array[1..MAX_N] of real;
                length: integer
    end;
    vector_ptr = ^vector;
var A, B, C:   vector;
    D:         array[1..3] of vector_ptr;
    i, N:         integer;
    t:         real;


procedure my_readln(A: vector_ptr; M: integer);
var i: integer;
begin
    for i := 1 to M do
        read(A^.values[i])
    ;
    A^.length := M;
    readln()
end;


procedure my_writeln(const A: vector);
var i: integer;
begin
    for i := 1 to A.length do
        write(A.values[i], ' ')
    ;
    writeln()
end;


operator + (const A: vector; const B: vector) add: vector;
var i: integer;
begin
    if A.length <> B.length then
        raise Exception.Create('Lengths of vectors don''t match.')
    ;
    add.length := A.length;
    for i := 1 to A.length do
        add.values[i] := A.values[i] + B.values[i]
end;


function minimax(const A: vector; const OrderRelation: BinaryRelation): real;
var i: integer;
begin
    minimax := A.values[1];
    for i := 2 to A.length do
        if OrderRelation(A.values[i], minimax) then
            minimax := A.values[i]
    ;
end;


function lesser_than(const a: real; const b: real): boolean;
begin
    lesser_than := a < b
end;


function greater_than(const a: real; const b: real): boolean;
begin
    greater_than := a > b
end;


function max(const A: vector): real;
begin
    max := minimax(A, @greater_than)
end;


function min(const A: vector): real;
begin
    min := minimax(A, @lesser_than)
end;


begin

    D[1] := @A;
    D[2] := @B;
    D[3] := @C;

    readln(N);
    for i := 1 to 3 do
        my_readln(D[i], N)
    ;
    
    if min(A) >= max(B) then
        t := max(B + C) + min(C)
    else
        t := min(B) / max(A) + max(C) / min(B + C)
    ;
    writeln(t:20:5)
end.