(* Automatically generated with pcode2coq
arch: amd64
file: libgmp.so.10.5.0
SHA256: 2d6d19962673262eba388911974a90de5b7ac14d4da32a1c9666264a4e0a71e3
function: __gmpn_add_nc
*)

Require Import Picinae.Picinae_amd64.
Require Import NArith.
Require Import Picinae.Picinae_numbers.
Require Import Lia.
Open Scope N.

Definition libgmp_so_10_5_0___gmpn_add_nc_amd64 : program := fun _ a => match a with

(* 0x001284e0: MOV EAX,ECX *)
(*    1213664: MOV EAX,ECX *)
| 0x1284e0 => Some (2,
	(* (register, 0x0, 4) COPY (register, 0x8, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RCX))) $;
	(* (register, 0x0, 8) INT_ZEXT (register, 0x0, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RAX)))
)

(* 0x001284e2: SHR RCX,0x2 *)
(*    1213666: SHR RCX,0x2 *)
| 0x1284e2 => Some (4,
	(* (unique, 0x6e500, 4) INT_AND (const, 0x2, 4) , (const, 0x3f, 4) *)
	Move (V_TEMP 0x6e500) (BinOp OP_AND (Word 0x2 32) (Word 0x3f 32)) $;
	(* (unique, 0x6e580, 8) COPY (register, 0x8, 8) *)
	Move (V_TEMP 0x6e580) (Var R_RCX) $;
	(* (register, 0x8, 8) INT_RIGHT (register, 0x8, 8) , (unique, 0x6e500, 4) *)
	Move R_RCX (BinOp OP_RSHIFT (Var R_RCX) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6e500)))) $;
	(* (unique, 0x2f680, 1) INT_NOTEQUAL (unique, 0x6e500, 4) , (const, 0x0, 4) *)
	Move (V_TEMP 0x2f680) (BinOp OP_NEQ (Var (V_TEMP 0x6e500)) (Word 0x0 32)) $;
	(* (unique, 0x2f700, 4) INT_SUB (unique, 0x6e500, 4) , (const, 0x1, 4) *)
	Move (V_TEMP 0x2f700) (BinOp OP_MINUS (Var (V_TEMP 0x6e500)) (Word 0x1 32)) $;
	(* (unique, 0x2f780, 8) INT_RIGHT (unique, 0x6e580, 8) , (unique, 0x2f700, 4) *)
	Move (V_TEMP 0x2f780) (BinOp OP_RSHIFT (Var (V_TEMP 0x6e580)) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x2f700)))) $;
	(* (unique, 0x2f800, 8) INT_AND (unique, 0x2f780, 8) , (const, 0x1, 8) *)
	Move (V_TEMP 0x2f800) (BinOp OP_AND (Var (V_TEMP 0x2f780)) (Word 0x1 64)) $;
	(* (unique, 0x2f900, 1) INT_NOTEQUAL (unique, 0x2f800, 8) , (const, 0x0, 8) *)
	Move (V_TEMP 0x2f900) (BinOp OP_NEQ (Var (V_TEMP 0x2f800)) (Word 0x0 64)) $;
	(* (unique, 0x2f980, 1) BOOL_NEGATE (unique, 0x2f680, 1) *)
	Move (V_TEMP 0x2f980) (UnOp OP_NOT (Var (V_TEMP 0x2f680))) $;
	(* (unique, 0x2fa00, 1) INT_AND (unique, 0x2f980, 1) , (register, 0x200, 1) *)
	Move (V_TEMP 0x2fa00) (BinOp OP_AND (Var (V_TEMP 0x2f980)) (Var R_CF)) $;
	(* (unique, 0x2fa80, 1) INT_AND (unique, 0x2f680, 1) , (unique, 0x2f900, 1) *)
	Move (V_TEMP 0x2fa80) (BinOp OP_AND (Var (V_TEMP 0x2f680)) (Var (V_TEMP 0x2f900))) $;
	(* (register, 0x200, 1) INT_OR (unique, 0x2fa00, 1) , (unique, 0x2fa80, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var (V_TEMP 0x2fa00)) (Var (V_TEMP 0x2fa80)))) $;
	(* (unique, 0x2fc00, 1) INT_EQUAL (unique, 0x6e500, 4) , (const, 0x1, 4) *)
	Move (V_TEMP 0x2fc00) (BinOp OP_EQ (Var (V_TEMP 0x6e500)) (Word 0x1 32)) $;
	(* (unique, 0x2fd00, 1) INT_SLESS (unique, 0x6e580, 8) , (const, 0x0, 8) *)
	Move (V_TEMP 0x2fd00) (BinOp OP_SLT (Var (V_TEMP 0x6e580)) (Word 0x0 64)) $;
	(* (unique, 0x2fd80, 1) BOOL_NEGATE (unique, 0x2fc00, 1) *)
	Move (V_TEMP 0x2fd80) (UnOp OP_NOT (Var (V_TEMP 0x2fc00))) $;
	(* (unique, 0x2fe00, 1) INT_AND (unique, 0x2fd80, 1) , (register, 0x20b, 1) *)
	Move (V_TEMP 0x2fe00) (BinOp OP_AND (Var (V_TEMP 0x2fd80)) (Var R_OF)) $;
	(* (unique, 0x2fe80, 1) INT_AND (unique, 0x2fc00, 1) , (unique, 0x2fd00, 1) *)
	Move (V_TEMP 0x2fe80) (BinOp OP_AND (Var (V_TEMP 0x2fc00)) (Var (V_TEMP 0x2fd00))) $;
	(* (register, 0x20b, 1) INT_OR (unique, 0x2fe00, 1) , (unique, 0x2fe80, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_OR (Var (V_TEMP 0x2fe00)) (Var (V_TEMP 0x2fe80)))) $;
	(* (unique, 0x2c400, 1) INT_NOTEQUAL (unique, 0x6e500, 4) , (const, 0x0, 4) *)
	Move (V_TEMP 0x2c400) (BinOp OP_NEQ (Var (V_TEMP 0x6e500)) (Word 0x0 32)) $;
	(* (unique, 0x2c500, 1) INT_SLESS (register, 0x8, 8) , (const, 0x0, 8) *)
	Move (V_TEMP 0x2c500) (BinOp OP_SLT (Var R_RCX) (Word 0x0 64)) $;
	(* (unique, 0x2c580, 1) BOOL_NEGATE (unique, 0x2c400, 1) *)
	Move (V_TEMP 0x2c580) (UnOp OP_NOT (Var (V_TEMP 0x2c400))) $;
	(* (unique, 0x2c600, 1) INT_AND (unique, 0x2c580, 1) , (register, 0x207, 1) *)
	Move (V_TEMP 0x2c600) (BinOp OP_AND (Var (V_TEMP 0x2c580)) (Var R_SF)) $;
	(* (unique, 0x2c680, 1) INT_AND (unique, 0x2c400, 1) , (unique, 0x2c500, 1) *)
	Move (V_TEMP 0x2c680) (BinOp OP_AND (Var (V_TEMP 0x2c400)) (Var (V_TEMP 0x2c500))) $;
	(* (register, 0x207, 1) INT_OR (unique, 0x2c600, 1) , (unique, 0x2c680, 1) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_OR (Var (V_TEMP 0x2c600)) (Var (V_TEMP 0x2c680)))) $;
	(* (unique, 0x2c800, 1) INT_EQUAL (register, 0x8, 8) , (const, 0x0, 8) *)
	Move (V_TEMP 0x2c800) (BinOp OP_EQ (Var R_RCX) (Word 0x0 64)) $;
	(* (unique, 0x2c880, 1) BOOL_NEGATE (unique, 0x2c400, 1) *)
	Move (V_TEMP 0x2c880) (UnOp OP_NOT (Var (V_TEMP 0x2c400))) $;
	(* (unique, 0x2c900, 1) INT_AND (unique, 0x2c880, 1) , (register, 0x206, 1) *)
	Move (V_TEMP 0x2c900) (BinOp OP_AND (Var (V_TEMP 0x2c880)) (Var R_ZF)) $;
	(* (unique, 0x2c980, 1) INT_AND (unique, 0x2c400, 1) , (unique, 0x2c800, 1) *)
	Move (V_TEMP 0x2c980) (BinOp OP_AND (Var (V_TEMP 0x2c400)) (Var (V_TEMP 0x2c800))) $;
	(* (register, 0x206, 1) INT_OR (unique, 0x2c900, 1) , (unique, 0x2c980, 1) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_OR (Var (V_TEMP 0x2c900)) (Var (V_TEMP 0x2c980)))) $;
	(* (unique, 0x2ca80, 8) INT_AND (register, 0x8, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2ca80) (BinOp OP_AND (Var R_RCX) (Word 0xff 64)) $;
	(* (unique, 0x2cb00, 1) POPCOUNT (unique, 0x2ca80, 8) *)
	Move (V_TEMP 0x2cb00) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2ca80)))) $;
	(* (unique, 0x2cb80, 1) INT_AND (unique, 0x2cb00, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2cb80) (BinOp OP_AND (Var (V_TEMP 0x2cb00)) (Word 0x1 8)) $;
	(* (unique, 0x2cc80, 1) INT_EQUAL (unique, 0x2cb80, 1) , (const, 0x0, 1) *)
	Move (V_TEMP 0x2cc80) (BinOp OP_EQ (Var (V_TEMP 0x2cb80)) (Word 0x0 8)) $;
	(* (unique, 0x2cd00, 1) BOOL_NEGATE (unique, 0x2c400, 1) *)
	Move (V_TEMP 0x2cd00) (UnOp OP_NOT (Var (V_TEMP 0x2c400))) $;
	(* (unique, 0x2cd80, 1) INT_AND (unique, 0x2cd00, 1) , (register, 0x202, 1) *)
	Move (V_TEMP 0x2cd80) (BinOp OP_AND (Var (V_TEMP 0x2cd00)) (Var R_PF)) $;
	(* (unique, 0x2ce00, 1) INT_AND (unique, 0x2c400, 1) , (unique, 0x2cc80, 1) *)
	Move (V_TEMP 0x2ce00) (BinOp OP_AND (Var (V_TEMP 0x2c400)) (Var (V_TEMP 0x2cc80))) $;
	(* (register, 0x202, 1) INT_OR (unique, 0x2cd80, 1) , (unique, 0x2ce00, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_OR (Var (V_TEMP 0x2cd80)) (Var (V_TEMP 0x2ce00))))
)

