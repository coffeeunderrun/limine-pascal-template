unit System;

interface

type
    DWord    = LongWord;
    Cardinal = LongWord;
    Integer  = LongInt;
    HResult  = LongInt;

    PByte  = ^Byte;
    PChar  = ^Char;
    PWord  = ^Word;
    PDWord = ^DWord;
    PQWord = ^QWord;

    PJmp_Buf = ^Jmp_Buf;
    Jmp_Buf = packed record
{$if defined(CPUX86_64)}
        rbx,rbp,r12,r13,r14,r15,rsp,rip: qword;
{$elseif defined(CPUAARCH64)}
        x19,x20,x21,x22,x23,x24,x25,x26,x27,x28,x29,x30,xsp: qword;
        d8,d9,d10,d11,d12,d13,d14,d15: qword;
{$elseif defined(CPULOONGARCH64)}
        ra,sp,x,fp,s0,s1,s2,s3,s4,s5,s6,s7,s8,
        fs0,fs1,fs2,fs3,fs4,fs5,fs6,fs7,fs8: qword;
{$elseif defined(CPURISCV64)}
        ra,x8,x9,x18,x19,x20,x21,x22,x23,x24,x25,x26,x27,x2: qword;
{$endif defined(CPUX86_64)}
    end;

    PExceptAddr = ^TExceptAddr;
    TExceptAddr = record
        buf: PJmp_Buf;
        next: PExceptAddr;
        frametype: LongInt;
    end;

    PGuid = ^TGuid;
    TGuid = packed record case Integer of
    1: (
        Data1: DWord;
        Data2: Word;
        Data3: Word;
        Data4: array [0..7] of Byte;
    );
    2: (
        D1: DWord;
        D2: Word;
        D3: Word;
        D4: array [0..7] of Byte;
    );
    3: (
        { uuid fields according to RFC4122 }
        time_low: DWord;
        time_mid: Word;
        time_hi_and_version: Word;
        clock_seq_hi_and_reserved: Byte;
        clock_seq_low: Byte;
        node: array [0..5] of Byte;
    );
    end;

    FileRec = record end;
    TextRec = record end;

{$push}
{$Z1}
    TTypeKind = (
        tkUnknown,
        tkInteger,
        tkChar,
        tkEnumeration,
        tkFloat,
        tkSet,
        tkMethod,
        tkSString,
        tkLString,
        tkAString,
        tkWString,
        tkVariant,
        tkArray,
        tkRecord,
        tkInterface,
        tkClass,
        tkObject,
        tkWChar,
        tkBool,
        tkInt64,
        tkQWord,
        tkDynArray,
        tkInterfaceRaw,
        tkProcVar,
        tkUString,
        tkUChar,
        tkHelper,
        tkFile,
        tkClassRef,
        tkPointer
    );
{$pop}

implementation

end.