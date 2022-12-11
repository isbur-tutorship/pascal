{$mode objFPC}
program doubles_program;


type 
    List = class(TObject, IEnumerable)
        private
        public
            constructor create;
            destructor delete;
            {Недостающие реализации стандартных методов}
            {Источник: https://forum.lazarus.freepascal.org/index.php?topic=42460.0}
            function QueryInterface(constref IID: TGuid; out Obj):LongInt; CDecl;
            function _AddRef:LongInt; CDecl;
            function _Release:LongInt; CDecl;
            {Реализация GetEnumerator}
            function GetEnumerator:IEnumerator;
    end;


var 
    A:     List;


function List.QueryInterface(constref IID: TGuid; out Obj):LongInt; CDecl;
begin
    if GetInterface(IID, Obj) then
        Result := 0
    else
        Result := E_NOINTERFACE
end;


function List._AddRef:LongInt;CDecl;
begin
    Result := -1
end;


function List._Release:LongInt;CDecl;
begin
    Result := -1
end;


constructor List.create;
begin
end;


begin
end.