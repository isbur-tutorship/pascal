{$mode objFPC}{$M+}
program split_program;
uses sysutils, typinfo;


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
    

    ListEnumeratorHidden = class
        private
            marker: pitem;
        public
            constructor create(var A: List);
            function getCurrent: pitem;
            function moveNext: boolean;
            property current: pitem read getCurrent;
    end;


    ListEnumerator = class(ListEnumeratorHidden)
        public
            function getCurrent: integer;
            property current: integer read getCurrent;
    end;




    minitest = class
        private
            A: List;
        public
            constructor Create;
            destructor Destroy; override;
            procedure AssertEqual(s: string; x, y: integer);
            {Test cases}
            procedure Pop_length;
            {procedure Insert_length;}
    end;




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
    iterator: ListEnumeratorHidden;
begin
    if (i > length) or (i < 1) then
        raise exception.create
    else if i = 1 then begin
        result := head^.datum;
        new_head := head^.next;
        dispose(head);
        head := new_head;
    end
    else begin
        iterator := ListEnumeratorHidden.create(self);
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
var x:    integer;
    s:    ansistring;
begin
    s := '';
    for x in self do
        s := s + IntToStr(x) + ' '
    ;
    result := s
end;


function List.GetEnumerator:ListEnumerator;
begin
    result := ListEnumerator.create(self)
end;




constructor ListEnumeratorHidden.create(var A: List);
begin
    if A.isEmpty then
        marker := nil
    else
        marker := A.head
end;


function ListEnumeratorHidden.moveNext: boolean;
begin
    if marker = nil then
        result := FALSE
    else
        result := TRUE
end;


function ListEnumeratorHidden.getCurrent: pitem;
var x: item;
begin
    x := marker^;
    result := marker;
    marker := x.next;
    {writeln('I''m from iterator');
    writeln(x.datum);
    writeln(marker = nil)}
end;




function ListEnumerator.getCurrent: integer;
begin
    result := marker^.datum;
    marker := marker^.next
end;




constructor minitest.Create;
begin
    A := List.Create
end;


destructor minitest.Destroy;
begin
    A.Destroy;
    inherited
end;


procedure minitest.AssertEqual(s: string; x, y: integer);
begin
    if x <> y then
        writeln(s, ' FAILED')
end;


procedure minitest.Pop_length;
begin
    A.append(1);
    A.pop(1);
    AssertEqual('pop.length', A.length, 0)
end;




procedure split(var L, L1, L2: List);
var item: integer;
begin
    for item in L do
        if item > 0 then
            L1.append(item)
        else
            L2.append(item)
end;


procedure main;
var 
    L, L1, L2: List;
    A: ^List;
    i, N, x: integer;
begin
    readln(N);
    for A in [@L, @L1, @L2] do
        A^ := List.create;
    for i := 1 to N do begin
        read(x);
        L.append(x);
    end;
    split(L, L1, L2);
    writeln('L1: ', L1.toString);
    writeln('L2: ', L2.toString);
    for A in [@L, @L1, @L2] do
        A^.destroy
end;


var A:minitest;


begin
    A := minitest.create;
    A.pop_length;
    {main}
end.