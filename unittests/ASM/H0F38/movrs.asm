%ifdef CONFIG
{
  "RegData": {
    "RAX": "0xfedcba98765432ef",
    "RBX": "0xfedcba987654cdef",
    "RCX": "0x0000000089abcdef",
    "RDX": "0x0123456789abcdef"
  },
  "HostFeatures": ["MOVRS"]
}
%endif

default rel
mov rsp, 0xe000_1000

mov rax, 0xFEDCBA9876543210
mov rbx, 0xFEDCBA9876543210
mov rcx, 0xFEDCBA9876543210
mov rdx, 0xFEDCBA9876543210

movrs al, [.data]
movrs bx, [.data]
movrs ecx, [.data]
movrs rdx, [.data]

hlt

.data:
dq 0x0123456789ABCDEF