(* 0x001284e6: AND EAX,0x3 *)
(*    1213670: AND EAX,0x3 *)
| 0x1284e6 => Some (3,
	(* (register, 0x200, 1) COPY (const, 0x0, 1) *)
	Move R_CF (Cast CAST_LOW 1 (Word 0x0 8)) $;
	(* (register, 0x20b, 1) COPY (const, 0x0, 1) *)
	Move R_OF (Cast CAST_LOW 1 (Word 0x0 8)) $;
	(* (register, 0x0, 4) INT_AND (register, 0x0, 4) , (const, 0x3, 4) *)
	Move R_RAX (Cast CAST_SIGNED 64 (BinOp OP_AND (Extract 31 0 (Var R_RAX)) (Word 0x3 32))) $;
	(* (register, 0x0, 8) INT_ZEXT (register, 0x0, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RAX))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (unique, 0x2c180, 4) INT_AND (register, 0x0, 4) , (const, 0xff, 4) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Extract 31 0 (Var R_RAX)) (Word 0xff 32)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 4) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x001284e9: BT R8,0x0 *)
(*    1213673: BT R8,0x0 *)
| 0x1284e9 => Some (5,
	(* (unique, 0x37a00, 4) INT_AND (const, 0x0, 4) , (const, 0x3f, 4) *)
	Move (V_TEMP 0x37a00) (BinOp OP_AND (Word 0x0 32) (Word 0x3f 32)) $;
	(* (unique, 0x37a80, 8) INT_RIGHT (register, 0x80, 8) , (unique, 0x37a00, 4) *)
	Move (V_TEMP 0x37a80) (BinOp OP_RSHIFT (Var R_R8) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x37a00)))) $;
	(* (unique, 0x37b00, 8) INT_AND (unique, 0x37a80, 8) , (const, 0x1, 8) *)
	Move (V_TEMP 0x37b00) (BinOp OP_AND (Var (V_TEMP 0x37a80)) (Word 0x1 64)) $;
	(* (register, 0x200, 1) INT_NOTEQUAL (unique, 0x37b00, 8) , (const, 0x0, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_NEQ (Var (V_TEMP 0x37b00)) (Word 0x0 64)))
)

(* 0x001284ee: JRCXZ 0x00128517 *)
(*    1213678: JRCXZ 0x00128517 *)
| 0x1284ee => Some (2,
	(* (unique, 0x4e880, 1) INT_EQUAL (register, 0x8, 8) , (const, 0x0, 8) *)
	Move (V_TEMP 0x4e880) (BinOp OP_EQ (Var R_RCX) (Word 0x0 64)) $;
	(*  ---  CBRANCH (ram, 0x128517, 8) , (unique, 0x4e880, 1) *)
	If (Cast CAST_LOW 1 (Var (V_TEMP 0x4e880))) (
		Jmp (Word 0x128517 64)
	) (* else *) (
		Nop
	)
)

(* 0x001284f0: MOV R8,qword ptr [RSI] *)
(*    1213680: MOV R8,qword ptr [RSI] *)
| 0x1284f0 => Some (3,
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x30, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RSI) LittleE 8) $;
	(* (register, 0x80, 8) COPY (unique, 0x11f00, 8) *)
	Move R_R8 (Var (V_TEMP 0x11f00))
)

(* 0x001284f3: MOV R9,qword ptr [RSI + 0x8] *)
(*    1213683: MOV R9,qword ptr [RSI + 0x8] *)
| 0x1284f3 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x30, 8) , (const, 0x8, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RSI) (Word 0x8 64)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x88, 8) COPY (unique, 0x11f00, 8) *)
	Move R_R9 (Var (V_TEMP 0x11f00))
)

(* 0x001284f7: DEC RCX *)
(*    1213687: DEC RCX *)
| 0x1284f7 => Some (3,
	(* (register, 0x20b, 1) INT_SBORROW (register, 0x8, 8) , (const, 0x1, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_RCX) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_MINUS (Var R_RCX) (Word 0x1 64)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_MINUS (Var R_RCX) (Word 0x1 64)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Word 0x1 64) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (register, 0x8, 8) INT_SUB (register, 0x8, 8) , (const, 0x1, 8) *)
	Move R_RCX (BinOp OP_MINUS (Var R_RCX) (Word 0x1 64)) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x8, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_RCX) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x8, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_RCX) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x8, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_RCX) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x001284fa: JMP 0x00128594 *)
(*    1213690: JMP 0x00128594 *)
| 0x1284fa => Some (5,
	(*  ---  BRANCH (ram, 0x128594, 8) *)
	Jmp (Word 0x128594 64)
)

(* 0x00128500: MOV EAX,ECX *)
(*    1213696: MOV EAX,ECX *)
| 0x128500 => Some (2,
	(* (register, 0x0, 4) COPY (register, 0x8, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RCX))) $;
	(* (register, 0x0, 8) INT_ZEXT (register, 0x0, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RAX)))
)

