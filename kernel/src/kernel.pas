unit Kernel;

interface

implementation

uses Limine;

{$define LIMINE_REQUEST_FRAMEBUFFER}
{$I limine.inc}

procedure Halt;
begin
  while true do asm
{$if defined(CPUX86_64)}
    hlt
{$elseif defined(CPUAARCH64)}
    wfi
{$elseif defined(CPULOONGARCH64)}
    idle 0
{$elseif defined(CPURISCV64)}
    wfi
{$endif defined(CPUX86_64)}
  end;
end;

var
  I: Integer;
  Framebuffer: TLimineFramebufferRequest; external name '_limine_request_framebuffer';
  FramebufferPtr: PDWord;

procedure Main; public name 'kmain'; noreturn;
begin
  if not Limine.BaseRevisionSupported then Halt;

  if (Framebuffer.Response = nil) or
     (Framebuffer.Response^.FramebufferCount = 0) then Halt;

  with Framebuffer.Response^.Framebuffers^[0] do begin
    FramebufferPtr := PDWord(Address);

    for I := 0 to 100 do
        FramebufferPtr[I * (Pitch div 4) + I] := $FFFFFF;
  end;

  Halt;
end;

end.