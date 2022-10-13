program find;
var a:  record
            self: integer;
            index: integer
        end;
var N, x, i: integer;
begin
    readln(N, a.self);
    a.index := 0;
    for i := 1 to N do begin
        read(x);
        if x = a.self then begin
            a.index := i;
            break;
        end;
    end;
    writeln(a.index)
end.