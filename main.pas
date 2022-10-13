program sign;
var window: record
                current: integer;
                previous: integer
            end;
    counter: integer;
begin
    read(window.previous);
    counter := 0;
    repeat
        read(window.current);
        if window.current * window.previous < 0 then
            counter := counter + 1;
        window.previous := window.current
    until window.current = 0;
    writeln(counter)
end.