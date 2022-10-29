{$mode objfpc}
program doubles;
const SIZE_OF_STRING = 255;
var met_symbols:  string;
    x:            char;
    i, N:         integer;


operator in (x: char; A: string): boolean;
var i: integer;
begin
    result := Pos(x, A) > 0
{
    for i := 1 to SIZE_OF_STRING do begin
        result := x = A[i];
        if result then
            break
    end
}
end;


begin
    met_symbols := '';
    readln(N);
    for i := 1 to N do begin
        read(x);
        if not (x in met_symbols) then begin
            met_symbols := met_symbols + x
        end
    end;
    writeln(met_symbols)
end.