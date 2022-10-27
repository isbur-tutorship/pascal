{$mode objfpc}
program doubles;
const SIZE_OF_STRING = 255;
var met_symbols:  string;
    x:            char;
    i, N:         integer;


operator in (x: char; A: string): boolean;
var i: integer;
begin
    for i := 1 to SIZE_OF_STRING do begin
        result := x = A[i];
        if result then
            break
    end
end;


begin
    met_symbols := '';
    read(N);
    for i := 1 to N do begin
        read(x);
        if not (x in met_symbols) then begin
            write(x);
            met_symbols[Length(met_symbols)+1] := x;
            writeln(met_symbols)
        end
    end
end.