(* 0x00128502: SHR RCX,0x2 *)
(*    1213698: SHR RCX,0x2 *)
| 0x128502 => Some (4,
	(* (unique, 0x6e500, 4) INT_AND (const, 0x2, 4) , (const, 0x3f, 4) *)
	Move (V_TEMP 0x6e500) (BinOp OP_AND (Word 0x2 32) (Word 0x3f 32)) $;
	(* (unique, 0x6e580, 8) COPY (register, 0x8, 8) *)
	Move (V_TEMP 0x6e580) (Var R_RCX) $;
	(* (register, 0x8, 8) INT_RIGHT (register, 0x8, 8) , (unique, 0x6e500, 4) *)
	Move R_RCX (BinOp OP_RSHIFT (Var R_RCX) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6e500)))) $;
	(* (unique, 0x2f680, 1) INT_NOTEQUAL (unique, 0x6e500, 4) , (const, 0x0, 4) *)
	Move (V_TEMP 0x2f680) (BinOp OP_NEQ (Var (V_TEMP 0x6e500)) (Word 0x0 32)) $;
	(* (unique, 0x2f700, 4) INT_SUB (unique, 0x6e500, 4) , (const, 0x1, 4) *)
	Move (V_TEMP 0x2f700) (BinOp OP_MINUS (Var (V_TEMP 0x6e500)) (Word 0x1 32)) $;
	(* (unique, 0x2f780, 8) INT_RIGHT (unique, 0x6e580, 8) , (unique, 0x2f700, 4) *)
	Move (V_TEMP 0x2f780) (BinOp OP_RSHIFT (Var (V_TEMP 0x6e580)) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x2f700)))) $;
	(* (unique, 0x2f800, 8) INT_AND (unique, 0x2f780, 8) , (const, 0x1, 8) *)
	Move (V_TEMP 0x2f800) (BinOp OP_AND (Var (V_TEMP 0x2f780)) (Word 0x1 64)) $;
	(* (unique, 0x2f900, 1) INT_NOTEQUAL (unique, 0x2f800, 8) , (const, 0x0, 8) *)
	Move (V_TEMP 0x2f900) (BinOp OP_NEQ (Var (V_TEMP 0x2f800)) (Word 0x0 64)) $;
	(* (unique, 0x2f980, 1) BOOL_NEGATE (unique, 0x2f680, 1) *)
	Move (V_TEMP 0x2f980) (UnOp OP_NOT (Var (V_TEMP 0x2f680))) $;
	(* (unique, 0x2fa00, 1) INT_AND (unique, 0x2f980, 1) , (register, 0x200, 1) *)
	Move (V_TEMP 0x2fa00) (BinOp OP_AND (Var (V_TEMP 0x2f980)) (Var R_CF)) $;
	(* (unique, 0x2fa80, 1) INT_AND (unique, 0x2f680, 1) , (unique, 0x2f900, 1) *)
	Move (V_TEMP 0x2fa80) (BinOp OP_AND (Var (V_TEMP 0x2f680)) (Var (V_TEMP 0x2f900))) $;
	(* (register, 0x200, 1) INT_OR (unique, 0x2fa00, 1) , (unique, 0x2fa80, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var (V_TEMP 0x2fa00)) (Var (V_TEMP 0x2fa80)))) $;
	(* (unique, 0x2fc00, 1) INT_EQUAL (unique, 0x6e500, 4) , (const, 0x1, 4) *)
	Move (V_TEMP 0x2fc00) (BinOp OP_EQ (Var (V_TEMP 0x6e500)) (Word 0x1 32)) $;
	(* (unique, 0x2fd00, 1) INT_SLESS (unique, 0x6e580, 8) , (const, 0x0, 8) *)
	Move (V_TEMP 0x2fd00) (BinOp OP_SLT (Var (V_TEMP 0x6e580)) (Word 0x0 64)) $;
	(* (unique, 0x2fd80, 1) BOOL_NEGATE (unique, 0x2fc00, 1) *)
	Move (V_TEMP 0x2fd80) (UnOp OP_NOT (Var (V_TEMP 0x2fc00))) $;
	(* (unique, 0x2fe00, 1) INT_AND (unique, 0x2fd80, 1) , (register, 0x20b, 1) *)
	Move (V_TEMP 0x2fe00) (BinOp OP_AND (Var (V_TEMP 0x2fd80)) (Var R_OF)) $;
	(* (unique, 0x2fe80, 1) INT_AND (unique, 0x2fc00, 1) , (unique, 0x2fd00, 1) *)
	Move (V_TEMP 0x2fe80) (BinOp OP_AND (Var (V_TEMP 0x2fc00)) (Var (V_TEMP 0x2fd00))) $;
	(* (register, 0x20b, 1) INT_OR (unique, 0x2fe00, 1) , (unique, 0x2fe80, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_OR (Var (V_TEMP 0x2fe00)) (Var (V_TEMP 0x2fe80)))) $;
	(* (unique, 0x2c400, 1) INT_NOTEQUAL (unique, 0x6e500, 4) , (const, 0x0, 4) *)
	Move (V_TEMP 0x2c400) (BinOp OP_NEQ (Var (V_TEMP 0x6e500)) (Word 0x0 32)) $;
	(* (unique, 0x2c500, 1) INT_SLESS (register, 0x8, 8) , (const, 0x0, 8) *)
	Move (V_TEMP 0x2c500) (BinOp OP_SLT (Var R_RCX) (Word 0x0 64)) $;
	(* (unique, 0x2c580, 1) BOOL_NEGATE (unique, 0x2c400, 1) *)
	Move (V_TEMP 0x2c580) (UnOp OP_NOT (Var (V_TEMP 0x2c400))) $;
	(* (unique, 0x2c600, 1) INT_AND (unique, 0x2c580, 1) , (register, 0x207, 1) *)
	Move (V_TEMP 0x2c600) (BinOp OP_AND (Var (V_TEMP 0x2c580)) (Var R_SF)) $;
	(* (unique, 0x2c680, 1) INT_AND (unique, 0x2c400, 1) , (unique, 0x2c500, 1) *)
	Move (V_TEMP 0x2c680) (BinOp OP_AND (Var (V_TEMP 0x2c400)) (Var (V_TEMP 0x2c500))) $;
	(* (register, 0x207, 1) INT_OR (unique, 0x2c600, 1) , (unique, 0x2c680, 1) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_OR (Var (V_TEMP 0x2c600)) (Var (V_TEMP 0x2c680)))) $;
	(* (unique, 0x2c800, 1) INT_EQUAL (register, 0x8, 8) , (const, 0x0, 8) *)
	Move (V_TEMP 0x2c800) (BinOp OP_EQ (Var R_RCX) (Word 0x0 64)) $;
	(* (unique, 0x2c880, 1) BOOL_NEGATE (unique, 0x2c400, 1) *)
	Move (V_TEMP 0x2c880) (UnOp OP_NOT (Var (V_TEMP 0x2c400))) $;
	(* (unique, 0x2c900, 1) INT_AND (unique, 0x2c880, 1) , (register, 0x206, 1) *)
	Move (V_TEMP 0x2c900) (BinOp OP_AND (Var (V_TEMP 0x2c880)) (Var R_ZF)) $;
	(* (unique, 0x2c980, 1) INT_AND (unique, 0x2c400, 1) , (unique, 0x2c800, 1) *)
	Move (V_TEMP 0x2c980) (BinOp OP_AND (Var (V_TEMP 0x2c400)) (Var (V_TEMP 0x2c800))) $;
	(* (register, 0x206, 1) INT_OR (unique, 0x2c900, 1) , (unique, 0x2c980, 1) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_OR (Var (V_TEMP 0x2c900)) (Var (V_TEMP 0x2c980)))) $;
	(* (unique, 0x2ca80, 8) INT_AND (register, 0x8, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2ca80) (BinOp OP_AND (Var R_RCX) (Word 0xff 64)) $;
	(* (unique, 0x2cb00, 1) POPCOUNT (unique, 0x2ca80, 8) *)
	Move (V_TEMP 0x2cb00) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2ca80)))) $;
	(* (unique, 0x2cb80, 1) INT_AND (unique, 0x2cb00, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2cb80) (BinOp OP_AND (Var (V_TEMP 0x2cb00)) (Word 0x1 8)) $;
	(* (unique, 0x2cc80, 1) INT_EQUAL (unique, 0x2cb80, 1) , (const, 0x0, 1) *)
	Move (V_TEMP 0x2cc80) (BinOp OP_EQ (Var (V_TEMP 0x2cb80)) (Word 0x0 8)) $;
	(* (unique, 0x2cd00, 1) BOOL_NEGATE (unique, 0x2c400, 1) *)
	Move (V_TEMP 0x2cd00) (UnOp OP_NOT (Var (V_TEMP 0x2c400))) $;
	(* (unique, 0x2cd80, 1) INT_AND (unique, 0x2cd00, 1) , (register, 0x202, 1) *)
	Move (V_TEMP 0x2cd80) (BinOp OP_AND (Var (V_TEMP 0x2cd00)) (Var R_PF)) $;
	(* (unique, 0x2ce00, 1) INT_AND (unique, 0x2c400, 1) , (unique, 0x2cc80, 1) *)
	Move (V_TEMP 0x2ce00) (BinOp OP_AND (Var (V_TEMP 0x2c400)) (Var (V_TEMP 0x2cc80))) $;
	(* (register, 0x202, 1) INT_OR (unique, 0x2cd80, 1) , (unique, 0x2ce00, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_OR (Var (V_TEMP 0x2cd80)) (Var (V_TEMP 0x2ce00))))
)

