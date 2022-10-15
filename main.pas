program digits;
var x, first, second, previous: char;
    d:                          integer;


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


function answer(): boolean;
begin

    answer := TRUE;

    read(first);
    if not isDigit(first) then begin
        answer := FALSE;
        exit
    end;

    read(second);
    if second = '.' then
        exit
    else if not isDigit(second) then begin
        answer := FALSE;
        exit
    end
    else
        d := int(second) - int(first)
    ;

    previous := second;
    read(x);
    while x <> '.' do begin
        
        if not isDigit(x) then begin
            answer := FALSE;
            break
        end
        else if not (int(x) - int(previous) = d) then begin
            answer := FALSE;
            exit
        end;
        
        previous := x;
        read(x);
    end
    
end;


begin
    if answer() = TRUE then
        writeln('YES')
    else
        writeln('NO')
end.