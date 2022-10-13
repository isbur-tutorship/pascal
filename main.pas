program sign;
var window:    record
var a, b, c: char;
begin
    for a := '1' to '9' do begin
        for b := '0' to '9' do begin
            for c := '0' to '9' do begin
                if (a <> b) and (a <> c) and (b <> c) then
                    writeln(a + b + c)
            end
        end
    end
end.