(* 0x00128506: AND EAX,0x3 *)
(*    1213702: AND EAX,0x3 *)
| 0x128506 => Some (3,
	(* (register, 0x200, 1) COPY (const, 0x0, 1) *)
	Move R_CF (Cast CAST_LOW 1 (Word 0x0 8)) $;
	(* (register, 0x20b, 1) COPY (const, 0x0, 1) *)
	Move R_OF (Cast CAST_LOW 1 (Word 0x0 8)) $;
	(* (register, 0x0, 4) INT_AND (register, 0x0, 4) , (const, 0x3, 4) *)
	Move R_RAX (Cast CAST_SIGNED 64 (BinOp OP_AND (Extract 31 0 (Var R_RAX)) (Word 0x3 32))) $;
	(* (register, 0x0, 8) INT_ZEXT (register, 0x0, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RAX))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (unique, 0x2c180, 4) INT_AND (register, 0x0, 4) , (const, 0xff, 4) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Extract 31 0 (Var R_RAX)) (Word 0xff 32)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 4) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x00128509: JRCXZ 0x00128517 *)
(*    1213705: JRCXZ 0x00128517 *)
| 0x128509 => Some (2,
	(* (unique, 0x4e880, 1) INT_EQUAL (register, 0x8, 8) , (const, 0x0, 8) *)
	Move (V_TEMP 0x4e880) (BinOp OP_EQ (Var R_RCX) (Word 0x0 64)) $;
	(*  ---  CBRANCH (ram, 0x128517, 8) , (unique, 0x4e880, 1) *)
	If (Cast CAST_LOW 1 (Var (V_TEMP 0x4e880))) (
		Jmp (Word 0x128517 64)
	) (* else *) (
		Nop
	)
)

(* 0x0012850b: MOV R8,qword ptr [RSI] *)
(*    1213707: MOV R8,qword ptr [RSI] *)
| 0x12850b => Some (3,
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x30, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RSI) LittleE 8) $;
	(* (register, 0x80, 8) COPY (unique, 0x11f00, 8) *)
	Move R_R8 (Var (V_TEMP 0x11f00))
)

(* 0x0012850e: MOV R9,qword ptr [RSI + 0x8] *)
(*    1213710: MOV R9,qword ptr [RSI + 0x8] *)
| 0x12850e => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x30, 8) , (const, 0x8, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RSI) (Word 0x8 64)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x88, 8) COPY (unique, 0x11f00, 8) *)
	Move R_R9 (Var (V_TEMP 0x11f00))
)

(* 0x00128512: DEC RCX *)
(*    1213714: DEC RCX *)
| 0x128512 => Some (3,
	(* (register, 0x20b, 1) INT_SBORROW (register, 0x8, 8) , (const, 0x1, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_RCX) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_MINUS (Var R_RCX) (Word 0x1 64)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_MINUS (Var R_RCX) (Word 0x1 64)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Word 0x1 64) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (register, 0x8, 8) INT_SUB (register, 0x8, 8) , (const, 0x1, 8) *)
	Move R_RCX (BinOp OP_MINUS (Var R_RCX) (Word 0x1 64)) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x8, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_RCX) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x8, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_RCX) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x8, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_RCX) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x00128515: JMP 0x00128594 *)
(*    1213717: JMP 0x00128594 *)
| 0x128515 => Some (2,
	(*  ---  BRANCH (ram, 0x128594, 8) *)
	Jmp (Word 0x128594 64)
)

(* 0x00128517: DEC EAX *)
(*    1213719: DEC EAX *)
| 0x128517 => Some (2,
	(* (register, 0x20b, 1) INT_SBORROW (register, 0x0, 4) , (const, 0x1, 4) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_MINUS (Extract 31 0 (Var R_RAX)) (Word 0x1 32)) (Word 31 32)) (Word 1 32))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_MINUS (Extract 31 0 (Var R_RAX)) (Word 0x1 32)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Word 0x1 32) (Word 31 32)) (Word 1 32))) (Word 1 32))))) $;
	(* (register, 0x0, 4) INT_SUB (register, 0x0, 4) , (const, 0x1, 4) *)
	Move R_RAX (Cast CAST_SIGNED 64 (BinOp OP_MINUS (Extract 31 0 (Var R_RAX)) (Word 0x1 32))) $;
	(* (register, 0x0, 8) INT_ZEXT (register, 0x0, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RAX))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (unique, 0x2c180, 4) INT_AND (register, 0x0, 4) , (const, 0xff, 4) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Extract 31 0 (Var R_RAX)) (Word 0xff 32)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 4) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x00128519: MOV R8,qword ptr [RSI] *)
(*    1213721: MOV R8,qword ptr [RSI] *)
| 0x128519 => Some (3,
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x30, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RSI) LittleE 8) $;
	(* (register, 0x80, 8) COPY (unique, 0x11f00, 8) *)
	Move R_R8 (Var (V_TEMP 0x11f00))
)

(* 0x0012851c: JNZ 0x00128527 *)
(*    1213724: JNZ 0x00128527 *)
| 0x12851c => Some (2,
	(* (unique, 0x12780, 1) BOOL_NEGATE (register, 0x206, 1) *)
	Move (V_TEMP 0x12780) (UnOp OP_NOT (Var R_ZF)) $;
	(*  ---  CBRANCH (ram, 0x128527, 8) , (unique, 0x12780, 1) *)
	If (Cast CAST_LOW 1 (Var (V_TEMP 0x12780))) (
		Jmp (Word 0x128527 64)
	) (* else *) (
		Nop
	)
)

(* 0x0012851e: ADC R8,qword ptr [RDX] *)
(*    1213726: ADC R8,qword ptr [RDX] *)
| 0x12851e => Some (3,
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) (Var R_R8))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R8) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R8) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x80, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R8 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x80, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R8) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x80, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R8) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x80, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R8) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x00128521: MOV qword ptr [RDI],R8 *)
(*    1213729: MOV qword ptr [RDI],R8 *)
| 0x128521 => Some (3,
	(* (unique, 0x6a80, 8) COPY (register, 0x80, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R8) $;
	(*  ---  STORE (const, 0x1b1, 4) , (register, 0x38, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var R_RDI) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x00128524: ADC EAX,EAX *)
(*    1213732: ADC EAX,EAX *)
| 0x128524 => Some (2,
	(* (unique, 0x2b600, 4) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 32 (Var R_CF)) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x0, 4) , (register, 0x0, 4) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Extract 31 0 (Var R_RAX)) (Extract 31 0 (Var R_RAX))) (Extract 31 0 (Var R_RAX)))) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x0, 4) , (register, 0x0, 4) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Extract 31 0 (Var R_RAX)) (Extract 31 0 (Var R_RAX))) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32))) (Word 1 32))))) $;
	(* (unique, 0x2b800, 4) INT_ADD (register, 0x0, 4) , (register, 0x0, 4) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Extract 31 0 (Var R_RAX)) (Extract 31 0 (Var R_RAX))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 4) , (unique, 0x2b600, 4) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 4) , (unique, 0x2b600, 4) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 31 32)) (Word 1 32))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 31 32)) (Word 1 32))) (Word 1 32)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x0, 4) INT_ADD (unique, 0x2b800, 4) , (unique, 0x2b600, 4) *)
	Move R_RAX (Cast CAST_SIGNED 64 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600)))) $;
	(* (register, 0x0, 8) INT_ZEXT (register, 0x0, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RAX))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (unique, 0x2c180, 4) INT_AND (register, 0x0, 4) , (const, 0xff, 4) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Extract 31 0 (Var R_RAX)) (Word 0xff 32)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 4) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x00128526: RET *)
