program sumlength;
var x:            char;
    sum, counter: integer;


function int(a: char): integer;
begin
    int := ord(a) - ord('0')
end;


function isDigit(a: char): boolean;
begin
    if (int(a) <= 9) and (int(a) >= 0) then
        isDigit := TRUE
    else
        isDigit := FALSE
end;


begin
    sum := 0;
    counter := -1;
    repeat
        read(x);
        if isDigit(x) then
            sum := sum + int(x)
        ;
        counter := counter + 1
    until x = '.';

    if sum = counter then
        writeln('YES')
    else
        writeln('NO')
end.