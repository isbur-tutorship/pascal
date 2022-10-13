program max3;
var x, a, b, c, t: integer;


procedure x_is_first(x: integer; var a, b, c: integer);
begin
    c := b;
    b := a;
    a := x
end;


begin
    read(a);
    read(b);
    if b > a then begin
        t := a;
        a := b;
        b := t
    end;
    read(c);
    if c > a then 
        x_is_first(c, a, b, c);
    repeat
        read(x);
        if x > a then 
            x_is_first(x, a, b, c)
        else if x > b then begin
            c := b;
            b := x
        end
        else if x > c then 
            c := x
    until x = 0;

    writeln(a, ' ', b, ' ', c)
end.