(*    1213734: RET *)
| 0x128526 => Some (1,
	(* (register, 0x288, 8) LOAD (const, 0x1b1, 8) , (register, 0x20, 8) *)
	Move R_RIP (Load (Var V_MEM64) (Var R_RSP) LittleE 8) $;
	(* (register, 0x20, 8) INT_ADD (register, 0x20, 8) , (const, 0x8, 8) *)
	Move R_RSP (BinOp OP_PLUS (Var R_RSP) (Word 0x8 64)) $;
	(*  ---  RETURN (register, 0x288, 8) *)
	Jmp (Var R_RIP)
)

(* 0x00128527: DEC EAX *)
(*    1213735: DEC EAX *)
| 0x128527 => Some (2,
	(* (register, 0x20b, 1) INT_SBORROW (register, 0x0, 4) , (const, 0x1, 4) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_MINUS (Extract 31 0 (Var R_RAX)) (Word 0x1 32)) (Word 31 32)) (Word 1 32))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_MINUS (Extract 31 0 (Var R_RAX)) (Word 0x1 32)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Word 0x1 32) (Word 31 32)) (Word 1 32))) (Word 1 32))))) $;
	(* (register, 0x0, 4) INT_SUB (register, 0x0, 4) , (const, 0x1, 4) *)
	Move R_RAX (Cast CAST_SIGNED 64 (BinOp OP_MINUS (Extract 31 0 (Var R_RAX)) (Word 0x1 32))) $;
	(* (register, 0x0, 8) INT_ZEXT (register, 0x0, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RAX))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (unique, 0x2c180, 4) INT_AND (register, 0x0, 4) , (const, 0xff, 4) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Extract 31 0 (Var R_RAX)) (Word 0xff 32)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 4) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x00128529: MOV R9,qword ptr [RSI + 0x8] *)
(*    1213737: MOV R9,qword ptr [RSI + 0x8] *)
| 0x128529 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x30, 8) , (const, 0x8, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RSI) (Word 0x8 64)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x88, 8) COPY (unique, 0x11f00, 8) *)
	Move R_R9 (Var (V_TEMP 0x11f00))
)

(* 0x0012852d: JNZ 0x00128540 *)
(*    1213741: JNZ 0x00128540 *)
| 0x12852d => Some (2,
	(* (unique, 0x12780, 1) BOOL_NEGATE (register, 0x206, 1) *)
	Move (V_TEMP 0x12780) (UnOp OP_NOT (Var R_ZF)) $;
	(*  ---  CBRANCH (ram, 0x128540, 8) , (unique, 0x12780, 1) *)
	If (Cast CAST_LOW 1 (Var (V_TEMP 0x12780))) (
		Jmp (Word 0x128540 64)
	) (* else *) (
		Nop
	)
)

(* 0x0012852f: ADC R8,qword ptr [RDX] *)
(*    1213743: ADC R8,qword ptr [RDX] *)
| 0x12852f => Some (3,
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) (Var R_R8))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R8) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R8) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x80, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R8 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x80, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R8) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x80, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R8) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x80, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R8) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x00128532: ADC R9,qword ptr [RDX + 0x8] *)
(*    1213746: ADC R9,qword ptr [RDX + 0x8] *)
| 0x128532 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x10, 8) , (const, 0x8, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDX) (Word 0x8 64)) $;
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x88, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R9) (Var (V_TEMP 0x11f00))) (Var R_R9))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x88, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R9) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R9) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R9) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x88, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R9) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x88, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R9 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x88, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R9) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x88, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R9) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x88, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R9) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x00128536: MOV qword ptr [RDI],R8 *)
(*    1213750: MOV qword ptr [RDI],R8 *)
| 0x128536 => Some (3,
	(* (unique, 0x6a80, 8) COPY (register, 0x80, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R8) $;
	(*  ---  STORE (const, 0x1b1, 4) , (register, 0x38, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var R_RDI) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x00128539: MOV qword ptr [RDI + 0x8],R9 *)
(*    1213753: MOV qword ptr [RDI + 0x8],R9 *)
| 0x128539 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x38, 8) , (const, 0x8, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDI) (Word 0x8 64)) $;
	(* (unique, 0x6a80, 8) COPY (register, 0x88, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R9) $;
	(*  ---  STORE (const, 0x1b1, 4) , (unique, 0x4780, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var (V_TEMP 0x4780)) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x0012853d: ADC EAX,EAX *)
(*    1213757: ADC EAX,EAX *)
| 0x12853d => Some (2,
	(* (unique, 0x2b600, 4) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 32 (Var R_CF)) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x0, 4) , (register, 0x0, 4) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Extract 31 0 (Var R_RAX)) (Extract 31 0 (Var R_RAX))) (Extract 31 0 (Var R_RAX)))) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x0, 4) , (register, 0x0, 4) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Extract 31 0 (Var R_RAX)) (Extract 31 0 (Var R_RAX))) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32))) (Word 1 32))))) $;
	(* (unique, 0x2b800, 4) INT_ADD (register, 0x0, 4) , (register, 0x0, 4) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Extract 31 0 (Var R_RAX)) (Extract 31 0 (Var R_RAX))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 4) , (unique, 0x2b600, 4) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 4) , (unique, 0x2b600, 4) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 31 32)) (Word 1 32))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 31 32)) (Word 1 32))) (Word 1 32)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x0, 4) INT_ADD (unique, 0x2b800, 4) , (unique, 0x2b600, 4) *)
	Move R_RAX (Cast CAST_SIGNED 64 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600)))) $;
	(* (register, 0x0, 8) INT_ZEXT (register, 0x0, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RAX))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (unique, 0x2c180, 4) INT_AND (register, 0x0, 4) , (const, 0xff, 4) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Extract 31 0 (Var R_RAX)) (Word 0xff 32)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 4) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x0012853f: RET *)
(*    1213759: RET *)
| 0x12853f => Some (1,
	(* (register, 0x288, 8) LOAD (const, 0x1b1, 8) , (register, 0x20, 8) *)
	Move R_RIP (Load (Var V_MEM64) (Var R_RSP) LittleE 8) $;
	(* (register, 0x20, 8) INT_ADD (register, 0x20, 8) , (const, 0x8, 8) *)
	Move R_RSP (BinOp OP_PLUS (Var R_RSP) (Word 0x8 64)) $;
	(*  ---  RETURN (register, 0x288, 8) *)
	Jmp (Var R_RIP)
)

(* 0x00128540: MOV R10,qword ptr [RSI + 0x10] *)
(*    1213760: MOV R10,qword ptr [RSI + 0x10] *)
| 0x128540 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x30, 8) , (const, 0x10, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RSI) (Word 0x10 64)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x90, 8) COPY (unique, 0x11f00, 8) *)
	Move R_R10 (Var (V_TEMP 0x11f00))
)

