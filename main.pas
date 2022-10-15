program max3;
var x, a, b, c: integer;


begin
    a := 0;
    b := 0;
    c := 0;
    repeat
        read(x);
        if x > a then begin
            c := b;
            b := a;
            a := x
        end
        else if x > b then begin
            c := b;
            b := x
        end
        else if x > c then 
            c := x
    until x = 0;

    writeln(a, ' ', b, ' ', c)
end.