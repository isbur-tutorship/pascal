program rec_sym;
type pstring = packed array [1..1000] of char;
var s: pstring;
    i, j, N: integer;

function sym(s:pstring;i,j:integer):boolean;
begin
    sym := TRUE;
    if j - i <= 1 then
        exit
    ;
    if s[i]=s[j] then
        sym := sym(s, i+1, j-1)
    else
        sym := FALSE
end;


begin
    readln(N);
    for i := 1 to N do
        read(s[i])
    ;
    readln(i, j);
    if sym(s, i, j) then
        writeln('YES')
    else
        writeln('NO')
end.
    