(* 0x00128544: ADC R8,qword ptr [RDX] *)
(*    1213764: ADC R8,qword ptr [RDX] *)
| 0x128544 => Some (3,
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) (Var R_R8))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R8) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R8) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x80, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R8 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x80, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R8) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x80, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R8) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x80, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R8) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x00128547: ADC R9,qword ptr [RDX + 0x8] *)
(*    1213767: ADC R9,qword ptr [RDX + 0x8] *)
| 0x128547 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x10, 8) , (const, 0x8, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDX) (Word 0x8 64)) $;
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x88, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R9) (Var (V_TEMP 0x11f00))) (Var R_R9))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x88, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R9) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R9) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R9) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x88, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R9) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x88, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R9 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x88, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R9) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x88, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R9) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x88, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R9) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x0012854b: ADC R10,qword ptr [RDX + 0x10] *)
(*    1213771: ADC R10,qword ptr [RDX + 0x10] *)
| 0x12854b => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x10, 8) , (const, 0x10, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDX) (Word 0x10 64)) $;
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x90, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R10) (Var (V_TEMP 0x11f00))) (Var R_R10))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x90, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R10) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R10) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R10) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x90, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R10) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x90, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R10 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x90, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R10) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x90, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R10) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x90, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R10) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x0012854f: MOV qword ptr [RDI],R8 *)
(*    1213775: MOV qword ptr [RDI],R8 *)
| 0x12854f => Some (3,
	(* (unique, 0x6a80, 8) COPY (register, 0x80, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R8) $;
	(*  ---  STORE (const, 0x1b1, 4) , (register, 0x38, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var R_RDI) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x00128552: MOV qword ptr [RDI + 0x8],R9 *)
(*    1213778: MOV qword ptr [RDI + 0x8],R9 *)
| 0x128552 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x38, 8) , (const, 0x8, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDI) (Word 0x8 64)) $;
	(* (unique, 0x6a80, 8) COPY (register, 0x88, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R9) $;
	(*  ---  STORE (const, 0x1b1, 4) , (unique, 0x4780, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var (V_TEMP 0x4780)) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x00128556: MOV qword ptr [RDI + 0x10],R10 *)
(*    1213782: MOV qword ptr [RDI + 0x10],R10 *)
| 0x128556 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x38, 8) , (const, 0x10, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDI) (Word 0x10 64)) $;
	(* (unique, 0x6a80, 8) COPY (register, 0x90, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R10) $;
	(*  ---  STORE (const, 0x1b1, 4) , (unique, 0x4780, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var (V_TEMP 0x4780)) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x0012855a: SETC AL *)
(*    1213786: SETC AL *)
| 0x12855a => Some (3,
	(* (register, 0x0, 1) COPY (register, 0x200, 1) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Var R_CF))
)

(* 0x0012855d: RET *)
(*    1213789: RET *)
| 0x12855d => Some (1,
	(* (register, 0x288, 8) LOAD (const, 0x1b1, 8) , (register, 0x20, 8) *)
	Move R_RIP (Load (Var V_MEM64) (Var R_RSP) LittleE 8) $;
	(* (register, 0x20, 8) INT_ADD (register, 0x20, 8) , (const, 0x8, 8) *)
	Move R_RSP (BinOp OP_PLUS (Var R_RSP) (Word 0x8 64)) $;
	(*  ---  RETURN (register, 0x288, 8) *)
	Jmp (Var R_RIP)
)

(* 0x00128560: ADC R8,qword ptr [RDX] *)
(*    1213792: ADC R8,qword ptr [RDX] *)
| 0x128560 => Some (3,
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) (Var R_R8))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R8) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R8) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x80, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R8 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x80, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R8) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x80, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R8) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x80, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R8) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x00128563: ADC R9,qword ptr [RDX + 0x8] *)
(*    1213795: ADC R9,qword ptr [RDX + 0x8] *)
| 0x128563 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x10, 8) , (const, 0x8, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDX) (Word 0x8 64)) $;
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x88, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R9) (Var (V_TEMP 0x11f00))) (Var R_R9))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x88, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R9) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R9) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R9) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x88, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R9) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x88, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R9 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x88, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R9) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x88, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R9) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x88, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R9) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x00128567: ADC R10,qword ptr [RDX + 0x10] *)
(*    1213799: ADC R10,qword ptr [RDX + 0x10] *)
| 0x128567 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x10, 8) , (const, 0x10, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDX) (Word 0x10 64)) $;
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x90, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R10) (Var (V_TEMP 0x11f00))) (Var R_R10))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x90, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R10) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R10) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R10) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x90, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R10) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x90, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R10 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x90, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R10) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x90, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R10) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x90, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R10) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x0012856b: ADC R11,qword ptr [RDX + 0x18] *)
(*    1213803: ADC R11,qword ptr [RDX + 0x18] *)
| 0x12856b => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x10, 8) , (const, 0x18, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDX) (Word 0x18 64)) $;
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x98, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R11) (Var (V_TEMP 0x11f00))) (Var R_R11))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x98, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R11) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R11) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R11) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x98, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R11) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x98, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R11 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x98, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R11) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x98, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R11) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x98, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R11) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x0012856f: MOV qword ptr [RDI],R8 *)
(*    1213807: MOV qword ptr [RDI],R8 *)
| 0x12856f => Some (3,
	(* (unique, 0x6a80, 8) COPY (register, 0x80, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R8) $;
	(*  ---  STORE (const, 0x1b1, 4) , (register, 0x38, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var R_RDI) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x00128572: LEA RSI,[RSI + 0x20] *)
(*    1213810: LEA RSI,[RSI + 0x20] *)
| 0x128572 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x30, 8) , (const, 0x20, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RSI) (Word 0x20 64)) $;
	(* (register, 0x30, 8) COPY (unique, 0x4780, 8) *)
	Move R_RSI (Var (V_TEMP 0x4780))
)

(* 0x00128576: MOV qword ptr [RDI + 0x8],R9 *)
(*    1213814: MOV qword ptr [RDI + 0x8],R9 *)
| 0x128576 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x38, 8) , (const, 0x8, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDI) (Word 0x8 64)) $;
	(* (unique, 0x6a80, 8) COPY (register, 0x88, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R9) $;
	(*  ---  STORE (const, 0x1b1, 4) , (unique, 0x4780, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var (V_TEMP 0x4780)) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x0012857a: MOV qword ptr [RDI + 0x10],R10 *)
(*    1213818: MOV qword ptr [RDI + 0x10],R10 *)
| 0x12857a => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x38, 8) , (const, 0x10, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDI) (Word 0x10 64)) $;
	(* (unique, 0x6a80, 8) COPY (register, 0x90, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R10) $;
	(*  ---  STORE (const, 0x1b1, 4) , (unique, 0x4780, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var (V_TEMP 0x4780)) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x0012857e: DEC RCX *)
(*    1213822: DEC RCX *)
| 0x12857e => Some (3,
	(* (register, 0x20b, 1) INT_SBORROW (register, 0x8, 8) , (const, 0x1, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_RCX) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_MINUS (Var R_RCX) (Word 0x1 64)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_MINUS (Var R_RCX) (Word 0x1 64)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Word 0x1 64) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (register, 0x8, 8) INT_SUB (register, 0x8, 8) , (const, 0x1, 8) *)
	Move R_RCX (BinOp OP_MINUS (Var R_RCX) (Word 0x1 64)) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x8, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_RCX) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x8, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_RCX) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x8, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_RCX) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x00128581: MOV qword ptr [RDI + 0x18],R11 *)
(*    1213825: MOV qword ptr [RDI + 0x18],R11 *)
| 0x128581 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x38, 8) , (const, 0x18, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDI) (Word 0x18 64)) $;
	(* (unique, 0x6a80, 8) COPY (register, 0x98, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R11) $;
	(*  ---  STORE (const, 0x1b1, 4) , (unique, 0x4780, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var (V_TEMP 0x4780)) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x00128585: LEA RDX,[RDX + 0x20] *)
(*    1213829: LEA RDX,[RDX + 0x20] *)
| 0x128585 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x10, 8) , (const, 0x20, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDX) (Word 0x20 64)) $;
	(* (register, 0x10, 8) COPY (unique, 0x4780, 8) *)
	Move R_RDX (Var (V_TEMP 0x4780))
)

(* 0x00128589: MOV R8,qword ptr [RSI] *)
(*    1213833: MOV R8,qword ptr [RSI] *)
| 0x128589 => Some (3,
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x30, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RSI) LittleE 8) $;
	(* (register, 0x80, 8) COPY (unique, 0x11f00, 8) *)
	Move R_R8 (Var (V_TEMP 0x11f00))
)

(* 0x0012858c: MOV R9,qword ptr [RSI + 0x8] *)
(*    1213836: MOV R9,qword ptr [RSI + 0x8] *)
| 0x12858c => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x30, 8) , (const, 0x8, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RSI) (Word 0x8 64)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x88, 8) COPY (unique, 0x11f00, 8) *)
	Move R_R9 (Var (V_TEMP 0x11f00))
)

(* 0x00128590: LEA RDI,[RDI + 0x20] *)
(*    1213840: LEA RDI,[RDI + 0x20] *)
| 0x128590 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x38, 8) , (const, 0x20, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDI) (Word 0x20 64)) $;
	(* (register, 0x38, 8) COPY (unique, 0x4780, 8) *)
	Move R_RDI (Var (V_TEMP 0x4780))
)

