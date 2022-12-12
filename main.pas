{$mode objFPC}
program doubles_program;
uses sysutils;


type 


    TCompleteTObject = class(TObject)
        public
            {Недостающие реализации стандартных методов}
            {Источник: https://forum.lazarus.freepascal.org/index.php?topic=42460.0}
            function QueryInterface(constref IID: TGuid; out Obj):LongInt; CDecl;
            function _AddRef:LongInt; CDecl;
            function _Release:LongInt; CDecl;
    end;

    
    List = class(TCompleteTObject, IEnumerable)
        public
            head:    ^item;
            tail:    ^item;
            length:    integer;
            constructor create;
            destructor delete;
            function isEmpty:boolean;
            procedure append(n: integer);
            function ToString: ansistring; override;
            {Реализация GetEnumerator}
            function GetEnumerator:IEnumerator;
    end;
    
    
    item = record
        datum: integer;
        next:    ^item;
    end;


     ListEnumerator = class(TCompleteTObject, IEnumerator)
        public
            constructor create(var A: List);
            function getCurrent: TObject;
            function moveNext: boolean;
            procedure reset;
            property current: TObject read getCurrent;
    end;
    

var 
    A:     List;


constructor List.create;
begin
    self.head := nil;
    self.tail := nil;
    self.length := 0;
end;


destructor List.delete;
begin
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


function List.ToString: ansistring;
var x:    item;
    s:    ansistring;
begin
    s := '';
    for x in self do
        s := s + IntToStr(x.datum) + ' '
end;


function TCompleteTObject.QueryInterface(constref IID: TGuid; out Obj):LongInt; CDecl;
begin
    if GetInterface(IID, Obj) then
        result := 0
    else
        result := E_NOINTERFACE
end;


function TCompleteTObject._AddRef:LongInt;CDecl;
begin
    result := -1
end;


function TCompleteTObject._Release:LongInt;CDecl;
begin
    result := -1
end;


function List.GetEnumerator:IEnumerator;
begin
    result := ListEnumerator.create
end;



begin
    A := List.create;
    A.append(3);
    writeln(A.ToString);
end.