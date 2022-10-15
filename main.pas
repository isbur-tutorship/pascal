program prime;
var N, i:   integer;
    answer: boolean;
begin
    read(N);
    answer := TRUE;
    for i := 2 to round(sqrt(N)) do
        if N mod i = 0 then begin
            answer := FALSE;
            break
        end;
    if answer = TRUE then
        writeln('YES')
    else
        writeln('NO')
end.