(* 0x00128594: MOV R10,qword ptr [RSI + 0x10] *)
(*    1213844: MOV R10,qword ptr [RSI + 0x10] *)
| 0x128594 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x30, 8) , (const, 0x10, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RSI) (Word 0x10 64)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x90, 8) COPY (unique, 0x11f00, 8) *)
	Move R_R10 (Var (V_TEMP 0x11f00))
)

(* 0x00128598: MOV R11,qword ptr [RSI + 0x18] *)
(*    1213848: MOV R11,qword ptr [RSI + 0x18] *)
| 0x128598 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x30, 8) , (const, 0x18, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RSI) (Word 0x18 64)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x98, 8) COPY (unique, 0x11f00, 8) *)
	Move R_R11 (Var (V_TEMP 0x11f00))
)

(* 0x0012859c: JNZ 0x00128560 *)
(*    1213852: JNZ 0x00128560 *)
| 0x12859c => Some (2,
	(* (unique, 0x12780, 1) BOOL_NEGATE (register, 0x206, 1) *)
	Move (V_TEMP 0x12780) (UnOp OP_NOT (Var R_ZF)) $;
	(*  ---  CBRANCH (ram, 0x128560, 8) , (unique, 0x12780, 1) *)
	If (Cast CAST_LOW 1 (Var (V_TEMP 0x12780))) (
		Jmp (Word 0x128560 64)
	) (* else *) (
		Nop
	)
)

(* 0x0012859e: LEA RSI,[RSI + 0x20] *)
(*    1213854: LEA RSI,[RSI + 0x20] *)
| 0x12859e => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x30, 8) , (const, 0x20, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RSI) (Word 0x20 64)) $;
	(* (register, 0x30, 8) COPY (unique, 0x4780, 8) *)
	Move R_RSI (Var (V_TEMP 0x4780))
)

(* 0x001285a2: ADC R8,qword ptr [RDX] *)
(*    1213858: ADC R8,qword ptr [RDX] *)
| 0x1285a2 => Some (3,
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) (Var R_R8))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R8) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R8) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (register, 0x10, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var R_RDX) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x80, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R8) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x80, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R8 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x80, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R8) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x80, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R8) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x80, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R8) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x001285a5: ADC R9,qword ptr [RDX + 0x8] *)
(*    1213861: ADC R9,qword ptr [RDX + 0x8] *)
| 0x1285a5 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x10, 8) , (const, 0x8, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDX) (Word 0x8 64)) $;
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x88, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R9) (Var (V_TEMP 0x11f00))) (Var R_R9))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x88, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R9) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R9) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R9) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x88, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R9) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x88, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R9 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x88, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R9) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x88, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R9) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x88, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R9) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x001285a9: ADC R10,qword ptr [RDX + 0x10] *)
(*    1213865: ADC R10,qword ptr [RDX + 0x10] *)
| 0x1285a9 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x10, 8) , (const, 0x10, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDX) (Word 0x10 64)) $;
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x90, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R10) (Var (V_TEMP 0x11f00))) (Var R_R10))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x90, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R10) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R10) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R10) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x90, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R10) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x90, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R10 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x90, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R10) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x90, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R10) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x90, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R10) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x001285ad: ADC R11,qword ptr [RDX + 0x18] *)
(*    1213869: ADC R11,qword ptr [RDX + 0x18] *)
| 0x1285ad => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x10, 8) , (const, 0x18, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDX) (Word 0x18 64)) $;
	(* (unique, 0x2b600, 8) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 64 (Var R_CF)) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x98, 8) , (unique, 0x11f00, 8) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Var R_R11) (Var (V_TEMP 0x11f00))) (Var R_R11))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x98, 8) , (unique, 0x11f00, 8) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var R_R11) (Var (V_TEMP 0x11f00))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R11) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var R_R11) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x11f00)) (Word 63 64)) (Word 1 64))) (Word 1 64))))) $;
	(* (unique, 0x11f00, 8) LOAD (const, 0x1b1, 4) , (unique, 0x4780, 8) *)
	Move (V_TEMP 0x11f00) (Load (Var V_MEM64) (Var (V_TEMP 0x4780)) LittleE 8) $;
	(* (unique, 0x2b800, 8) INT_ADD (register, 0x98, 8) , (unique, 0x11f00, 8) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Var R_R11) (Var (V_TEMP 0x11f00))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 63 64)) (Word 1 64)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 63 64)) (Word 1 64))) (Word 1 64)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x98, 8) INT_ADD (unique, 0x2b800, 8) , (unique, 0x2b600, 8) *)
	Move R_R11 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x98, 8) , (const, 0x0, 8) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Var R_R11) (Word 0x0 64))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x98, 8) , (const, 0x0, 8) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Var R_R11) (Word 0x0 64))) $;
	(* (unique, 0x2c180, 8) INT_AND (register, 0x98, 8) , (const, 0xff, 8) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Var R_R11) (Word 0xff 64)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 8) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x001285b1: LEA RDX,[RDX + 0x20] *)
(*    1213873: LEA RDX,[RDX + 0x20] *)
| 0x1285b1 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x10, 8) , (const, 0x20, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDX) (Word 0x20 64)) $;
	(* (register, 0x10, 8) COPY (unique, 0x4780, 8) *)
	Move R_RDX (Var (V_TEMP 0x4780))
)

(* 0x001285b5: MOV qword ptr [RDI],R8 *)
(*    1213877: MOV qword ptr [RDI],R8 *)
| 0x1285b5 => Some (3,
	(* (unique, 0x6a80, 8) COPY (register, 0x80, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R8) $;
	(*  ---  STORE (const, 0x1b1, 4) , (register, 0x38, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var R_RDI) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x001285b8: MOV qword ptr [RDI + 0x8],R9 *)
(*    1213880: MOV qword ptr [RDI + 0x8],R9 *)
| 0x1285b8 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x38, 8) , (const, 0x8, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDI) (Word 0x8 64)) $;
	(* (unique, 0x6a80, 8) COPY (register, 0x88, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R9) $;
	(*  ---  STORE (const, 0x1b1, 4) , (unique, 0x4780, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var (V_TEMP 0x4780)) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x001285bc: MOV qword ptr [RDI + 0x10],R10 *)
(*    1213884: MOV qword ptr [RDI + 0x10],R10 *)
| 0x1285bc => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x38, 8) , (const, 0x10, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDI) (Word 0x10 64)) $;
	(* (unique, 0x6a80, 8) COPY (register, 0x90, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R10) $;
	(*  ---  STORE (const, 0x1b1, 4) , (unique, 0x4780, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var (V_TEMP 0x4780)) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x001285c0: MOV qword ptr [RDI + 0x18],R11 *)
(*    1213888: MOV qword ptr [RDI + 0x18],R11 *)
| 0x1285c0 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x38, 8) , (const, 0x18, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDI) (Word 0x18 64)) $;
	(* (unique, 0x6a80, 8) COPY (register, 0x98, 8) *)
	Move (V_TEMP 0x6a80) (Var R_R11) $;
	(*  ---  STORE (const, 0x1b1, 4) , (unique, 0x4780, 8) , (unique, 0x6a80, 8) *)
	Move V_MEM64 (Store (Var V_MEM64) (Var (V_TEMP 0x4780)) (Cast CAST_UNSIGNED 64 (Var (V_TEMP 0x6a80))) LittleE 8)
)

(* 0x001285c4: LEA RDI,[RDI + 0x20] *)
(*    1213892: LEA RDI,[RDI + 0x20] *)
| 0x1285c4 => Some (4,
	(* (unique, 0x4780, 8) INT_ADD (register, 0x38, 8) , (const, 0x20, 8) *)
	Move (V_TEMP 0x4780) (BinOp OP_PLUS (Var R_RDI) (Word 0x20 64)) $;
	(* (register, 0x38, 8) COPY (unique, 0x4780, 8) *)
	Move R_RDI (Var (V_TEMP 0x4780))
)

