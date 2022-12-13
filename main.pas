{$mode objFPC}
program doubles_program;
uses sysutils;


type 


    exception = class
    end;
    

    ListEnumerator = class;
    
    
    List = class
        public
            head:    ^item;
            tail:    ^item;
            length:    integer;
            constructor create;
            destructor destroy; override;
            function isEmpty:boolean;
            procedure append(n: integer);
            function pop(i: integer): integer;
            function ToString: ansistring; override;
            function GetEnumerator:ListEnumerator;
    end;
    
    
    item = record
        datum: integer;
        next:    ^item;
    end;


    pitem = ^item;
    

    ListEnumerator = class
        private
            marker: pitem;
        public
            constructor create(var A: List);
            function getCurrent: pitem;
            function moveNext: boolean;
            property current: pitem read getCurrent;
    end;
    



var 
    A: List;
    i, N, x: integer;




constructor List.create;
begin
    self.head := nil;
    self.tail := nil;
    self.length := 0;
end;


destructor List.destroy;
var i: integer;
begin
    for i := 1 to length do
        pop(1)
    ;
    inherited
end;


function List.isEmpty: boolean;
begin
    if self.head = nil then
        result := TRUE
    else
        result := FALSE
end;


procedure List.append(n: integer);
var p: ^item;
begin
    new(p);
    if self.isEmpty then
        self.head := p
    else
        self.tail^.next := p
    ;
    self.length := self.length + 1;
    self.tail := p;
    p^.datum := n;
    p^.next := nil;
end;


function List.pop(i: integer): integer;
var previous, current: ^item;
    new_head, new_next: ^item;
    j: integer;
    iterator: ListEnumerator;
begin
    if i > length then
        raise exception.create
    else if i = 1 then begin
        result := head^.datum;
        new_head := head^.next;
        dispose(head);
        head := new_head;
    end
    else begin
        iterator := getEnumerator();
        current := iterator.getCurrent();
        for j := 2 to i do begin
            previous := current;
            current := iterator.getCurrent()
        end;
        result := current^.datum;
        new_next := current^.next;
        dispose(previous^.next);
        previous^.next := new_next;
        {writeln('I''m from pop');
        writeln(previous^.next=nil)}
    end;
    if i = length then
        tail := previous
    ;
    length := length - 1;
end;


function List.ToString: ansistring;
var x:    pitem;
    s:    ansistring;
begin
    s := '';
    for x in self do
        s := s + IntToStr(x^.datum) + ' '
    ;
    result := s
end;


function List.GetEnumerator:ListEnumerator;
begin
    result := ListEnumerator.create(self)
end;




constructor ListEnumerator.create(var A: List);
begin
    if A.isEmpty then
        marker := nil
    else
        marker := A.head
end;


function ListEnumerator.moveNext: boolean;
begin
    if marker = nil then
        result := FALSE
    else
        result := TRUE
end;


function ListEnumerator.getCurrent: pitem;
var x: item;
begin
    x := marker^;
    result := marker;
    marker := x.next;
    {writeln('I''m from iterator');
    writeln(x.datum);
    writeln(marker = nil)}
end;




function doubles(var A: List): boolean;
var first, second: pitem;
    counter: integer;
begin
    result := FALSE;
    for first in A do begin
        counter := 0;
        for second in A do
            if first^.datum = second^.datum then
                counter := counter + 1
        ;
        if counter >= 2 then begin
            result := TRUE;
            break
        end
    end
end;




begin
    readln(N);
    A := List.create;
    for i := 1 to N do begin
        read(x);
        A.append(x);
    end;
    if doubles(A) then
        writeln('YES')
    else
        writeln('NO')
    ;
    A.destroy
end.