{$mode objFPC}
program doubles_program;


type 
    List = class(TObject, IEnumerable)
        public
            head:    ^item;
            tail:    ^item;
            length:    integer;
            constructor create;
            destructor delete;
            function isEmpty:boolean;
            procedure append(n: integer);
            {Недостающие реализации стандартных методов}
            {Источник: https://forum.lazarus.freepascal.org/index.php?topic=42460.0}
            function QueryInterface(constref IID: TGuid; out Obj):LongInt; CDecl;
            function _AddRef:LongInt; CDecl;
            function _Release:LongInt; CDecl;
            {Реализация GetEnumerator}
            function GetEnumerator:IEnumerator;
    end;
    item = record
        datum: integer;
        next:    ^item
    end;


var 
    A:     List;


constructor List.create;
begin
    self.head := nil;
    self.tail := nil;
    self.length := 0;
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


function List.QueryInterface(constref IID: TGuid; out Obj):LongInt; CDecl;
begin
    if GetInterface(IID, Obj) then
        result := 0
    else
        result := E_NOINTERFACE
end;


function List._AddRef:LongInt;CDecl;
begin
    result := -1
end;


function List._Release:LongInt;CDecl;
begin
    result := -1
end;





begin
    
end.