(* 0x001285c8: INC EAX *)
(*    1213896: INC EAX *)
| 0x1285c8 => Some (2,
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x0, 4) , (const, 0x1, 4) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Extract 31 0 (Var R_RAX)) (Word 0x1 32)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Word 0x1 32) (Word 31 32)) (Word 1 32))) (Word 1 32))))) $;
	(* (register, 0x0, 4) INT_ADD (register, 0x0, 4) , (const, 0x1, 4) *)
	Move R_RAX (Cast CAST_SIGNED 64 (BinOp OP_PLUS (Extract 31 0 (Var R_RAX)) (Word 0x1 32))) $;
	(* (register, 0x0, 8) INT_ZEXT (register, 0x0, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RAX))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (unique, 0x2c180, 4) INT_AND (register, 0x0, 4) , (const, 0xff, 4) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Extract 31 0 (Var R_RAX)) (Word 0xff 32)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 4) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x001285ca: DEC EAX *)
(*    1213898: DEC EAX *)
| 0x1285ca => Some (2,
	(* (register, 0x20b, 1) INT_SBORROW (register, 0x0, 4) , (const, 0x1, 4) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_MINUS (Extract 31 0 (Var R_RAX)) (Word 0x1 32)) (Word 31 32)) (Word 1 32))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_MINUS (Extract 31 0 (Var R_RAX)) (Word 0x1 32)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Word 0x1 32) (Word 31 32)) (Word 1 32))) (Word 1 32))))) $;
	(* (register, 0x0, 4) INT_SUB (register, 0x0, 4) , (const, 0x1, 4) *)
	Move R_RAX (Cast CAST_SIGNED 64 (BinOp OP_MINUS (Extract 31 0 (Var R_RAX)) (Word 0x1 32))) $;
	(* (register, 0x0, 8) INT_ZEXT (register, 0x0, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RAX))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (unique, 0x2c180, 4) INT_AND (register, 0x0, 4) , (const, 0xff, 4) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Extract 31 0 (Var R_RAX)) (Word 0xff 32)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 4) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x001285cc: JNZ 0x00128517 *)
(*    1213900: JNZ 0x00128517 *)
| 0x1285cc => Some (6,
	(* (unique, 0x12780, 1) BOOL_NEGATE (register, 0x206, 1) *)
	Move (V_TEMP 0x12780) (UnOp OP_NOT (Var R_ZF)) $;
	(*  ---  CBRANCH (ram, 0x128517, 8) , (unique, 0x12780, 1) *)
	If (Cast CAST_LOW 1 (Var (V_TEMP 0x12780))) (
		Jmp (Word 0x128517 64)
	) (* else *) (
		Nop
	)
)

(* 0x001285d2: ADC EAX,EAX *)
(*    1213906: ADC EAX,EAX *)
| 0x1285d2 => Some (2,
	(* (unique, 0x2b600, 4) INT_ZEXT (register, 0x200, 1) *)
	Move (V_TEMP 0x2b600) (Cast CAST_UNSIGNED 32 (Var R_CF)) $;
	(* (register, 0x200, 1) INT_CARRY (register, 0x0, 4) , (register, 0x0, 4) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_LT (BinOp OP_PLUS (Extract 31 0 (Var R_RAX)) (Extract 31 0 (Var R_RAX))) (Extract 31 0 (Var R_RAX)))) $;
	(* (register, 0x20b, 1) INT_SCARRY (register, 0x0, 4) , (register, 0x0, 4) *)
	Move R_OF (Cast CAST_LOW 1 (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Extract 31 0 (Var R_RAX)) (Extract 31 0 (Var R_RAX))) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Extract 31 0 (Var R_RAX)) (Word 31 32)) (Word 1 32))) (Word 1 32))))) $;
	(* (unique, 0x2b800, 4) INT_ADD (register, 0x0, 4) , (register, 0x0, 4) *)
	Move (V_TEMP 0x2b800) (BinOp OP_PLUS (Extract 31 0 (Var R_RAX)) (Extract 31 0 (Var R_RAX))) $;
	(* (unique, 0x2b880, 1) INT_CARRY (unique, 0x2b800, 4) , (unique, 0x2b600, 4) *)
	Move (V_TEMP 0x2b880) (Cast CAST_UNSIGNED 8 (BinOp OP_LT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Var (V_TEMP 0x2b800)))) $;
	(* (register, 0x200, 1) BOOL_OR (register, 0x200, 1) , (unique, 0x2b880, 1) *)
	Move R_CF (Cast CAST_LOW 1 (BinOp OP_OR (Var R_CF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b880))))) $;
	(* (unique, 0x2b980, 1) INT_SCARRY (unique, 0x2b800, 4) , (unique, 0x2b600, 4) *)
	Move (V_TEMP 0x2b980) (Cast CAST_LOW 8 (BinOp OP_AND (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600))) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 31 32)) (Word 1 32))) (BinOp OP_XOR (BinOp OP_XOR (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b800)) (Word 31 32)) (Word 1 32)) (BinOp OP_AND (BinOp OP_RSHIFT (Var (V_TEMP 0x2b600)) (Word 31 32)) (Word 1 32))) (Word 1 32)))) $;
	(* (register, 0x20b, 1) BOOL_XOR (register, 0x20b, 1) , (unique, 0x2b980, 1) *)
	Move R_OF (Cast CAST_LOW 1 (BinOp OP_XOR (Var R_OF) (Cast CAST_LOW 1 (Var (V_TEMP 0x2b980))))) $;
	(* (register, 0x0, 4) INT_ADD (unique, 0x2b800, 4) , (unique, 0x2b600, 4) *)
	Move R_RAX (Cast CAST_SIGNED 64 (BinOp OP_PLUS (Var (V_TEMP 0x2b800)) (Var (V_TEMP 0x2b600)))) $;
	(* (register, 0x0, 8) INT_ZEXT (register, 0x0, 4) *)
	Move R_RAX (Cast CAST_UNSIGNED 64 (Extract 31 0 (Var R_RAX))) $;
	(* (register, 0x207, 1) INT_SLESS (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_SF (Cast CAST_LOW 1 (BinOp OP_SLT (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (register, 0x206, 1) INT_EQUAL (register, 0x0, 4) , (const, 0x0, 4) *)
	Move R_ZF (Cast CAST_LOW 1 (BinOp OP_EQ (Extract 31 0 (Var R_RAX)) (Word 0x0 32))) $;
	(* (unique, 0x2c180, 4) INT_AND (register, 0x0, 4) , (const, 0xff, 4) *)
	Move (V_TEMP 0x2c180) (BinOp OP_AND (Extract 31 0 (Var R_RAX)) (Word 0xff 32)) $;
	(* (unique, 0x2c200, 1) POPCOUNT (unique, 0x2c180, 4) *)
	Move (V_TEMP 0x2c200) (Cast CAST_LOW 8 (UnOp OP_POPCOUNT (Var (V_TEMP 0x2c180)))) $;
	(* (unique, 0x2c280, 1) INT_AND (unique, 0x2c200, 1) , (const, 0x1, 1) *)
	Move (V_TEMP 0x2c280) (BinOp OP_AND (Var (V_TEMP 0x2c200)) (Word 0x1 8)) $;
	(* (register, 0x202, 1) INT_EQUAL (unique, 0x2c280, 1) , (const, 0x0, 1) *)
	Move R_PF (Cast CAST_LOW 1 (BinOp OP_EQ (Var (V_TEMP 0x2c280)) (Word 0x0 8)))
)

(* 0x001285d4: RET *)
(*    1213908: RET *)
| 0x1285d4 => Some (1,
	(* (register, 0x288, 8) LOAD (const, 0x1b1, 8) , (register, 0x20, 8) *)
	Move R_RIP (Load (Var V_MEM64) (Var R_RSP) LittleE 8) $;
	(* (register, 0x20, 8) INT_ADD (register, 0x20, 8) , (const, 0x8, 8) *)
	Move R_RSP (BinOp OP_PLUS (Var R_RSP) (Word 0x8 64)) $;
	(*  ---  RETURN (register, 0x288, 8) *)
	Jmp (Var R_RIP)
)

| _ => None
end.

(* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *
 *                                                         *
 *                  Well-typed Theorem                     *
 *                                                         *
 * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *)

Theorem welltyped: welltyped_prog x64typctx libgmp_so_10_5_0___gmpn_add_nc_amd64.
Proof. Picinae_typecheck. Qed.
