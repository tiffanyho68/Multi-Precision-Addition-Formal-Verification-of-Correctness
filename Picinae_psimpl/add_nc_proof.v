(*
   WHAT WE PROVE (one theorem, add_nc_correct):
     If the precondition holds at entry, then at every RET the
     postcondition holds.
       precondition : valid, non-overlapping arrays, n >= 1, cin <= 1
       postcondition: dest + 2^(64n) * RAX = U + V + cin, RAX is 0 or 1,
                      memory outside dest unchanged, return address intact


   The 10 stretches inside add_nc_correct (each is one goal)
       E1  entry      -> 0x128594            (n >= 4)
       E2  entry      -> 0x128517            (n < 4)
       H1  0x128594   -> 0x128560            (RCX <> 0)
       H2  0x128594   -> 0x1285cc            (RCX = 0, runs the final block)
       B1  0x128560   -> 0x128594            (one full loop pass, k -> k+1)
       X1  0x1285cc   -> 0x128517            (leftover limbs, r <> 0)
       X2  0x1285cc   -> RET 0x1285d4        (no leftovers, r = 0)
       T1  0x128517   -> RET 0x128526        (1 leftover limb)
       T2  0x128517   -> RET 0x12853f        (2 leftover limbs)
       T3  0x128517   -> RET 0x12855d        (3 leftover limbs)
     The postcondition is proved 4 times: in X2, T1, T2, T3.
     The loop head (0x128594) is only ever reached from E1 and B1, so those
     two stretches are the ones that must establish its invariant.
*)


From Stdlib Require Import Utf8.
From Stdlib Require Import NArith Lia.
Require Import Picinae.Picinae_amd64.
Require Import Picinae_theory.
Require Import Picinae_core.
Require Import Picinae_auto.
Require Import libgmp_so_10_5_0___gmpn_add_nc_amd64.

Import X64Notations.
Open Scope N.

Definition add_nc := libgmp_so_10_5_0___gmpn_add_nc_amd64.

(* ------------------------------------------------------------------ *)
(* 0. The program is well-typed (done).                                *)
(* ------------------------------------------------------------------ *)
Theorem add_nc_welltyped: welltyped_prog x64typctx add_nc.
Proof. Picinae_typecheck. Qed.

(* ------------------------------------------------------------------ *)
(* 1. Exits: the addresses of the four RET instructions.              *)
(*    Postconditions are stated in the state BEFORE the RET runs.      *)
(*      0x128526  ends the 1-leftover-limb path                        *)
(*      0x12853f  ends the 2-leftover-limb path                        *)
(*      0x12855d  ends the 3-leftover-limb path                        *)
(*      0x1285d4  ends the loop path (n is a multiple of 4)            *)
(* ------------------------------------------------------------------ *)
Definition add_nc_exit (t:trace) :=
  match t with (Addr a,_)::_ => match a with
  | 0x128526 | 0x12853f | 0x12855d | 0x1285d4 => true
  | _ => false
  end | _ => false end.

(* ------------------------------------------------------------------ *)
(* 2. Definitions used in the invariants.                              *)
(* ------------------------------------------------------------------ *)

(* The number made of k little-endian 64-bit limbs starting at address a. *)
Definition nlimbs (m:memory) (a k:N) : N := getmem 64 LittleE (8*k) m a.

(* m2 equals m1 on every byte outside the destination [d, d + 8n). *)
Definition frame (m1 m2:memory) (d n:N) : Prop :=
  forall a, 8*n <= msub 64 a d -> getbyte m2 a 64 = getbyte m1 a 64.

(* ------------------------------------------------------------------ *)
(* 3. The invariants (checkpoints). One match arm per address.         *)
(*                                                                     *)
(*    Names used in the arms:                                          *)
(*      m              memory at entry                                 *)
(*      sp             RSP at entry (return address is at m Ⓠ[sp])     *)
(*      d u v n cin    destination, the two sources, length, carry-in  *)
(*      B = n/4        number of full 4-limb blocks                    *)
(*      r = n mod 4    number of leftover limbs                        *)
(*      c = 4*B        limbs done by the loop                          *)
(*      k              blocks done so far (inside the loop)            *)
(*                                                                     *)
(*    Every arm states the frame (memory outside the destination is    *)
(*    unchanged). Pointer arithmetic uses modular addition (⊕).        *)
(*                                                                     *)
(*    INDEX (4 checkpoint invariants + the postcondition):             *)
(*      1. LOOP HEAD   0x128594   the loop invariant (needed)          *)
(*      2. LOOP BODY   0x128560   start of one full loop pass          *)
(*      3. LOOP EXIT   0x1285cc   after the final block                *)
(*      4. TAILS       0x128517   1 to 3 leftover limbs                *)
(*      5. POSTCONDITION  the four RETs                                *)
(*    Each arm below has WHAT / WHY / HOW IT IS PROVED. Strictly, only *)
(*    the loop head, tails join, and postcondition are required by the *)
(*    control flow; The loop body and loop exit invariants shorten the *)
(*    proofs.                                                          *)
(* ------------------------------------------------------------------- *)
Definition add_nc_invs (m:memory) (sp d u v n cin:N) (t:trace)
  : option Prop :=
  let B := n / 4 in
  let r := n mod 4 in
  let c := 4*B in
  match t with (Addr a, s)::_ =>
    match a with
  (* INVARIANT 1: LOOP HEAD (0x128594, instruction MOV R10,[RSI+0x10]).
     WHAT: each time execution gets here, k blocks of 4 limbs are done and
       k < B. Counter, RAX (= r), the three pointers and the preloaded R8/R9
       match k.
       ZF is 1 exactly when RCX is 0, because the JNZ just after reads it.
       The carry equation holds for the first 4k limbs. R10 and R11 are
       not listed: the first two instructions here load them.
     WHY: this is THE loop invariant. The only cycle in the code passes
       through this address, so the proof needs a fact here that is true
       on the first visit and again after every pass.
     HOW IT IS PROVED:
       Arrive from entry (stretch E1): k = 0, RCX = B - 1, R8/R9 loaded,
         CF = cin (BT copies bit 0 of cin, and cin <= 1), so the equation
         is trivial (nlimbs_0, cin_bt0).
       Arrive from a loop pass (stretch B1): the pass shows this invariant
         again with k + 1 (limb_block, block_equation, nlimbs_four,
         store4_nlimbs_mod, frame_store, frame_weaken).
       Leave: RCX <> 0 goes to the loop body (H1); RCX = 0 runs the final
         block and goes to the loop exit (H2). *)
  | 0x128594 => Some (∃ k, k < B /\ frame m (s V_MEM64) d (4*k) /\
        s R_RCX = B - 1 - k /\
        s R_RAX = r /\
        s R_RSI = u ⊕ 32*k /\ s R_RDX = v ⊕ 32*k /\ s R_RDI = d ⊕ 32*k /\
        s R_R8 = (m Ⓠ[u ⊕ 32*k]) /\ s R_R9 = (m Ⓠ[u ⊕ (32*k + 8)]) /\
        s R_ZF = (if s R_RCX =? 0 then 1 else 0) /\
        nlimbs (s V_MEM64) d (4*k) + 2^(256*k) * s R_CF
          = nlimbs m u (4*k) + nlimbs m v (4*k) + cin)

  (* INVARIANT 2: LOOP BODY (0x128560, instruction ADC R8,[RDX]).
     WHAT: we are about to add one more block of 4 limbs, and more blocks
       follow after it (k + 1 < B). Same facts as the loop head, except ZF is
       dropped and R10 and R11 are now loaded, so all four u limbs of the
       block are in R8..R11.
     WHY: it splits the loop into a short half (head -> here) and the
       heavy half (one full pass).
     HOW IT IS PROVED, in two directions:
       Arrive (stretch H1): from the head invariant, the code only loads
         R10/R11 (src_limb_plain says they hold the original u limbs) and then
         jumps here because RCX <> 0, which gives k + 1 < B. Everything
         else is carried over unchanged.
       Use (stretch B1): from here, run 4 ADCs, 4 stores, the pointer
         updates, DEC RCX and the preloads, and show the LOOP HEAD
         invariant holds with k + 1. Uses limb_block, block_equation,
         nlimbs_four, store4_nlimbs_mod, frame_store, frame_weaken,
         src_limb_plain. *)
  | 0x128560 => Some (∃ k, k + 1 < B /\ frame m (s V_MEM64) d (4*k) /\
        s R_RCX = B - 1 - k /\ s R_RAX = r /\
        s R_RSI = u ⊕ 32*k /\ s R_RDX = v ⊕ 32*k /\ s R_RDI = d ⊕ 32*k /\
        s R_R8  = (m Ⓠ[u ⊕ 32*k])      /\ s R_R9  = (m Ⓠ[u ⊕ (32*k + 8)]) /\
        s R_R10 = (m Ⓠ[u ⊕ (32*k + 16)]) /\ s R_R11 = (m Ⓠ[u ⊕ (32*k + 24)]) /\
        nlimbs (s V_MEM64) d (4*k) + 2^(256*k) * s R_CF
          = nlimbs m u (4*k) + nlimbs m v (4*k) + cin)

  (* INVARIANT 3: LOOP EXIT (0x1285cc, instruction JNZ 0x128517).
     WHAT: the final block is done, so all c = 4B full-block limbs are
       written. ZF says whether there are no leftover limbs (r = 0): the
       JNZ right here reads it. The pointers use ⊕ (mod 2^64), which
       covers a pointer landing exactly at the end of memory.
     WHY: it separates the final block arithmetic from the decision
       between the tails and the exit.
     HOW IT IS PROVED, in two directions:
       Arrive (stretch H2): from the loop head with RCX = 0 (so k = B - 1),
         run the final block: 4 ADCs and 4 stores give the carry equation
         for 4B limbs (limb_block, block_equation, nlimbs_four,
         store4_nlimbs_mod, frame_store). INC/DEC EAX
         leaves RAX = r and sets ZF = (r = 0).
       Use: if ZF = 0 (X1) the facts carry straight into the TAILS
         invariant. If ZF = 1 (X2) then n = 4B (since n mod 4 = 0),
         ADC EAX,EAX sets RAX = CF, and the POSTCONDITION follows. *)
  | 0x1285cc => Some (frame m (s V_MEM64) d c /\ 0 < B /\
        s R_RAX = r /\ s R_ZF = (if r =? 0 then 1 else 0) /\
        s R_RSI = u ⊕ 8*c /\ s R_RDX = v ⊕ 8*c /\
        s R_RDI = d ⊕ 8*c /\
        nlimbs (s V_MEM64) d c + 2^(64*c) * s R_CF
          = nlimbs m u c + nlimbs m v c + cin)

  (* INVARIANT 4: TAILS (0x128517, instruction DEC EAX).
     WHAT: c limbs are done (c = 0 if n < 4) and 1 to 3 limbs are left
       (0 < r, RAX = r). Pointers have moved 8*c bytes. The carry equation
       holds for the c limbs.
     WHY: two paths join here (entry when n < 4, and the loop exit when
       r <> 0). One checkpoint stops the proof being done twice.
     HOW IT IS PROVED:
       Arrive from entry (E2): c = 0, so the equation is CF = cin.
       Arrive from the loop exit (X1): ZF = 0 means r <> 0; the facts
         carry over unchanged.
       Leave: split on r = 1, 2, 3 (T1, T2, T3). Each runs r single-limb
         ADCs and stores (add_nc_tail1/2/3, via tail1_post, tail2_post,
         tail3_post, built on limb_adc, limb_block2/3, nlimbs_store_next_mod,
         frame_store_idx), sets RAX = CF, and proves the POSTCONDITION at
         its RET. *)
  | 0x128517 => Some (frame m (s V_MEM64) d c /\
        0 < r /\ s R_RAX = r /\
        s R_RSI = u ⊕ 8*c /\ s R_RDX = v ⊕ 8*c /\ s R_RDI = d ⊕ 8*c /\
        nlimbs (s V_MEM64) d c + 2^(64*c) * s R_CF
          = nlimbs m u c + nlimbs m v c + cin)
  (* POSTCONDITION: at each of the four RETs (0x128526, 0x12853f,
     0x12855d, 0x1285d4).
     WHAT: the answer is correct (destination + 2^(64n) * RAX = U + V +
       cin), RAX (the carry) is 0 or 1, memory outside the destination is
       unchanged, and the return address is intact.
     WHY: this is what the whole proof is for.
     HOW IT IS PROVED: it is the last goal of the tails case (T1, T2, T3,
       via tail1_post, tail2_post, tail3_post) and of the loop-exit case
       (X2). RAX <= 1 comes from RAX = CF and CF being 0 or 1. The return
       address is read back with frame_read_noverlap at sp, using the
       hypothesis D_SP. *)
  | 0x128526 | 0x12853f | 0x12855d | 0x1285d4 => Some (frame m (s V_MEM64) d n /\
        s R_RAX <= 1 /\
        nlimbs (s V_MEM64) d n + 2^(64*n) * s R_RAX
          = nlimbs m u n + nlimbs m v n + cin /\
        (s V_MEM64) Ⓠ[sp] = (m Ⓠ[sp]))

  | _ => None
  end | _ => None end.

(* ------------------------------------------------------------------ *)
(* 4. Helper lemmas. They must stay ABOVE add_nc_correct (a lemma must  *)
(*    be defined before it is used). All of them are fully proved.     *)
(*    Add new ones in this section.                                    *)
(* ------------------------------------------------------------------ *)

(* A 0-limb number is 0. Hint: unfold nlimbs, then getmem_0. *)
Lemma nlimbs_0: forall m a, nlimbs m a 0 = 0.
Proof.
  intros m a.
  unfold nlimbs.
  simpl.
  reflexivity.
Qed.

(* One more limb adds that limb times 2^(64k).
   Hint: getmem_split, fold_cbits, getmem_bound turn the shift-and-or
   (cbits) into a plain sum. *)
Lemma nlimbs_succ: forall m a k,
  nlimbs m a (k+1) = nlimbs m a k + 2^(64*k) * (m Ⓠ[a + 8*k]).
Proof.
  intros m a k.
  unfold nlimbs.
  replace (8 * (k+1)) with (8*k + 8) by nia.
  rewrite (getmem_split 64 LittleE (8*k) 8 m a).
  rewrite cbits_add.
    - replace (8 * k * 8) with (64 * k) by nia.
    nia.
  - apply getmem_bound.
Qed.

(* One ADC exactly as the lifter writes it:
     t = a+b (wrapped),  carry1 = (t < a),
     r = t+c (wrapped),  carry2 = (r < t),
     new carry flag = carry1 OR carry2,  new register = r.
   Before relying on this, step one ADC in Coq and compare the goal with
   these definitions (notation may differ). *)
Definition adc_res (a b c:N) : N := ((a + b) mod 2^64 + c) mod 2^64.
Definition adc_cy (a b c:N) : N :=
  N.lor (if (a + b) mod 2^64 <? a then 1 else 0)
        (if adc_res a b c <? (a + b) mod 2^64 then 1 else 0).

Lemma adc_res_bound: forall a b c,
  adc_res a b c < 2^64.
Proof.
  intros a b c.
  unfold adc_res.
  apply mp2_mod_lt.
Qed.

Lemma adc_cy_bound: forall a b c,
  adc_cy a b c <= 1.
Proof.
  intros a b c.
  unfold adc_cy.
  destruct ((a + b) mod 2^64 <? a);
  destruct (adc_res a b c <? (a + b) mod 2^64);
  simpl;
  lia.
Qed.

Lemma add_wrap_carry: forall a b,
  a < 2^64 ->
  b < 2^64 ->
  (a + b) mod 2^64
    + 2^64 * (if (a + b) mod 2^64 <? a then 1 else 0)
    = a + b.
Proof.
  intros a b Ha Hb.
  pose proof (N.div_mod (a + b) (2^64) ltac:(discriminate)) as Hdiv.
  pose proof (N.mod_lt (a + b) (2^64) ltac:(discriminate)) as Hlt.
  set (q := (a + b) / 2^64) in *.
  set (r := (a + b) mod 2^64) in *.
  assert (Hq : q = 0 \/ q = 1) by nia.
  destruct (r <? a) eqn:E.
  - apply N.ltb_lt in E.
    destruct Hq as [Hq | Hq]; rewrite Hq in Hdiv; nia.
  - apply N.ltb_ge in E.
    destruct Hq as [Hq | Hq]; rewrite Hq in Hdiv; nia.
Qed.

Lemma add_carry_in: forall t c,
  t < 2^64 ->
  c <= 1 ->
  (t + c) mod 2^64
    + 2^64 * (if (t + c) mod 2^64 <? t then 1 else 0)
    = t + c.
Proof.
  intros t c Ht Hc.
  apply add_wrap_carry.
  - exact Ht.
  - nia.
Qed.

(* What one ADC computes: result + 2^64 * carry = a + b + carry-in. *)
Lemma limb_adc: forall a b c,
  a < 2^64 ->
  b < 2^64 ->
  c <= 1 ->
  adc_res a b c + 2^64 * adc_cy a b c = a + b + c
  /\ adc_cy a b c <= 1.
Proof.
  intros a b c Ha Hb Hc.
  split; [| apply adc_cy_bound ].

  assert (Ht : (a + b) mod 2^64 < 2^64) by apply mp2_mod_lt.
  pose proof (add_wrap_carry a b Ha Hb) as H1.
  pose proof (add_carry_in ((a + b) mod 2^64) c Ht Hc) as H2.

  unfold adc_cy, adc_res.            (* this order, so nothing stays folded *)
  unfold adc_res in *.               (* in case it reappears in H1/H2/goal *)

  set (t := (a + b) mod 2^64) in *.
  set (r := (t + c) mod 2^64) in *.

  revert H1 H2.
  destruct (t <? a) eqn:Hca; destruct (r <? t) eqn:Hcb; intros H1 H2.

  - (* both carries: impossible, t + c <= 2^64 - 1 but r + 2^64 = t + c *)
    exfalso. lia.
  - rewrite N.lor_0_r. lia.
  - rewrite N.lor_0_l. lia.
  - rewrite N.lor_0_l. lia.
Qed.


(* Four chained ADCs make one 4-limb block. Follows from limb_adc 4 times. *)
Lemma limb_block: forall a0 a1 a2 a3 b0 b1 b2 b3 c0,
  a0 < 2^64 -> a1 < 2^64 -> a2 < 2^64 -> a3 < 2^64 ->
  b0 < 2^64 -> b1 < 2^64 -> b2 < 2^64 -> b3 < 2^64 -> c0 <= 1 ->
  let r0 := adc_res a0 b0 c0 in let c1 := adc_cy a0 b0 c0 in
  let r1 := adc_res a1 b1 c1 in let c2 := adc_cy a1 b1 c1 in
  let r2 := adc_res a2 b2 c2 in let c3 := adc_cy a2 b2 c2 in
  let r3 := adc_res a3 b3 c3 in let c4 := adc_cy a3 b3 c3 in
  r0 + 2^64*r1 + 2^128*r2 + 2^192*r3 + 2^256*c4
    = (a0 + 2^64*a1 + 2^128*a2 + 2^192*a3)
    + (b0 + 2^64*b1 + 2^128*b2 + 2^192*b3) + c0
  /\ c4 <= 1.
Proof.
  intros a0 a1 a2 a3 b0 b1 b2 b3 c0 Ha0 Ha1 Ha2 Ha3 Hb0 Hb1 Hb2 Hb3 Hc0.
  cbv zeta.
  destruct (limb_adc a0 b0 c0 Ha0 Hb0 Hc0) as [E0 C1].
  destruct (limb_adc a1 b1 (adc_cy a0 b0 c0) Ha1 Hb1 C1) as [E1 C2].
  destruct (limb_adc a2 b2 (adc_cy a1 b1 (adc_cy a0 b0 c0)) Ha2 Hb2 C2) as [E2 C3].
  destruct (limb_adc a3 b3 (adc_cy a2 b2 (adc_cy a1 b1 (adc_cy a0 b0 c0))) Ha3 Hb3 C3) as [E3 C4].
  split; [| exact C4 ].
  nia.
Qed.


(* Two chained ADCs. Follows from limb_adc 2 times.
    Can use for T2 *)
Lemma limb_block2: forall a0 a1 b0 b1 c0,
  a0 < 2^64 -> a1 < 2^64 ->
  b0 < 2^64 -> b1 < 2^64 -> c0 <= 1 ->
  let r0 := adc_res a0 b0 c0 in let c1 := adc_cy a0 b0 c0 in
  let r1 := adc_res a1 b1 c1 in let c2 := adc_cy a1 b1 c1 in
  r0 + 2^64*r1 + 2^128*c2
    = (a0 + 2^64*a1)
    + (b0 + 2^64*b1) + c0
  /\ c2 <= 1.
Proof.
  intros a0 a1 b0 b1 c0 Ha0 Ha1 Hb0 Hb1 Hc0.
  cbv zeta.
  destruct (limb_adc a0 b0 c0 Ha0 Hb0 Hc0) as [E0 C1].
  destruct (limb_adc a1 b1 (adc_cy a0 b0 c0) Ha1 Hb1 C1) as [E1 C2].
  split; [| exact C2 ].
  nia.
Qed.


(* Three chained ADCs. Follows from limb_adc 3 times.
    Can use for T3 *)
Lemma limb_block3: forall a0 a1 a2 b0 b1 b2 c0,
  a0 < 2^64 -> a1 < 2^64 -> a2 < 2^64 ->
  b0 < 2^64 -> b1 < 2^64 -> b2 < 2^64 -> c0 <= 1 ->
  let r0 := adc_res a0 b0 c0 in let c1 := adc_cy a0 b0 c0 in
  let r1 := adc_res a1 b1 c1 in let c2 := adc_cy a1 b1 c1 in
  let r2 := adc_res a2 b2 c2 in let c3 := adc_cy a2 b2 c2 in
  r0 + 2^64*r1 + 2^128*r2 + 2^192*c3
    = (a0 + 2^64*a1 + 2^128*a2)
    + (b0 + 2^64*b1 + 2^128*b2) + c0
  /\ c3 <= 1.
Proof.
  intros a0 a1 a2 b0 b1 b2 c0 Ha0 Ha1 Ha2 Hb0 Hb1 Hb2 Hc0.
  cbv zeta.
  destruct (limb_adc a0 b0 c0 Ha0 Hb0 Hc0) as [E0 C1].
  destruct (limb_adc a1 b1 (adc_cy a0 b0 c0) Ha1 Hb1 C1) as [E1 C2].
  destruct (limb_adc a2 b2 (adc_cy a1 b1 (adc_cy a0 b0 c0)) Ha2 Hb2 C2) as [E2 C3].
  split; [| exact C3 ].
  nia.
Qed.

(* n splits into full blocks plus leftover limbs. Hint: N.div_mod. *)
Lemma blocks_plus_rem: forall n, 4*(n/4) + n mod 4 = n.
Proof.
  intros n.
  symmetry.
  apply N.div_mod.
  discriminate.
Qed.

(* Memory is equal to itself, so the frame holds at the start. *)
Lemma frame_refl: forall m d n, frame m m d n.
Proof.
  intros m d n.
  unfold frame.
  intros a H.
  reflexivity.
Qed.

Lemma msub_abs: forall M xm ym,
  xm < M -> ym < M ->
  (ym <= xm /\ (xm + (M - ym)) mod M = xm - ym) \/
  (xm < ym /\ (xm + (M - ym)) mod M = xm + M - ym).
Proof.
  intros M xm ym Hx Hy.
  assert (HM : M <> 0) by lia.
  destruct (N.le_gt_cases ym xm) as [E | E].
  - left. split; [exact E |].
    replace (xm + (M - ym)) with ((xm - ym) + 1 * M) by lia.
    rewrite N.mod_add by exact HM.
    apply N.mod_small. lia.
  - right. split; [exact E |].
    rewrite N.mod_small by lia.
    lia.
Qed.

Lemma msub64_spec: forall x y,
  (y mod 2^64 <= x mod 2^64 /\ msub 64 x y = x mod 2^64 - y mod 2^64) \/
  (x mod 2^64 < y mod 2^64 /\ msub 64 x y = x mod 2^64 + 2^64 - y mod 2^64).
Proof.
  intros x y.
  assert (HM : 2^64 <> 0) by (apply N.pow_nonzero; discriminate).
  unfold msub.
  rewrite <- (N.add_mod_idemp_l x (2^64 - y mod 2^64) (2^64) HM).
  exact (msub_abs (2^64) (x mod 2^64) (y mod 2^64)
           (N.mod_lt _ _ HM) (N.mod_lt _ _ HM)).
Qed.

Lemma msub_sub_abs: forall M p q e X1 X2 X4,
  p < M -> q < M -> e < M ->
  ((q <= p /\ X1 = p - q) \/ (p < q /\ X1 = p + M - q)) ->
  ((e <= p /\ X2 = p - e) \/ (p < e /\ X2 = p + M - e)) ->
  ((e <= q /\ X4 = q - e) \/ (q < e /\ X4 = q + M - e)) ->
  X4 <= X2 -> X1 = X2 - X4.
Proof.
  intros M p q e X1 X2 X4 Hp Hq He S1 S2 S4 H.
  destruct S1 as [[A1 B1] | [A1 B1]];
  destruct S2 as [[A2 B2] | [A2 B2]];
  destruct S4 as [[A4 B4] | [A4 B4]];
  lia.
Qed.

Lemma msub_sub: forall a' a d,
  msub 64 a d <= msub 64 a' d ->
  msub 64 a' a = msub 64 a' d - msub 64 a d.
Proof.
  intros a' a d H.
  assert (HM : 2^64 <> 0) by (apply N.pow_nonzero; discriminate).
  exact (msub_sub_abs (2^64) (a' mod 2^64) (a mod 2^64) (d mod 2^64)
           (msub 64 a' a) (msub 64 a' d) (msub 64 a d)
           (N.mod_lt _ _ HM) (N.mod_lt _ _ HM) (N.mod_lt _ _ HM)
           (msub64_spec a' a) (msub64_spec a' d) (msub64_spec a d) H).
Qed.

Lemma msub_read_abs: forall M p q e X1 X2 X3 X4 n,
  0 < M -> p < M -> q < M -> e < M ->
  ((q <= p /\ X1 = p - q) \/ (p < q /\ X1 = p + M - q)) ->
  ((e <= p /\ X2 = p - e) \/ (p < e /\ X2 = p + M - e)) ->
  ((q <= e /\ X3 = e - q) \/ (e < q /\ X3 = e + M - q)) ->
  ((e <= q /\ X4 = q - e) \/ (q < e /\ X4 = q + M - e)) ->
  8 <= X3 -> 8*n <= X4 -> X1 < 8 ->
  8*n <= X2.
Proof.
  intros M p q e X1 X2 X3 X4 n HM Hp Hq He S1 S2 S3 S4 H1 H2 H3.
  destruct S1 as [[A1 B1] | [A1 B1]];
  destruct S2 as [[A2 B2] | [A2 B2]];
  destruct S3 as [[A3 B3] | [A3 B3]];
  destruct S4 as [[A4 B4] | [A4 B4]];
  lia.
Qed.

Lemma msub_read: forall a' a d n,
  8 <= msub 64 d a -> 8*n <= msub 64 a d -> msub 64 a' a < 8 ->
  8*n <= msub 64 a' d.
Proof.
  intros a' a d n H1 H2 H3.
  assert (HM : 2^64 <> 0) by (apply N.pow_nonzero; discriminate).
  refine (msub_read_abs (2^64) (a' mod 2^64) (a mod 2^64) (d mod 2^64)
            (msub 64 a' a) (msub 64 a' d) (msub 64 d a) (msub 64 a d) n
            _ (N.mod_lt _ _ HM) (N.mod_lt _ _ HM) (N.mod_lt _ _ HM)
            (msub64_spec a' a) (msub64_spec a' d)
            (msub64_spec d a) (msub64_spec a d) H1 H2 H3).
  apply N.neq_0_lt_0. exact HM.
Qed.

(* A store that lands inside the destination keeps the frame.
   Hint: setmem_frame, applied to a byte outside the destination. *)
Lemma frame_store: forall m1 m2 d n a len e v,
  frame m1 m2 d n -> msub 64 a d + len <= 8*n ->
  frame m1 (setmem 64 e len m2 a v) d n.
Proof.
  intros m1 m2 d n a len e v F H.
  unfold frame in *.
  intros a' Ha'.
  rewrite (setmem_frame 64 e len m2 a v a').
  - apply F. exact Ha'.
  - assert (Hle : msub 64 a d <= msub 64 a' d) by lia.
    rewrite (msub_sub a' a d Hle).
    lia.
Qed.

(* Reading 8 bytes outside the destination gives the original value.
   Used for source limbs (u, v) and for the return address at sp.
   The two side conditions are the disjointness hypotheses (D_U, D_V,
   D_SP) of the main theorem. Hint: getmem_frame_mem. *)
Lemma frame_read: forall m1 m2 d n a,
  frame m1 m2 d n -> 8 <= msub 64 d a -> 8*n <= msub 64 a d ->
  (m2 Ⓠ[a]) = (m1 Ⓠ[a]).
Proof.
  intros m1 m2 d n a F H1 H2.
  apply getmem_frame_mem.
  intros a' Ha'.
  apply F.
  exact (msub_read a' a d n H1 H2 Ha').
Qed.

Lemma frame_read_noverlap : forall m1 m2 d k a,
  frame m1 m2 d k ->
  ~overlap 64 d (8*k) a 8 ->
  (m2 Ⓠ[a]) = (m1 Ⓠ[a]).
Proof.
  intros m1 m2 d k a Hfr Hno.
  destruct (N.eq_0_gt_0_cases k) as [-> | Hk].
  - (* k = 0: frame m1 m2 d 0 holds for every base address, including a ⊕ 8 *)
    assert (Hfr' : frame m1 m2 (a ⊕ 8) 0).
    { unfold frame in *. intros a' _. apply Hfr. lia. }
    apply (frame_read m1 m2 (a ⊕ 8) 0 a Hfr').
    + rewrite msub_mod_l, add_msub_l by lia.
      rewrite N.mod_small by lia. lia.
    + lia.
  - (* k > 0: 8 * k <> 0 and 8 <> 0 *)
    assert (Hno2 := noverlap_symmetry _ _ _ _ _ Hno).
    apply noverlap_sep in Hno, Hno2.
    destruct Hno as [Hno | H0]; [| lia].
    destruct Hno2 as [Hno2 | H0]; [| discriminate].
    exact (frame_read m1 m2 d k a Hfr Hno Hno2).
Qed.

Lemma frame_weaken : forall m1 m2 d k n,
  frame m1 m2 d k -> k <= n -> frame m1 m2 d n.
Proof.
  unfold frame. intros m1 m2 d k n Hfr Hle a Ha.
  apply Hfr. lia.
Qed.

(* A.1 limb inside [x, x+8n) is disjoint from the destination *)
Lemma disjoint_limb: forall d x n a,
  8 * n <= 2 ^ 64 ->
  8 * n <= msub 64 d x -> 8 * n <= msub 64 x d ->
  msub 64 a x + 8 <= 8 * n ->
  8 <= msub 64 d a /\ 8 * n <= msub 64 a d.
Proof.
  intros d x n a Hn H1 H2 Ha.
  assert (HM : 2 ^ 64 <> 0) by lia.
  pose proof (N.mod_lt d (2 ^ 64) HM) as Ed.
  pose proof (N.mod_lt x (2 ^ 64) HM) as Ex.
  pose proof (N.mod_lt a (2 ^ 64) HM) as Ea.
  pose proof (msub64_spec d x) as S1.
  pose proof (msub64_spec x d) as S2.
  pose proof (msub64_spec d a) as S3.
  pose proof (msub64_spec a d) as S4.
  pose proof (msub64_spec a x) as S5.
  generalize dependent (d mod 2 ^ 64); intros dm.
  generalize dependent (x mod 2 ^ 64); intros xm.
  generalize dependent (a mod 2 ^ 64); intros am.
  generalize dependent (2 ^ 64); intros M.
  intros.
  destruct S1 as [[A1 B1] | [A1 B1]]; destruct S2 as [[A2 B2] | [A2 B2]];
  destruct S3 as [[A3 B3] | [A3 B3]]; destruct S4 as [[A4 B4] | [A4 B4]];
  destruct S5 as [[A5 B5] | [A5 B5]];
  rewrite ?B1, ?B2, ?B3, ?B4, ?B5 in *;
  clear d x a B1 B2 B3 B4 B5;
  timeout 20 lia.
Qed.

Lemma src_limb_read : forall m m2 d x k j n,
  frame m m2 d k ->
  k <= j ->
  8 * (j + 1) <= 8 * n ->
  8 * n <= 2 ^ 64 ->
  (d = x \/ ~overlap 64 d (8 * n) x (8 * n)) ->
  (m2 Ⓠ[(x + 8 * j) mod 2^64]) = (m Ⓠ[x + 8 * j]).
Proof.
  intros m m2 d x k j n Hfr Hkj Hjn Hn64 [-> | Hno].
  - (* Case 1: d = x (in-place). [x, x+8*k) and [x+8*j, x+8*j+8) are disjoint since k <= j. *)
    rewrite getmem_mod_l.
    apply (frame_read_noverlap m m2 x k (x + 8 * j) Hfr).
    apply noverlap_symmetry.
    eapply noverlap_shrink with (a1 := x + 8 * k) (len1 := 8 * (n - k)).
    + replace (x + 8 * j) with ((x + 8 * k) + 8 * (j - k)) by lia.
      rewrite add_msub_l, N.mod_small by lia. lia.
    + apply noverlap_symmetry.
      replace (8 * n) with (8 * k + 8 * (n - k)) in * by lia.
      apply noverlap_sum. lia.
  - (* Case 2: ~overlap 64 d (8*n) x (8*n). *)
    rewrite getmem_mod_l.
    apply (frame_read_noverlap m m2 d k (x + 8 * j) Hfr).
    eapply noverlap_shrink with (a1 := d) (len1 := 8 * n).
    + rewrite msub_diag, N.add_0_l. lia.
    + apply noverlap_symmetry.
      eapply noverlap_shrink with (a1 := x) (len1 := 8 * n).
      * rewrite add_msub_l, N.mod_small by lia. lia.
      * apply noverlap_symmetry. exact Hno.
Qed.

(* A.3 PURE ARITHMETIC of one 4-limb block (no Picinae in it).
       E1 : carry equation before the block   (dest + 2^(256k)*c0 = U + V + cin)
       E2 : limb_block's conclusion           (R + 2^256*c4 = A + Bv + c0)
       result: carry equation after the block (k -> k+1).
       Used by H2 (final block) and by B1 (loop body). *)
Lemma block_equation: forall k D0 U0 V0 A Bv R cin c0 c4,
  D0 + 2^(256*k) * c0 = U0 + V0 + cin ->
  R + 2^256 * c4 = A + Bv + c0 ->
  (D0 + 2^(256*k) * R) + 2^(256*(k+1)) * c4
    = (U0 + 2^(256*k) * A) + (V0 + 2^(256*k) * Bv) + cin.
Proof.
  intros k D0 U0 V0 A Bv R cin c0 c4 E1 E2.
  replace (256*(k+1)) with (256*k + 256) by lia.
  rewrite N.pow_add_r.
  set (P := 2^(256*k)) in *.
  assert (E3 : P * (R + 2^256 * c4) = P * (A + Bv + c0))
    by (rewrite E2; reflexivity).
  nia.
Qed.

(* 1. A byte just above the first j limbs of d is not inside them.
      Used to show a store at d + 8j does not disturb limbs 0..j-1.        *)
Lemma msub_above: forall a' d j,
  8*(j+1) <= 2^64 ->
  msub 64 a' d < 8*j ->
  8 <= msub 64 a' (d + 8*j).
Proof.
  intros a' d j Hj Ha'.
  assert (Hoff : msub 64 (d + 8*j) d = 8*j).
  { rewrite add_msub_l. apply N.mod_small. lia. }
  assert (Hrev : msub 64 (d + 8*j) a' = 8*j - msub 64 a' d).
  { rewrite (msub_sub (d + 8*j) a' d), Hoff by lia. reflexivity. }
  destruct (msub64_spec a' (d + 8*j)) as [[A1 B1] | [A1 B1]];
  destruct (msub64_spec (d + 8*j) a') as [[A2 B2] | [A2 B2]];
  rewrite B1, B2 in *;
  set (x := a' mod 2^64) in *;
  set (y := (d + 8*j) mod 2^64) in *;
  set (z := msub 64 a' d) in *;
  set (M := 2^64) in *;
  clearbody x y z M;
  lia.
Qed.

(* 2. ONE store: writing limb j (at d + 8j) turns the first j limbs into
      j+1 limbs, adding v * 2^(64 j).                                       *)
Lemma nlimbs_store_next: forall m d j v,
  8*(j+1) <= 2^64 -> v < 2^64 ->
  nlimbs (setmem 64 LittleE 8 m (d + 8*j) v) d (j+1)
  = nlimbs m d j + 2^(64*j) * v.
Proof.
  intros m d j v H Hv.
  rewrite nlimbs_succ.
  (* the first j limbs are untouched by a store above them *)
  assert (E1 : nlimbs (setmem 64 LittleE 8 m (d + 8*j) v) d j = nlimbs m d j).
  { unfold nlimbs.
    apply getmem_frame_mem.
    intros a' Ha'.
    rewrite (setmem_frame 64 LittleE 8 m (d + 8*j) v a')
      by (apply msub_above; [ exact H | exact Ha' ]).
    try reflexivity. }
  (* the stored limb reads back as v *)
  assert (E2 : (setmem 64 LittleE 8 m (d + 8*j) v) Ⓠ[d + 8*j] = v).
  { rewrite getmem_setmem by (vm_compute; discriminate).
    apply N.mod_small.
    first [ exact Hv | lia ]. }       (* CHECK: goal is  v < 2^(8*8) *)
  rewrite E1, E2.
  reflexivity.
Qed.

(* 3. The powers of two that show up in a 4-limb block. *)
Lemma pow64_block: forall k,
  2^(64*(4*k)) = 2^(256*k) /\
  2^(64*(4*k+1)) = 2^(256*k) * 2^64 /\
  2^(64*(4*k+1+1)) = 2^(256*k) * 2^128 /\
  2^(64*(4*k+1+1+1)) = 2^(256*k) * 2^192.
Proof.
  intros k.
  repeat split.
  - f_equal. lia.
  - rewrite <- N.pow_add_r. f_equal. lia.
  - rewrite <- N.pow_add_r. f_equal. lia.
  - rewrite <- N.pow_add_r. f_equal. lia.
Qed.

(* 4. Four limbs of a number starting at limb 4k. (replaces the stub) *)
Lemma nlimbs_four: forall m a k,
  nlimbs m a (4*(k+1)) = nlimbs m a (4*k)
    + 2^(256*k) * ( (m Ⓠ[a + 32*k])
                  + 2^64  * (m Ⓠ[a + 32*k + 8])
                  + 2^128 * (m Ⓠ[a + 32*k + 16])
                  + 2^192 * (m Ⓠ[a + 32*k + 24]) ).
Proof.
  intros m a k.
  replace (4*(k+1)) with (4*k+1+1+1+1) by lia.
  rewrite (nlimbs_succ m a (4*k+1+1+1)).
  rewrite (nlimbs_succ m a (4*k+1+1)).
  rewrite (nlimbs_succ m a (4*k+1)).
  rewrite (nlimbs_succ m a (4*k)).
  replace (a + 8*(4*k+1+1+1)) with (a + 32*k + 24) by lia.
  replace (a + 8*(4*k+1+1))   with (a + 32*k + 16) by lia.
  replace (a + 8*(4*k+1))     with (a + 32*k + 8)  by lia.
  replace (a + 8*(4*k))       with (a + 32*k)      by lia.
  destruct (pow64_block k) as (P0 & P1 & P2 & P3).
  rewrite P0, P1, P2, P3.
  ring.                              (* CHECK: if ring fails try nia *)
Qed.

(* 5. Four 8-byte stores at d+32k, +8, +16, +24 (replaces the stub). *)
Lemma store4_nlimbs: forall m0 d n k r0 r1 r2 r3,
  8*n <= 2^64 -> 4*(k+1) <= n ->
  r0 < 2^64 -> r1 < 2^64 -> r2 < 2^64 -> r3 < 2^64 ->
  nlimbs (setmem 64 LittleE 8
           (setmem 64 LittleE 8
             (setmem 64 LittleE 8
               (setmem 64 LittleE 8 m0 (d + 32*k) r0)
               (d + 32*k + 8) r1)
             (d + 32*k + 16) r2)
           (d + 32*k + 24) r3) d (4*(k+1))
  = nlimbs m0 d (4*k)
    + 2^(256*k) * (r0 + 2^64*r1 + 2^128*r2 + 2^192*r3).
Proof.
  intros m0 d n k r0 r1 r2 r3 H Hk H0 H1 H2 H3.
  replace (4*(k+1)) with (4*k+1+1+1+1) by lia.
  (* longest address first, so d + 32*k + 8 is not eaten by d + 32*k *)
  replace (d + 32*k + 24) with (d + 8*(4*k+1+1+1)) by lia.
  replace (d + 32*k + 16) with (d + 8*(4*k+1+1))   by lia.
  replace (d + 32*k + 8)  with (d + 8*(4*k+1))     by lia.
  replace (d + 32*k)      with (d + 8*(4*k))       by lia.
  rewrite nlimbs_store_next by lia.   (* peels r3 *)
  rewrite nlimbs_store_next by lia.   (* peels r2 *)
  rewrite nlimbs_store_next by lia.   (* peels r1 *)
  rewrite nlimbs_store_next by lia.   (* peels r0 *)
  destruct (pow64_block k) as (P0 & P1 & P2 & P3).
  rewrite P0, P1, P2, P3.
  ring.                              (* CHECK: if ring fails try nia *)
Qed.

(* The lifter writes an ADC as (a + b) ⊕ c = (a + b + c) mod 2^64, while
   adc_res is ((a+b) mod 2^64 + c) mod 2^64.  Equal by add_mod_idemp_l. *)
Lemma adc_res_eq: forall a b c,
  (a + b + c) mod 2^64 = adc_res a b c.
Proof.
  intros a b c.
  unfold adc_res.
  rewrite N.add_mod_idemp_l by (apply N.pow_nonzero; discriminate).
  try reflexivity.
Qed.

(* Same for the carry: the lifter's second comparison uses (a+b+c) mod 2^64. *)
Lemma adc_cy_eq: forall a b c,
  N.lor (if (a + b) mod 2^64 <? a then 1 else 0)
        (if (a + b + c) mod 2^64 <? (a + b) mod 2^64 then 1 else 0)
  = adc_cy a b c.
Proof.
  intros a b c.
  unfold adc_cy.
  rewrite adc_res_eq.
  try reflexivity.
Qed.

(* src_limb_read without the `mod 2^64` (psimpl drops it in these goals). *)
Lemma src_limb_plain : forall m m2 d x k j n,
  frame m m2 d k ->
  k <= j ->
  8 * (j + 1) <= 8 * n ->
  8 * n <= 2 ^ 64 ->
  (d = x \/ ~overlap 64 d (8 * n) x (8 * n)) ->
  (m2 Ⓠ[x + 8 * j]) = (m Ⓠ[x + 8 * j]).
Proof.
  intros. rewrite <- getmem_mod_l.
  eapply src_limb_read; eassumption.
Qed.

Lemma msub_add_self: forall d c,
  d + c < 2^64 -> msub 64 (d + c) d = c.
Proof.
  intros d c H.
  pose proof (msub64_spec (d + c) d) as S.
  rewrite (N.mod_small (d + c) (2^64)) in S by exact H.
  rewrite (N.mod_small d (2^64)) in S by lia.
  destruct S as [[A B] | [A B]]; lia.
Qed.

(* an 8-byte store at d + c, inside the destination, keeps the frame *)
Lemma store8_in_dest: forall d n c,
  8*n <= 2^64 -> c + 8 <= 8*n ->
  msub 64 (d + c) d + 8 <= 8*n.
Proof.
  intros d n c H1 H2.
  rewrite add_msub_l, N.mod_small by lia.
  lia.
Qed.

(* store at an address that is d + c, written in any order of terms *)
Lemma msub_in_dest: forall a d c n,
  a = d + c -> 8*n <= 2^64 -> c + 8 <= 8*n ->
  msub 64 a d + 8 <= 8*n.
Proof.
  intros a d c n E H1 H2.
  subst a.
  apply store8_in_dest; assumption.
Qed.

(* like nlimbs_store_next, but the stored value need not be < 2^64 *)
Lemma nlimbs_store_next_mod: forall m d j v,
  8*(j+1) <= 2^64 ->
  nlimbs (setmem 64 LittleE 8 m (d + 8*j) v) d (j+1)
  = nlimbs m d j + 2^(64*j) * (v mod 2^64).
Proof.
  intros m d j v H.
  rewrite nlimbs_succ.
  assert (E1 : nlimbs (setmem 64 LittleE 8 m (d + 8*j) v) d j = nlimbs m d j).
  { unfold nlimbs.
    apply getmem_frame_mem.
    intros a' Ha'.
    rewrite (setmem_frame 64 LittleE 8 m (d + 8*j) v a')
      by (apply msub_above; [ exact H | exact Ha' ]).
    try reflexivity. }
  assert (E2 : (setmem 64 LittleE 8 m (d + 8*j) v) Ⓠ[d + 8*j] = v mod 2^64).
  { rewrite getmem_setmem by (vm_compute; discriminate).
    try (first [ reflexivity | (vm_compute; reflexivity) ]). }
  rewrite E1, E2.
  reflexivity.
Qed.

Lemma store4_nlimbs_mod: forall m0 d n k r0 r1 r2 r3,
  8*n <= 2^64 -> 4*(k+1) <= n ->
  nlimbs (setmem 64 LittleE 8
           (setmem 64 LittleE 8
             (setmem 64 LittleE 8
               (setmem 64 LittleE 8 m0 (d + 32*k) r0)
               (d + 32*k + 8) r1)
             (d + 32*k + 16) r2)
           (d + 32*k + 24) r3) d (4*(k+1))
  = nlimbs m0 d (4*k)
    + 2^(256*k) * ( r0 mod 2^64 + 2^64 * (r1 mod 2^64)
                  + 2^128 * (r2 mod 2^64) + 2^192 * (r3 mod 2^64) ).
Proof.
  intros m0 d n k r0 r1 r2 r3 H Hk.
  replace (4*(k+1)) with (4*k+1+1+1+1) by lia.
  replace (d + 32*k + 24) with (d + 8*(4*k+1+1+1)) by lia.
  replace (d + 32*k + 16) with (d + 8*(4*k+1+1))   by lia.
  replace (d + 32*k + 8)  with (d + 8*(4*k+1))     by lia.
  replace (d + 32*k)      with (d + 8*(4*k))       by lia.
  rewrite nlimbs_store_next_mod by lia.
  rewrite nlimbs_store_next_mod by lia.
  rewrite nlimbs_store_next_mod by lia.
  rewrite nlimbs_store_next_mod by lia.
  destruct (pow64_block k) as (P0 & P1 & P2 & P3).
  rewrite P0, P1, P2, P3.
  ring.
Qed.

(* ---- helpers for the ENTRY stretches (E1, E2) ---- *)

(* x land 3 is x mod 4 (3 is the mask of the low 2 bits) *)
Lemma and3: forall x, N.land x 3 = x mod 4.
Proof.
  intros x.
  change 3 with (N.ones 2).
  rewrite N.land_ones.
  reflexivity.
Qed.

(* MOV EAX,ECX keeps only the low 32 bits of n; the mask 3 does not care *)
Lemma mod32_mod4: forall n, (n mod 2^32) mod 4 = n mod 4.
Proof.
  intros n.
  assert (E : 2^32 = 4294967296) by reflexivity.
  rewrite E.
  first [ lia | nia ].
Qed.

Lemma mod32_idem: forall n, n mod 2^32 mod 2^32 = n mod 2^32.
Proof.
  intros n.
  apply N.mod_mod.
  apply N.pow_nonzero. discriminate.
Qed.

(* SHR RCX,2 is a division by 4 *)
Lemma shr2: forall n, n >> 2 = n / 4.
Proof.
  intros n.
  rewrite N.shiftr_div_pow2.
  reflexivity.
Qed.

(* DEC RCX, 64 bit, when RCX is at least 1 *)
Lemma msub64_one: forall x, 1 <= x -> x < 2^64 -> msub 64 x 1 = x - 1.
Proof.
  intros x H1 H2.
  pose proof (msub64_spec x 1) as S.
  rewrite (N.mod_small x (2^64)) in S by exact H2.
  assert (E1 : 1 mod 2^64 = 1) by (apply N.mod_small; vm_compute; reflexivity).
  rewrite E1 in S.
  destruct S as [[A B] | [A B]]; lia.
Qed.

Lemma n_div4_lt: forall n, n < 2^61 -> n / 4 < 2^64.
Proof.
  intros n H.
  assert (E1 : 2^61 = 2305843009213693952) by reflexivity.
  assert (E2 : 2^64 = 18446744073709551616) by reflexivity.
  rewrite E1 in H.
  rewrite E2.
  lia.
Qed.

(* ---- helpers for proof optimization ---- *)

Lemma src_limb_read_idx : forall m m2 d x k i n,
  frame m m2 d k ->
  k <= i ->
  8 * i + 8 <= 8 * n ->
  8 * n <= 2 ^ 64 ->
  (d = x \/ ~overlap 64 d (8 * n) x (8 * n)) ->
  getmem 64 LittleE 8 m2 (x + 8 * i) = getmem 64 LittleE 8 m (x + 8 * i).
Proof.
  intros m m2 d x k i n Hfr Hki Hin Hn64 Hdx.
  apply (src_limb_plain m m2 d x k i n Hfr Hki); [lia | exact Hn64 | exact Hdx].
Qed.

Lemma frame_store_idx : forall m1 m2 d n i v,
  frame m1 m2 d n ->
  8 * n <= 2 ^ 64 ->
  8 * i + 8 <= 8 * n ->
  frame m1 (setmem 64 LittleE 8 m2 (d + 8 * i) v) d n.
Proof.
  intros m1 m2 d n i v Hfr Hn Hi.
  apply frame_store; [exact Hfr |].
  rewrite add_msub_l, N.mod_small by (clear - Hn Hi; lia).
  clear - Hi; lia.
Qed.

Lemma tail1_post : forall m m1 d u v sp n k cin c0,
  n = k + 1 ->
  8 * n <= 2 ^ 64 ->
  (d = u \/ ~overlap 64 d (8 * n) u (8 * n)) ->
  (d = v \/ ~overlap 64 d (8 * n) v (8 * n)) ->
  ~overlap 64 d (8 * n) sp 8 ->
  c0 <= 1 ->
  frame m m1 d k ->
  nlimbs m1 d k + 2 ^ (64 * k) * c0 = nlimbs m u k + nlimbs m v k + cin ->
  let a0 := m1 Ⓠ[ u + 8 * k ] in
  let b0 := m1 Ⓠ[ v + 8 * k ] in
  let c1 := adc_cy a0 b0 c0 in
  let m' := setmem 64 LittleE 8 m1 (d + 8 * k) (a0 + b0 + c0) in
  c1 <= 1 /\
  nlimbs m' d n + 2 ^ (64 * n) * c1 = nlimbs m u n + nlimbs m v n + cin /\
  m' Ⓠ[ sp ] = m Ⓠ[ sp ].
Proof.
  intros m m1 d u v sp n k cin c0 Hn Hlen DU DV DSP Hc0 FR1 EQ a0 b0 c1 m'.
  assert (Ha0 : a0 < 2 ^ 64) by apply getmem_bound.
  assert (Hb0 : b0 < 2 ^ 64) by apply getmem_bound.
  destruct (limb_adc a0 b0 c0 Ha0 Hb0 Hc0) as [Hadc Hc1].
assert (Au0 : a0 = m Ⓠ[ u + 8 * k ])
    by (apply (src_limb_read_idx m m1 d u k k n FR1); [lia | lia | exact Hlen | exact DU]).
  assert (Bv0 : b0 = m Ⓠ[ v + 8 * k ])
    by (apply (src_limb_read_idx m m1 d v k k n FR1); [lia | lia | exact Hlen | exact DV]).
  assert (FR2 : frame m m' d n)
    by (apply frame_store_idx; [apply (frame_weaken m m1 d k n FR1); lia | exact Hlen | clear - Hn; lia]).
  split; [exact Hc1 | split].
  - subst m'.
    rewrite Hn.
    rewrite nlimbs_store_next_mod by (rewrite <- Hn; exact Hlen).
    rewrite adc_res_eq.
    rewrite (nlimbs_succ m u k), (nlimbs_succ m v k).
    rewrite <- Au0, <- Bv0.
    replace (64 * (k + 1)) with (64 * k + 64) by (clear; lia).
    rewrite N.pow_add_r.
    set (P := (2 ^ (64 * k))).
    assert (Hlin : nlimbs m1 d k + P * (adc_res a0 b0 c0 + 2 ^ 64 * c1)
                 = nlimbs m1 d k + P * (a0 + b0 + c0))
      by (f_equal; f_equal; exact Hadc).
    transitivity (nlimbs m1 d k + P * (adc_res a0 b0 c0 + 2 ^ 64 * c1));
      [clear; ring |].
    rewrite Hlin.
    transitivity ((nlimbs m1 d k + P * c0) + P * (a0 + b0));
      [clear; ring |].
    subst P.
    rewrite EQ.
    clear; ring.
  - exact (frame_read_noverlap m m' d n sp FR2 DSP).
Qed.

Lemma tail2_post : forall m m1 d u v sp n k cin c0,
  n = k + 2 ->
  8 * n <= 2 ^ 64 ->
  (d = u \/ ~overlap 64 d (8 * n) u (8 * n)) ->
  (d = v \/ ~overlap 64 d (8 * n) v (8 * n)) ->
  ~overlap 64 d (8 * n) sp 8 ->
  c0 <= 1 ->
  frame m m1 d k ->
  nlimbs m1 d k + 2 ^ (64 * k) * c0 = nlimbs m u k + nlimbs m v k + cin ->
  let a0 := m1 Ⓠ[ u + 8 * k ] in
  let b0 := m1 Ⓠ[ v + 8 * k ] in
  let c1 := adc_cy a0 b0 c0 in
  let a1 := m1 Ⓠ[ u + 8 * (k + 1) ] in
  let b1 := m1 Ⓠ[ v + 8 * (k + 1) ] in
  let c2 := adc_cy a1 b1 c1 in
  let m' := setmem 64 LittleE 8
              (setmem 64 LittleE 8 m1 (d + 8 * k) (a0 + b0 + c0))
              (d + 8 * (k + 1)) (a1 + b1 + c1) in
  c2 <= 1 /\
  nlimbs m' d n + 2 ^ (64 * n) * c2 = nlimbs m u n + nlimbs m v n + cin /\
  m' Ⓠ[ sp ] = m Ⓠ[ sp ].
Proof.
  intros m m1 d u v sp n k cin c0 Hn Hlen DU DV DSP Hc0 FR1 EQ a0 b0 c1 a1 b1 c2 m'.
  assert (Ha0 : a0 < 2 ^ 64) by apply getmem_bound.
  assert (Hb0 : b0 < 2 ^ 64) by apply getmem_bound.
  assert (Ha1 : a1 < 2 ^ 64) by apply getmem_bound.
  assert (Hb1 : b1 < 2 ^ 64) by apply getmem_bound.
  destruct (limb_block2 a0 a1 b0 b1 c0 Ha0 Ha1 Hb0 Hb1 Hc0) as [Hblk2 Hc2].
  assert (Au0 : a0 = m Ⓠ[ u + 8 * k ])
    by (apply (src_limb_read_idx m m1 d u k k n FR1); [lia | lia | exact Hlen | exact DU]).
  assert (Au1 : a1 = m Ⓠ[ u + 8 * (k + 1) ])
    by (apply (src_limb_read_idx m m1 d u k (k + 1) n FR1); [lia | lia | exact Hlen | exact DU]).
  assert (Bv0 : b0 = m Ⓠ[ v + 8 * k ])
    by (apply (src_limb_read_idx m m1 d v k k n FR1); [lia | lia | exact Hlen | exact DV]).
  assert (Bv1 : b1 = m Ⓠ[ v + 8 * (k + 1) ])
    by (apply (src_limb_read_idx m m1 d v k (k + 1) n FR1); [lia | lia | exact Hlen | exact DV]).
assert (FR2 : frame m m' d n).
{ apply frame_store_idx; [| exact Hlen | clear - Hn; lia].
  apply frame_store_idx; [apply (frame_weaken m m1 d k n FR1); lia | exact Hlen | clear - Hn; lia]. }
  split; [exact Hc2 | split].
  - subst m'.
    assert (Hn2 : n = (k + 1) + 1) by (clear - Hn; lia).
    rewrite Hn2.
    rewrite nlimbs_store_next_mod by (rewrite <- Hn2; exact Hlen).
    rewrite nlimbs_store_next_mod by (clear - Hn2 Hlen; lia).
    rewrite !adc_res_eq.
    rewrite (nlimbs_succ m u (k + 1)), (nlimbs_succ m u k).
    rewrite (nlimbs_succ m v (k + 1)), (nlimbs_succ m v k).
    rewrite <- Au0, <- Bv0, <- Au1, <- Bv1.
    replace (64 * (k + 1)) with (64 * k + 64) by (clear; lia).
    replace (64 * ((k + 1) + 1)) with (64 * k + 128) by (clear; lia).
    rewrite !N.pow_add_r.
    set (P := (2 ^ (64 * k))).
    assert (Hlin : nlimbs m1 d k + P * (adc_res a0 b0 c0 + 2 ^ 64 * adc_res a1 b1 c1 + 2 ^ 128 * c2)
                 = nlimbs m1 d k + P * (a0 + 2 ^ 64 * a1 + (b0 + 2 ^ 64 * b1) + c0))
      by (f_equal; f_equal; exact Hblk2).
    transitivity (nlimbs m1 d k + P * (adc_res a0 b0 c0 + 2 ^ 64 * adc_res a1 b1 c1 + 2 ^ 128 * c2));
      [clear; ring |].
    rewrite Hlin.
    transitivity ((nlimbs m1 d k + P * c0) + P * (a0 + 2 ^ 64 * a1 + (b0 + 2 ^ 64 * b1)));
      [clear; ring |].
    subst P.
    rewrite EQ.
    clear; ring.
  - exact (frame_read_noverlap m m' d n sp FR2 DSP).
Qed.

Lemma tail3_post : forall m m1 d u v sp n k cin c0,
  n = k + 3 ->
  8 * n <= 2 ^ 64 ->
  (d = u \/ ~overlap 64 d (8 * n) u (8 * n)) ->
  (d = v \/ ~overlap 64 d (8 * n) v (8 * n)) ->
  ~overlap 64 d (8 * n) sp 8 ->
  c0 <= 1 ->
  frame m m1 d k ->
  nlimbs m1 d k + 2 ^ (64 * k) * c0 = nlimbs m u k + nlimbs m v k + cin ->
  let a0 := m1 Ⓠ[ u + 8 * k ] in
  let b0 := m1 Ⓠ[ v + 8 * k ] in
  let c1 := adc_cy a0 b0 c0 in
  let a1 := m1 Ⓠ[ u + 8 * (k + 1) ] in
  let b1 := m1 Ⓠ[ v + 8 * (k + 1) ] in
  let c2 := adc_cy a1 b1 c1 in
  let a2 := m1 Ⓠ[ u + 8 * (k + 2) ] in
  let b2 := m1 Ⓠ[ v + 8 * (k + 2) ] in
  let c3 := adc_cy a2 b2 c2 in
  let m' := setmem 64 LittleE 8
              (setmem 64 LittleE 8
                (setmem 64 LittleE 8 m1 (d + 8 * k) (a0 + b0 + c0))
                (d + 8 * (k + 1)) (a1 + b1 + c1))
              (d + 8 * (k + 2)) (a2 + b2 + c2) in
  c3 <= 1 /\
  nlimbs m' d n + 2 ^ (64 * n) * c3 = nlimbs m u n + nlimbs m v n + cin /\
  m' Ⓠ[ sp ] = m Ⓠ[ sp ].
Proof.
  intros m m1 d u v sp n k cin c0 Hn Hlen DU DV DSP Hc0 FR1 EQ a0 b0 c1 a1 b1 c2 a2 b2 c3 m'.
  assert (Ha0 : a0 < 2 ^ 64) by apply getmem_bound.
  assert (Hb0 : b0 < 2 ^ 64) by apply getmem_bound.
  assert (Ha1 : a1 < 2 ^ 64) by apply getmem_bound.
  assert (Hb1 : b1 < 2 ^ 64) by apply getmem_bound.
  assert (Ha2 : a2 < 2 ^ 64) by apply getmem_bound.
  assert (Hb2 : b2 < 2 ^ 64) by apply getmem_bound.
  destruct (limb_block3 a0 a1 a2 b0 b1 b2 c0 Ha0 Ha1 Ha2 Hb0 Hb1 Hb2 Hc0) as [Hblk3 Hc3].
  assert (Au0 : a0 = m Ⓠ[ u + 8 * k ])
    by (apply (src_limb_read_idx m m1 d u k k n FR1); [lia | lia | exact Hlen | exact DU]).
  assert (Au1 : a1 = m Ⓠ[ u + 8 * (k + 1) ])
    by (apply (src_limb_read_idx m m1 d u k (k + 1) n FR1); [lia | lia | exact Hlen | exact DU]).
  assert (Au2 : a2 = m Ⓠ[ u + 8 * (k + 2) ])
    by (apply (src_limb_read_idx m m1 d u k (k + 2) n FR1); [lia | lia | exact Hlen | exact DU]).
  assert (Bv0 : b0 = m Ⓠ[ v + 8 * k ])
    by (apply (src_limb_read_idx m m1 d v k k n FR1); [lia | lia | exact Hlen | exact DV]).
  assert (Bv1 : b1 = m Ⓠ[ v + 8 * (k + 1) ])
    by (apply (src_limb_read_idx m m1 d v k (k + 1) n FR1); [lia | lia | exact Hlen | exact DV]).
  assert (Bv2 : b2 = m Ⓠ[ v + 8 * (k + 2) ])
    by (apply (src_limb_read_idx m m1 d v k (k + 2) n FR1); [lia | lia | exact Hlen | exact DV]).
  assert (FR2 : frame m m' d n).
  { apply frame_store_idx; [| exact Hlen | clear - Hn; lia].
    apply frame_store_idx; [| exact Hlen | clear - Hn; lia].
    apply frame_store_idx; [apply (frame_weaken m m1 d k n FR1); lia | exact Hlen | clear - Hn; lia]. }
  split; [exact Hc3 | split].
  - subst m'.
    assert (Hn3 : n = ((k + 1) + 1) + 1) by (clear - Hn; lia).
    rewrite Hn3.
    replace (d + 8 * (k + 2)) with (d + 8 * ((k + 1) + 1)) by (clear; lia).
    rewrite nlimbs_store_next_mod by (rewrite <- Hn3; exact Hlen).
    rewrite nlimbs_store_next_mod by (clear - Hn3 Hlen; lia).
    rewrite nlimbs_store_next_mod by (clear - Hn3 Hlen; lia).
    rewrite !adc_res_eq.
    rewrite (nlimbs_succ m u ((k + 1) + 1)), (nlimbs_succ m u (k + 1)), (nlimbs_succ m u k).
    rewrite (nlimbs_succ m v ((k + 1) + 1)), (nlimbs_succ m v (k + 1)), (nlimbs_succ m v k).
    replace ((k + 1) + 1) with (k + 2) in * by (clear; lia).
    rewrite <- Au0, <- Bv0, <- Au1, <- Bv1, <- Au2, <- Bv2.
    replace (64 * (k + 1)) with (64 * k + 64) by (clear; lia).
    replace (64 * (k + 2)) with (64 * k + 128) by (clear; lia).
    replace (64 * (k + 2 + 1)) with (64 * k + 192) by (clear; lia).
    rewrite !N.pow_add_r.
    set (P := (2 ^ (64 * k))).
    assert (Hlin : nlimbs m1 d k + P * (adc_res a0 b0 c0 + 2 ^ 64 * adc_res a1 b1 c1 + 2 ^ 128 * adc_res a2 b2 c2 + 2 ^ 192 * c3)
                 = nlimbs m1 d k + P * (a0 + 2 ^ 64 * a1 + 2 ^ 128 * a2 + (b0 + 2 ^ 64 * b1 + 2 ^ 128 * b2) + c0))
      by (f_equal; f_equal; exact Hblk3).
    transitivity (nlimbs m1 d k + P * (adc_res a0 b0 c0 + 2 ^ 64 * adc_res a1 b1 c1 + 2 ^ 128 * adc_res a2 b2 c2 + 2 ^ 192 * c3));
      [clear; ring |].
    rewrite Hlin.
    transitivity ((nlimbs m1 d k + P * c0) + P * (a0 + 2 ^ 64 * a1 + 2 ^ 128 * a2 + (b0 + 2 ^ 64 * b1 + 2 ^ 128 * b2)));
      [clear; ring |].
    subst P.
    rewrite EQ.
    clear; ring.
  - exact (frame_read_noverlap m m' d n sp FR2 DSP).
Qed.

Ltac prep_tail_goal :=
  cbn [update];
  rewrite ?N.add_0_l;

  repeat match goal with

  | |- context [8 + ?x + 8 * ?k] =>
      replace (8 + x + 8 * k) with (x + 8 * (k + 1)) by (clear; lia)

  | |- context [8 + (?x + 8 * ?k)] =>
      replace (8 + (x + 8 * k)) with (x + 8 * (k + 1)) by (clear; lia)

  | |- context [16 + ?x + 8 * ?k] =>
      replace (16 + x + 8 * k) with (x + 8 * (k + 2)) by (clear; lia)

  | |- context [16 + (?x + 8 * ?k)] =>
      replace (16 + (x + 8 * k)) with (x + 8 * (k + 2)) by (clear; lia)
  end;

  repeat match goal with

  | |- context [(if ?a ⊕ ?b <? ?a then 1 else 0) .| (if ?a + ?b ⊕ ?c <? ?a ⊕ ?b then 1 else 0)] =>
      rewrite (adc_cy_eq a b c)
  end;

  repeat match goal with

  | |- context [scast 32 64 (adc_cy ?a ?b ?c mod 2 ^ 32) mod 2 ^ 32] =>
      let H := fresh "HCAST" in
      let Hb := fresh "Hb" in
      assert (H : scast 32 64 (adc_cy a b c mod 2 ^ 32) mod 2 ^ 32 = adc_cy a b c)
        by (pose proof (adc_cy_bound a b c) as Hb;
            assert (adc_cy a b c = 0 \/ adc_cy a b c = 1) as [-> | ->] by (clear - Hb; lia);
            reflexivity);
      rewrite !H; clear H
  end;

  repeat match goal with

  | |- context [getmem 64 LittleE (8 * ?n) ?M ?d] =>
      change (getmem 64 LittleE (8 * n) M d) with (nlimbs M d n)
  end;
  rewrite ?N.shiftl_1_l.

Lemma mod4_cases : forall n,
  n mod 4 = 0 \/ n mod 4 = 1 \/ n mod 4 = 2 \/ n mod 4 = 3.
Proof.
  intro n.
  assert (H : n mod 4 < 4) by (apply N.mod_lt; discriminate).
  lia.
Qed.

Lemma scast_mod4 : forall n,
  scast 32 64 (n mod 4) mod 2 ^ 32 = n mod 4.
Proof.
  intro n.
  destruct (mod4_cases n) as [-> | [-> | [-> | ->]]]; psimpl; reflexivity.
Qed.

Lemma cin_bt0 : forall cin, cin <= 1 ->
  (if negb (cin >> 0 .& 1 =? 0) then 1 << 0 else 0) = cin.
Proof.
  intros cin H. assert (cin = 0 \/ cin = 1) by lia.
  destruct H0 as [-> | ->]; psimpl; reflexivity.
Qed.

Lemma add_nc_loop_body :
  forall s sp m t s' x' d u v n cin s1 t1 t2
    (MDL : models x64typctx s)
    (RSP : s R_RSP = sp) (MEM : s V_MEM64 = m)
    (RDI : s R_RDI = d) (RSI : s R_RSI = u) (RDX : s R_RDX = v)
    (RCX : s R_RCX = n) (R8 : s R_R8 = cin)
    (N1 : 1 <= n) (NMAX : n < 2^61) (CIN : cin <= 1)
    (D_U : d = u \/ ~overlap 64 d (8*n) u (8*n))
    (D_V : d = v \/ ~overlap 64 d (8*n) v (8*n))
    (D_SP : ~overlap 64 d (8*n) sp 8)
    (UT : unterminated add_nc_exit t1)
    (SPL : (x', s') :: t = t2 ++ (Addr 0x128560, s1) :: t1)
    (PRE : ∃ k, k + 1 < n / 4 /\ frame m (s1 V_MEM64) d (4 * k) /\
        s1 R_RCX = n / 4 - 1 - k /\ s1 R_RAX = n mod 4 /\
        s1 R_RSI = u ⊕ 32*k /\ s1 R_RDX = v ⊕ 32*k /\ s1 R_RDI = d ⊕ 32*k /\
        s1 R_R8  = (m Ⓠ[u ⊕ 32*k])      /\ s1 R_R9  = (m Ⓠ[u ⊕ (32*k + 8)]) /\
        s1 R_R10 = (m Ⓠ[u ⊕ (32*k + 16)]) /\ s1 R_R11 = (m Ⓠ[u ⊕ (32*k + 24)]) /\
        nlimbs (s1 V_MEM64) d (4*k) + 2^(256*k) * s1 R_CF
          = nlimbs m u (4*k) + nlimbs m v (4*k) + cin)
    (ENTRY : startof t1 (Addr 0x128560, s1) = (Addr 0x1284e0, s))
    (MDL1 : models archtyps s1),
  nextinv add_nc (add_nc_invs m sp d u v n cin) add_nc_exit false
    ((Addr 0x128560, s1) :: t1).
Proof.
  intros.
  + try cbv zeta in PRE.
    destruct PRE as (k & KB & FR1 & RCXk & RAXr
                     & RSIk & RDXk & RDIk
                     & R8k & R9k & R10k & R11k & EQ).
    assert (Hn64 : 8 * n <= 2 ^ 64) by (clear - NMAX; lia).

    (* Current and next four-limb blocks fit in the arrays. *)
    assert (Harr : 32*k + 64 <= 8*n)
      by (pose proof (blocks_plus_rem n) as BR; clear - KB BR; lia).

    (* Incoming carry <= 1 (no lia needed). *)
    assert (CF1 : s1 R_CF <= 1) by (apply N.lt_succ_r, (MDL1 R_CF 1 eq_refl)).

      (* Source V limbs retain their original values. *)
      assert (RV0 : s1 V_MEM64 Ⓠ[v + 32*k] = m Ⓠ[v + 32*k])
        by (replace (v + 32*k) with (v + 8*(4*k)) by ring;
            apply (src_limb_plain m (s1 V_MEM64) d v (4*k) (4*k) n FR1);
            [clear; lia | clear - Harr; lia | exact Hn64 | exact D_V]).
      assert (RV1 : s1 V_MEM64 Ⓠ[8 + v + 32*k] = m Ⓠ[v + 32*k + 8])
        by (replace (8 + v + 32*k) with (v + 8*(4*k + 1)) by ring;
            replace (v + 32*k + 8) with (v + 8*(4*k + 1)) by ring;
            apply (src_limb_plain m (s1 V_MEM64) d v (4*k) (4*k + 1) n FR1);
            [clear; lia | clear - Harr; lia | exact Hn64 | exact D_V]).
      assert (RV2 : s1 V_MEM64 Ⓠ[16 + v + 32*k] = m Ⓠ[v + 32*k + 16])
        by (replace (16 + v + 32*k) with (v + 8*(4*k + 2)) by ring;
            replace (v + 32*k + 16) with (v + 8*(4*k + 2)) by ring;
            apply (src_limb_plain m (s1 V_MEM64) d v (4*k) (4*k + 2) n FR1);
            [clear; lia | clear - Harr; lia | exact Hn64 | exact D_V]).
      assert (RV3 : s1 V_MEM64 Ⓠ[24 + v + 32*k] = m Ⓠ[v + 32*k + 24])
        by (replace (24 + v + 32*k) with (v + 8*(4*k + 3)) by ring;
            replace (v + 32*k + 24) with (v + 8*(4*k + 3)) by ring;
            apply (src_limb_plain m (s1 V_MEM64) d v (4*k) (4*k + 3) n FR1);
            [clear; lia | clear - Harr; lia | exact Hn64 | exact D_V]).

      (* Symbolically execute one complete loop iteration BEFORE introducing big let/pose terms. *)
      do 14 x64_step.
      exists (k + 1).
      (* Prove frame preservation ONCE for prefix 4*(k+1) and reuse in R8 and R9! *)
      eenough (FR_NEXT : _).
      {
        refine (conj KB (conj FR_NEXT (conj _ (conj _ (conj _ (conj _ (conj _ (conj _ (conj _ _))))))))).
        -- (* Updated loop counter: msub 64 (n / 4 - 1 - k) 1 = n / 4 - 1 - (k + 1) *)
           rewrite msub64_one.
           ++ clear; lia.
           ++ clear - KB; lia.
           ++ eapply N.le_lt_trans; [ | exact (n_div4_lt n NMAX) ].
              transitivity (n / 4 - 1); apply N.le_sub_l.
        -- (* RAX remains unchanged *)
           exact RAXr.
        -- (* Updated RSI *)
           f_equal; ring.
        -- (* Updated RDX *)
           f_equal; ring.
        -- (* Updated RDI *)
           f_equal; ring.
        -- (* Preloaded R8 for the next iteration *)
           rewrite !getmem_mod_l.
           replace (32 + u + 32 * k) with (u + 8 * (4 * (k + 1))) by ring.
           replace (u + 32 * (k + 1)) with (u + 8 * (4 * (k + 1))) by ring.
           eapply (src_limb_plain m _ d u (4 * (k + 1)) (4 * (k + 1)) n FR_NEXT);
             [ clear; lia | clear - Harr; lia | exact Hn64 | exact D_U ].
        -- (* Preloaded R9 for the next iteration *)
           rewrite !getmem_mod_l.
           replace (40 + u + 32 * k) with (u + 8 * (4 * (k + 1) + 1)) by ring.
           replace (u + (32 * (k + 1) + 8)) with (u + 8 * (4 * (k + 1) + 1)) by ring.
           eapply (src_limb_plain m _ d u (4 * (k + 1)) (4 * (k + 1) + 1) n FR_NEXT);
             [ clear; lia | clear - Harr; lia | exact Hn64 | exact D_U ].
        -- refine (conj _ _).
           ++ psimpl. reflexivity.
           ++ (* Updated arithmetic and carry equation *)
           set (a0 := m Ⓠ[u + 32*k]) in *.
           set (a1 := m Ⓠ[u + 32*k + 8]) in *.
           set (a2 := m Ⓠ[u + 32*k + 16]) in *.
           set (a3 := m Ⓠ[u + 32*k + 24]) in *.
           set (b0 := m Ⓠ[v + 32*k]) in *.
           set (b1 := m Ⓠ[v + 32*k + 8]) in *.
           set (b2 := m Ⓠ[v + 32*k + 16]) in *.
           set (b3 := m Ⓠ[v + 32*k + 24]) in *.
           assert (Ha0 : a0 < 2^64) by (unfold a0; apply getmem_bound).
           assert (Ha1 : a1 < 2^64) by (unfold a1; apply getmem_bound).
           assert (Ha2 : a2 < 2^64) by (unfold a2; apply getmem_bound).
           assert (Ha3 : a3 < 2^64) by (unfold a3; apply getmem_bound).
           assert (Hb0 : b0 < 2^64) by (unfold b0; apply getmem_bound).
           assert (Hb1 : b1 < 2^64) by (unfold b1; apply getmem_bound).
           assert (Hb2 : b2 < 2^64) by (unfold b2; apply getmem_bound).
           assert (Hb3 : b3 < 2^64) by (unfold b3; apply getmem_bound).
           pose proof (limb_block a0 a1 a2 a3 b0 b1 b2 b3 (s1 R_CF)
                         Ha0 Ha1 Ha2 Ha3 Hb0 Hb1 Hb2 Hb3 CF1) as LB.
           cbv zeta in LB.
           destruct LB as [LBeq LBc].
           pose proof (block_equation k
                         (nlimbs (s1 V_MEM64) d (4*k))
                         (nlimbs m u (4*k))
                         (nlimbs m v (4*k))
                         (a0 + 2^64*a1 + 2^128*a2 + 2^192*a3)
                         (b0 + 2^64*b1 + 2^128*b2 + 2^192*b3)
                         _ cin (s1 R_CF) _ EQ LBeq) as BE.
           rewrite RV0, RV1, RV2, RV3.
           repeat rewrite adc_cy_eq.
           replace (8 + d + 32*k) with (d + 32*k + 8) by ring.
           replace (16 + d + 32*k) with (d + 32*k + 16) by ring.
           replace (24 + d + 32*k) with (d + 32*k + 24) by ring.
           rewrite (store4_nlimbs_mod (s1 V_MEM64) d n k)
             by (first [ exact Hn64 | clear - Harr; lia ]).
           repeat rewrite adc_res_eq.
           rewrite (nlimbs_four m u k), (nlimbs_four m v k).
           replace (8 + u + 32 * k) with (u + 32 * k + 8) by ring.
           replace (16 + u + 32 * k) with (u + 32 * k + 16) by ring.
           replace (24 + u + 32 * k) with (u + 32 * k + 24) by ring.
           replace (2 ^ 8) with 256 by reflexivity.
           exact BE.
      }
      apply frame_store; [ | eapply (msub_in_dest _ d (32*k+24) (4*(k+1))); [ ring | clear - Harr Hn64; lia | clear; lia ] ].
      apply frame_store; [ | eapply (msub_in_dest _ d (32*k+16) (4*(k+1))); [ ring | clear - Harr Hn64; lia | clear; lia ] ].
      apply frame_store; [ | eapply (msub_in_dest _ d (32*k+8)  (4*(k+1))); [ ring | clear - Harr Hn64; lia | clear; lia ] ].
      apply frame_store; [ | eapply (msub_in_dest _ d (32*k)    (4*(k+1))); [ ring | clear - Harr Hn64; lia | clear; lia ] ].
      apply (frame_weaken m (s1 V_MEM64) d (4*k) (4*(k+1)) FR1); clear; lia.
Time Qed.

Lemma add_nc_loop_head :
  forall s sp m t s' x' d u v n cin s1 t1 t2
    (MDL : models x64typctx s)
    (RSP : s R_RSP = sp) (MEM : s V_MEM64 = m)
    (RDI : s R_RDI = d) (RSI : s R_RSI = u) (RDX : s R_RDX = v)
    (RCX : s R_RCX = n) (R8 : s R_R8 = cin)
    (N1 : 1 <= n) (NMAX : n < 2^61) (CIN : cin <= 1)
    (D_U : d = u \/ ~overlap 64 d (8*n) u (8*n))
    (D_V : d = v \/ ~overlap 64 d (8*n) v (8*n))
    (D_SP : ~overlap 64 d (8*n) sp 8)
    (SPL : (x', s') :: t = t2 ++ (Addr 0x128594, s1) :: t1)
    (PRE : ∃ k, k < n / 4 /\ frame m (s1 V_MEM64) d (4*k) /\
        s1 R_RCX = n / 4 - 1 - k /\
        s1 R_RAX = n mod 4 /\
        s1 R_RSI = u ⊕ 32*k /\ s1 R_RDX = v ⊕ 32*k /\ s1 R_RDI = d ⊕ 32*k /\
        s1 R_R8 = (m Ⓠ[u ⊕ 32*k]) /\ s1 R_R9 = (m Ⓠ[u ⊕ (32*k + 8)]) /\
        s1 R_ZF = (if s1 R_RCX =? 0 then 1 else 0) /\
        nlimbs (s1 V_MEM64) d (4*k) + 2^(256*k) * s1 R_CF
          = nlimbs m u (4*k) + nlimbs m v (4*k) + cin)
    (ENTRY : startof t1 (Addr 0x128594, s1) = (Addr 0x1284e0, s))
    (MDL1 : models archtyps s1),
  nextinv add_nc (add_nc_invs m sp d u v n cin) add_nc_exit false
    ((Addr 0x128594, s1) :: t1).
Proof.
  intros.
    + try cbv zeta in PRE.
      destruct PRE as (k & KB & FR1 & RCXk & RAXr & RSIk
                       & RDXk & RDIk & R8k & R9k & ZFk & EQ).
      assert (Hn64 : 8 * n <= 2 ^ 64) by (clear - NMAX; lia).
      assert (Harr : 32*k + 32 <= 8*n)
        by (pose proof (blocks_plus_rem n) as BR; clear - KB BR; lia).
      assert (CF1 : s1 R_CF <= 1) by (apply N.lt_succ_r, (MDL1 R_CF 1 eq_refl)).

      (* the u limbs loaded at the head equal the ORIGINAL u limbs *)
      assert (RD10 : (s1 V_MEM64) Ⓠ[u ⊕ (32*k + 16)] = m Ⓠ[u ⊕ (32*k + 16)]).
      { rewrite !getmem_mod_l.
        replace (u + (32*k + 16)) with (u + 8*(4*k + 2)) by ring.
        apply (src_limb_plain m (s1 V_MEM64) d u (4*k) (4*k + 2) n FR1);
          [clear; lia | clear - Harr; lia | exact Hn64 | exact D_U]. }

      assert (RD11 : (s1 V_MEM64) Ⓠ[u ⊕ (32*k + 24)] = m Ⓠ[u ⊕ (32*k + 24)]).
      { rewrite !getmem_mod_l.
        replace (u + (32*k + 24)) with (u + 8*(4*k + 3)) by ring.
        apply (src_limb_plain m (s1 V_MEM64) d u (4*k) (4*k + 3) n FR1);
          [clear; lia | clear - Harr; lia | exact Hn64 | exact D_U]. }

      x64_step. x64_step. x64_step.   (* MOV R10 ; MOV R11 ; JNZ 0x128560 *)

      * (* ---- H2: FIRST branch, BC : (s1 R_RCX =? 0) = true.
               Jump not taken, run the final block, goal = invariant 0x1285cc ---- *)
        apply N.eqb_eq in BC.
        rewrite RCXk in BC.
        assert (Hk : k + 1 = n / 4) by (clear - BC KB; lia).

        (* Reuse RD10 and RD11 already proven before JNZ (no ring/disjoint_limb/lia needed!) *)
        assert (RD10p : s1 V_MEM64 Ⓠ[16 + u + 32*k] = m Ⓠ[u + 32*k + 16]).
        { rewrite !getmem_mod_l in RD10.
          replace (16 + u + 32 * k) with (u + (32 * k + 16)) by ring.
          rewrite <- N.add_assoc. exact RD10. }
        assert (RD11p : s1 V_MEM64 Ⓠ[24 + u + 32*k] = m Ⓠ[u + 32*k + 24]).
        { rewrite !getmem_mod_l in RD11.
          replace (24 + u + 32 * k) with (u + (32 * k + 24)) by ring.
          rewrite <- N.add_assoc. exact RD11. }

        (* Prove the 4 v-limb reads ONCE in plain form (no duplicate RV0..RV3!) *)
        assert (RV0p : s1 V_MEM64 Ⓠ[v + 32*k] = m Ⓠ[v + 32*k]).
        { replace (v + 32*k) with (v + 8*(4*k)) by ring.
          apply (src_limb_plain m (s1 V_MEM64) d v (4*k) (4*k) n FR1);
            [clear; lia | clear - Harr; lia | exact Hn64 | exact D_V]. }
        assert (RV1p : s1 V_MEM64 Ⓠ[8 + v + 32*k] = m Ⓠ[v + 32*k + 8]).
        { replace (8 + v + 32*k) with (v + 8*(4*k + 1)) by ring.
          replace (v + 32*k + 8) with (v + 8*(4*k + 1)) by ring.
          apply (src_limb_plain m (s1 V_MEM64) d v (4*k) (4*k + 1) n FR1);
            [clear; lia | clear - Harr; lia | exact Hn64 | exact D_V]. }
        assert (RV2p : s1 V_MEM64 Ⓠ[16 + v + 32*k] = m Ⓠ[v + 32*k + 16]).
        { replace (16 + v + 32*k) with (v + 8*(4*k + 2)) by ring.
          replace (v + 32*k + 16) with (v + 8*(4*k + 2)) by ring.
          apply (src_limb_plain m (s1 V_MEM64) d v (4*k) (4*k + 2) n FR1);
            [clear; lia | clear - Harr; lia | exact Hn64 | exact D_V]. }
        assert (RV3p : s1 V_MEM64 Ⓠ[24 + v + 32*k] = m Ⓠ[v + 32*k + 24]).
        { replace (24 + v + 32*k) with (v + 8*(4*k + 3)) by ring.
          replace (v + 32*k + 24) with (v + 8*(4*k + 3)) by ring.
          apply (src_limb_plain m (s1 V_MEM64) d v (4*k) (4*k + 3) n FR1);
            [clear; lia | clear - Harr; lia | exact Hn64 | exact D_V]. }

        do 13 x64_step.
        (* now at 0x1285cc, goal = invariant 3.
           If terms explode, `psimpl` after each ADC / store.
           CHECK: the lifter's ADC must match adc_res / adc_cy. *)
        
        refine (conj _ (conj _ (conj _ (conj _ (conj _ (conj _ (conj _ _))))))).
        (* 8 goals, in this order: frame, 0<n/4, RAX, ZF, RSI, RDX, RDI, carry. *)

        -- (* 1. frame: the four stores are already visible in the goal,
                 peel them off from the outermost (offset 24) inwards *)
           apply frame_store;
             [ | eapply (msub_in_dest _ d (32*k+24) (4 * (n / 4)));
                   [ ring | clear - Harr Hn64; lia | clear - Hk; lia ] ].
           apply frame_store;
             [ | eapply (msub_in_dest _ d (32*k+16) (4 * (n / 4)));
                   [ ring | clear - Harr Hn64; lia | clear - Hk; lia ] ].
           apply frame_store;
             [ | eapply (msub_in_dest _ d (32*k+8) (4 * (n / 4)));
                   [ ring | clear - Harr Hn64; lia | clear - Hk; lia ] ].
           apply frame_store;
             [ | eapply (msub_in_dest _ d (32*k) (4 * (n / 4)));
                   [ ring | clear - Harr Hn64; lia | clear - Hk; lia ] ].
           apply (frame_weaken m (s1 V_MEM64) d (4 * k) (4 * (n / 4)) FR1);
             clear - Hk; lia.

        -- (* 2. 0 < n/4 *)
           clear - KB; lia.

        -- (* 3. RAX = n mod 4 : s1 R_RAX is already gone after psimpl,
                 so just case split on n mod 4 and compute *)
           psimpl.
           first [reflexivity | 
           destruct (mod4_cases n) as [-> | [-> | [-> | ->]]]; psimpl; reflexivity ].
        -- (* 4. ZF : same idea as RAX *)
           psimpl.
           try rewrite RAXr.
           destruct (mod4_cases n) as [-> | [-> | [-> | ->]]]; psimpl; reflexivity.

        -- (* 5. RSI. *)
           psimpl.
           try rewrite RSIk.
           rewrite <- Hk.
           f_equal; clear - k u; lia.

        -- (* 6. RDX *)
           psimpl.
           try rewrite RDXk.
           rewrite <- Hk.
           f_equal.
           clear - k v; lia.

        -- (* 7. RDI *)
           psimpl.
           try rewrite RDIk.
           rewrite <- Hk.
           f_equal.
           clear - k d; lia.

        -- (* 8. carry equation *)
           (* 0. the four v limbs, in the forms the goal prints *)
           set (a0 := m Ⓠ[u + 32*k]) in *.
           set (a1 := m Ⓠ[u + 32*k + 8]) in *.
           set (a2 := m Ⓠ[u + 32*k + 16]) in *.
           set (a3 := m Ⓠ[u + 32*k + 24]) in *.
           set (b0 := m Ⓠ[v + 32*k]) in *.
           set (b1 := m Ⓠ[v + 32*k + 8]) in *.
           set (b2 := m Ⓠ[v + 32*k + 16]) in *.
           set (b3 := m Ⓠ[v + 32*k + 24]) in *.
           assert (Ha0 : a0 < 2^64) by (unfold a0; apply getmem_bound).
           assert (Ha1 : a1 < 2^64) by (unfold a1; apply getmem_bound).
           assert (Ha2 : a2 < 2^64) by (unfold a2; apply getmem_bound).
           assert (Ha3 : a3 < 2^64) by (unfold a3; apply getmem_bound).
           assert (Hb0 : b0 < 2^64) by (unfold b0; apply getmem_bound).
           assert (Hb1 : b1 < 2^64) by (unfold b1; apply getmem_bound).
           assert (Hb2 : b2 < 2^64) by (unfold b2; apply getmem_bound).
           assert (Hb3 : b3 < 2^64) by (unfold b3; apply getmem_bound).
           pose proof (limb_block a0 a1 a2 a3 b0 b1 b2 b3 (s1 R_CF)
                         Ha0 Ha1 Ha2 Ha3 Hb0 Hb1 Hb2 Hb3 CF1) as LB.
           cbv zeta in LB.
           destruct LB as [LBeq LBc].
           pose proof (block_equation k
                         (nlimbs (s1 V_MEM64) d (4*k))
                         (nlimbs m u (4*k))
                         (nlimbs m v (4*k))
                         (a0 + 2^64*a1 + 2^128*a2 + 2^192*a3)
                         (b0 + 2^64*b1 + 2^128*b2 + 2^192*b3)
                         _ cin (s1 R_CF) _ EQ LBeq) as BE.

           (* a. pull V_MEM64 out of the register updates without touching goal offsets *)
           match goal with

           | |- context [ nlimbs (?S V_MEM64) d _ ] =>
               set (M_upd := S V_MEM64);
               psimpl in M_upd;
               subst M_upd
           end.

           (* b. 1 << x is 2^x ; 4*(n/4) is 4*(k+1) *)
           rewrite N.shiftl_1_l, <- Hk.

           (* c. the u and v sides *)
           rewrite (nlimbs_four m u k), (nlimbs_four m v k).

           (* d. the dest side: four stores *)
           replace (8 + d + 32*k)  with (d + 32*k + 8)  by ring.
           replace (16 + d + 32*k) with (d + 32*k + 16) by ring.
           replace (24 + d + 32*k) with (d + 32*k + 24) by ring.
           rewrite (store4_nlimbs_mod _ d n k _ _ _ _)
             by (first [ exact Hn64 | clear - Hk Harr KB; lia ]).

           (* e. loaded limbs are the original limbs (already in context!) *)
           rewrite RV0p, RV1p, RV2p, RV3p, RD10p, RD11p.

           (* f. lifter's carries / results are adc_cy / adc_res *)
           rewrite !adc_cy_eq, !adc_res_eq.

           (* g. same exponent as BE, then done *)
           replace (64*(4*(k+1))) with (256*(k+1)) by (clear; lia).
           replace (8 + u + 32*k) with (u + 32*k + 8) by ring.
           exact BE.

      * (* ---- H1: SECOND branch, BC : (s1 R_RCX =? 0) = false (CHECK with Show).
               Jump taken, goal = invariant 0x128560 ---- *)
        apply N.eqb_neq in BC.
        rewrite RCXk in BC.
        assert (Hk1 : k + 1 < n / 4) by (clear - BC; lia).
        exists k.
        refine (conj Hk1 (conj FR1 (conj RCXk (conj RAXr (conj eq_refl (conj RDXk (conj RDIk (conj R8k (conj R9k (conj _ (conj _ _))))))))))).
        -- (* R10 : reuse RD10 already proven before JNZ *)
           rewrite !getmem_mod_l in RD10.
           rewrite !getmem_mod_l.
           replace (16 + u + 32 * k) with (u + (32 * k + 16)) by ring.
           exact RD10.
        -- (* R11 : reuse RD11 already proven before JNZ *)
           rewrite !getmem_mod_l in RD11.
           rewrite !getmem_mod_l.
           replace (24 + u + 32 * k) with (u + (32 * k + 24)) by ring.
           exact RD11.
        -- (* carry equation *)
           replace (2 ^ 8) with 256 by reflexivity.
           exact EQ.
Time Qed.

Lemma add_nc_tail3 :
  forall sp m d u v n cin s1 tr1
    (D_U : d = u \/ ~overlap 64 d (8*n) u (8*n))
    (D_V : d = v \/ ~overlap 64 d (8*n) v (8*n))
    (D_SP : ~overlap 64 d (8*n) sp 8)
    (CF1 : s1 R_CF <= 1)
    (FR1 : frame m (s1 V_MEM64) d (4 * (n / 4)))
    (RAX3 : s1 R_RAX = 2)
    (RSI2 : s1 R_RSI = u ⊕ 8 * (4 * (n / 4)))
    (RDX2 : s1 R_RDX = v ⊕ 8 * (4 * (n / 4)))
    (RDI2 : s1 R_RDI = d ⊕ 8 * (4 * (n / 4)))
    (R8_2 : s1 R_R8 = s1 V_MEM64 Ⓠ[ u + 8 * (4 * (n / 4)) ])
    (EQ : nlimbs (s1 V_MEM64) d (4 * (n / 4)) + 2^(64 * (4 * (n / 4))) * s1 R_CF
          = nlimbs m u (4 * (n / 4)) + nlimbs m v (4 * (n / 4)) + cin)
    (Hn64 : 8 * n <= 2 ^ 64)
    (HR3 : n mod 4 = 3),
  nextinv add_nc (add_nc_invs m sp d u v n cin) add_nc_exit true
    ((Addr 1213735, s1) :: tr1).
Proof.
  intros.
    do 3 x64_step.
    psimpl in BC. discriminate BC.
      (* Simplify the leftover limb count. *)
     assert (NLAST : n = 4 * (n / 4) + 3).
     { pose proof (blocks_plus_rem n) as BR. rewrite HR3 in BR. symmetry. exact BR. }
     x64_step. x64_step. x64_step. x64_step. x64_step.
     x64_step. x64_step. x64_step.
     split.
     apply frame_store.
     apply frame_store.
     apply frame_store.
     apply (frame_weaken m (s1 V_MEM64) d (4 * (n / 4)) n FR1); clear - NLAST; lia.
     rewrite add_msub_l, N.mod_small by (clear - Hn64 NLAST; lia).
     clear - NLAST. lia.
     rewrite (N.add_comm 8 d), <- N.add_assoc, add_msub_l.
     rewrite N.mod_small by (clear - Hn64 NLAST; lia).
     clear - NLAST. lia.
     rewrite (N.add_comm 16 d), <- N.add_assoc, add_msub_l.
     rewrite N.mod_small by (clear - Hn64 NLAST; lia).
     clear - NLAST. lia.
     prep_tail_goal.
     set (k := 4 * (n / 4)) in *.
     exact (tail3_post m (s1 V_MEM64) d u v sp n k cin (s1 R_CF)
           NLAST Hn64 D_U D_V D_SP CF1 FR1 EQ).
Time Timeout 120 Qed.

Lemma add_nc_tail2 :
  forall sp m d u v n cin s1 tr1
    (D_U : d = u \/ ~overlap 64 d (8*n) u (8*n))
    (D_V : d = v \/ ~overlap 64 d (8*n) v (8*n))
    (D_SP : ~overlap 64 d (8*n) sp 8)
    (CF1 : s1 R_CF <= 1)
    (FR1 : frame m (s1 V_MEM64) d (4 * (n / 4)))
    (RAX2 : s1 R_RAX = 1)
    (RSI2 : s1 R_RSI = u ⊕ 8 * (4 * (n / 4)))
    (RDX2 : s1 R_RDX = v ⊕ 8 * (4 * (n / 4)))
    (RDI2 : s1 R_RDI = d ⊕ 8 * (4 * (n / 4)))
    (R8_2 : s1 R_R8 = s1 V_MEM64 Ⓠ[ u + 8 * (4 * (n / 4)) ])
    (EQ : nlimbs (s1 V_MEM64) d (4 * (n / 4)) + 2^(64 * (4 * (n / 4))) * s1 R_CF
          = nlimbs m u (4 * (n / 4)) + nlimbs m v (4 * (n / 4)) + cin)
    (Hn64 : 8 * n <= 2 ^ 64)
    (HR2 : n mod 4 = 2),
  nextinv add_nc (add_nc_invs m sp d u v n cin) add_nc_exit true
    ((Addr 1213735, s1) :: tr1).
Proof.
  intros.
    (* ================= TAIL 2  ================= *)
    -- (* T2: Exactly two leftover limbs. *)
     x64_step. x64_step. x64_step. x64_step. x64_step.
     x64_step. x64_step. x64_step.
     assert (NLAST : n = 4 * (n / 4) + 2).
     { pose proof (blocks_plus_rem n) as BR. rewrite HR2 in BR. symmetry. exact BR. }
     split.
     apply frame_store.
     apply frame_store.
     apply (frame_weaken m (s1 V_MEM64) d (4 * (n / 4)) n FR1); clear - NLAST; lia.
     rewrite add_msub_l. rewrite N.mod_small by (clear - Hn64 NLAST; lia).
     clear - NLAST. lia.
     rewrite (N.add_comm 8 d), <- N.add_assoc, add_msub_l.
     rewrite N.mod_small by (clear - Hn64 NLAST; lia).
     clear - NLAST. lia.
     prep_tail_goal.
     set (k := 4 * (n / 4)) in *.
     exact (tail2_post m (s1 V_MEM64) d u v sp n k cin (s1 R_CF)
              NLAST Hn64 D_U D_V D_SP CF1 FR1 EQ).
    psimpl in BC. discriminate BC.
Time Qed.

Lemma add_nc_tail1 :
  forall sp m d u v n cin s1 tr1
    (D_U : d = u \/ ~overlap 64 d (8*n) u (8*n))
    (D_V : d = v \/ ~overlap 64 d (8*n) v (8*n))
    (D_SP : ~overlap 64 d (8*n) sp 8)
    (CF1 : s1 R_CF <= 1)
    (FR1 : frame m (s1 V_MEM64) d (4 * (n / 4)))
    (RAX1 : s1 R_RAX = 0)
    (RSI1 : s1 R_RSI = u ⊕ 8 * (4 * (n / 4)))
    (RDX1 : s1 R_RDX = v ⊕ 8 * (4 * (n / 4)))
    (RDI1 : s1 R_RDI = d ⊕ 8 * (4 * (n / 4)))
    (R8_1 : s1 R_R8 = s1 V_MEM64 Ⓠ[ u + 8 * (4 * (n / 4)) ])
    (EQ : nlimbs (s1 V_MEM64) d (4 * (n / 4)) + 2^(64 * (4 * (n / 4))) * s1 R_CF
          = nlimbs m u (4 * (n / 4)) + nlimbs m v (4 * (n / 4)) + cin)
    (Hn64 : 8 * n <= 2 ^ 64)
    (HR1 : n mod 4 = 1),
  nextinv add_nc (add_nc_invs m sp d u v n cin) add_nc_exit true
    ((Addr 1213726, s1) :: tr1).
Proof.
  intros.  
  x64_step. x64_step. x64_step.
  (* Simplify constant 0 expressions with psimpl (avoids unary 2^64 reduction). *)
  replace (scast 32 64 (msub 32 ((1 >> 0) mod 2^32) 1) mod 2^32)
    with 0 by (psimpl; reflexivity).
  replace (((0 >> 0) mod 2^32 + (0 >> 0) mod 2^32) mod 2^32)
    with 0 by (psimpl; reflexivity).

  prep_tail_goal.
  set (k := 4 * (n / 4)) in *.
  assert (NLAST : n = 4 * (n / 4) + 1).
  { pose proof (blocks_plus_rem n) as BR. rewrite HR1 in BR. symmetry. exact BR. }
  split.
  apply frame_store_idx;
      [ apply (frame_weaken m (s1 V_MEM64) d (4 * (n / 4)) n FR1); clear - NLAST; lia
      | exact Hn64
      | clear - NLAST; lia ].
  exact (tail1_post m (s1 V_MEM64) d u v sp n k cin (s1 R_CF)
          NLAST Hn64 D_U D_V D_SP CF1 FR1 EQ).
Time Qed.

Axiom skip : forall {T : Type}, T.

Lemma add_nc_tails :
  forall s sp m t s' x' d u v n cin s1 t1 t2
    (MDL : models x64typctx s)
    (RSP : s R_RSP = sp) (MEM : s V_MEM64 = m)
    (RDI : s R_RDI = d) (RSI : s R_RSI = u) (RDX : s R_RDX = v)
    (RCX : s R_RCX = n) (R8 : s R_R8 = cin)
    (N1 : 1 <= n) (NMAX : n < 2^61) (CIN : cin <= 1)
    (D_U : d = u \/ ~overlap 64 d (8*n) u (8*n))
    (D_V : d = v \/ ~overlap 64 d (8*n) v (8*n))
    (D_SP : ~overlap 64 d (8*n) sp 8)
    (SPL : (x', s') :: t = t2 ++ (Addr 0x128517, s1) :: t1)
    (PRE : frame m (s1 V_MEM64) d (4 * (n / 4)) /\
        0 < n mod 4 /\ s1 R_RAX = n mod 4 /\
        s1 R_RSI = u ⊕ 8 * (4 * (n / 4)) /\
        s1 R_RDX = v ⊕ 8 * (4 * (n / 4)) /\
        s1 R_RDI = d ⊕ 8 * (4 * (n / 4)) /\
        nlimbs (s1 V_MEM64) d (4 * (n / 4)) + 2^(64 * (4 * (n / 4))) * s1 R_CF
          = nlimbs m u (4 * (n / 4)) + nlimbs m v (4 * (n / 4)) + cin)
    (ENTRY : startof t1 (Addr 0x128517, s1) = (Addr 0x1284e0, s))
    (MDL1 : models archtyps s1),
  nextinv add_nc (add_nc_invs m sp d u v n cin) add_nc_exit false
    ((Addr 0x128517, s1) :: t1).
Proof.
  intros.
  clear s t s' x' t2 MDL RSP MEM RDI RSI RDX RCX R8 N1 CIN SPL ENTRY.
  try cbv zeta in PRE.
  destruct PRE as (FR1 & Hr & RAXr & RSIc & RDXc & RDIc & EQ).
  assert (Hn64 : 8 * n <= 2 ^ 64) by (clear - NMAX; lia).
  assert (CF1 : s1 R_CF <= 1) by (apply N.lt_succ_r, (MDL1 R_CF 1 eq_refl)).
  x64_step. x64_step. x64_step.
  -- (* T1: Addr 1213726 *)
     destruct (mod4_cases n) as [H0 | [HR1 | [H2 | H3]]].
     ++ rewrite H0 in Hr. discriminate Hr.
     ++ match goal with

        | |- nextinv _ _ _ _ ((_, ?st) :: _) =>
            assert (RAX1 : st R_RAX = 0) by (rewrite HR1; psimpl; reflexivity)
        end.
        exact (add_nc_tail1 sp m d u v n cin _ _ D_U D_V D_SP
                 CF1 FR1 RAX1 eq_refl RDXc RDIc eq_refl EQ Hn64 HR1).
     ++ rewrite H2 in BC. psimpl in BC. discriminate BC.
     ++ rewrite H3 in BC. psimpl in BC. discriminate BC. 
  -- (* T2 / T3: Addr 1213735 *)
     destruct (mod4_cases n) as [H0 | [H1 | [HR2 | HR3]]].
     ++ rewrite H0 in Hr. destruct (N.lt_irrefl 0 Hr).
     ++ rewrite H1 in BC. psimpl in BC. discriminate BC.
     ++ match goal with

        | |- nextinv _ _ _ _ ((_, ?st) :: _) =>
            assert (RAX2 : st R_RAX = 1) by (rewrite HR2; psimpl; reflexivity)
        end.
        exact (add_nc_tail2 sp m d u v n cin _ _ D_U D_V D_SP
                 CF1 FR1 RAX2 eq_refl RDXc RDIc eq_refl EQ Hn64 HR2). 
      ++ match goal with

        | |- nextinv _ _ _ _ ((_, ?st) :: _) =>
            assert (RAX3 : st R_RAX = 2) by (rewrite HR3; psimpl; reflexivity)
        end.
      exact (add_nc_tail3 sp m d u v n cin _ _ D_U D_V D_SP
                    CF1 FR1 RAX3 eq_refl RDXc RDIc eq_refl EQ Hn64 HR3).
Time Timeout 15 Qed.


(* ------------------------------------------------------------------ *)
(* 5. THE MAIN THEOREM.                                                *)
(*    The hypotheses are the precondition; the invariant at the four   *)
(*    RETs (section 3) is the postcondition.                           *)
(* ------------------------------------------------------------------ *)
Theorem add_nc_correct:
  forall s sp m t s' x' d u v n cin
    (ENTRY: startof t (x',s') = (Addr 0x1284e0, s))
    (MDL: models x64typctx s)
    (* the arguments: rp=RDI, up=RSI, vp=RDX, n=RCX, cin=R8 *)
    (RSP: s R_RSP = sp) (MEM: s V_MEM64 = m)
    (RDI: s R_RDI = d) (RSI: s R_RSI = u) (RDX: s R_RDX = v)
    (RCX: s R_RCX = n) (R8: s R_R8 = cin)
    (* the function contract *)
    (N1: 1 <= n) (NMAX: n < 2^61) (CIN: cin <= 1)
    (* no array runs off the end of the address space *)
    (* (NW: u + 8*n <= 2^64 /\ v + 8*n <= 2^64 /\ d + 8*n <= 2^64 /\ sp + 8 <= 2^64) *)
    (* the destination overlaps neither source nor the return address;
       the two sources may overlap each other *)
    (* In-place operations are allowed, but partial overlaps are not. *)
    (D_U: d = u \/ ~overlap 64 d (8*n) u (8*n))
    (D_V: d = v \/ ~overlap 64 d (8*n) v (8*n))
    (D_SP: ~overlap 64 d (8*n) sp 8),
  satisfies_all add_nc (add_nc_invs m sp d u v n cin) add_nc_exit ((x',s')::t).
Proof.
  intros.
  Local Ltac step := time x64_step.
  assert (Hn64 : 8 * n <= 2 ^ 64) by (clear - NMAX; lia).
  apply prove_invs.

  - (* Goal 1: ENTRY = stretches E1 and E2.   OWNER: <you>
       Code from 0x1284e0:
         MOV EAX,ECX ; SHR RCX,2 ; AND EAX,3 ; BT R8,0 ; JRCXZ 0x128517
         if RCX <> 0:  MOV R8,[RSI] ; MOV R9,[RSI+8] ; DEC RCX ; JMP 0x128594
       JRCXZ jumps when n/4 = 0.  That is E2 (n < 4), arriving at 0x128517.
       Falling through is E1 (n >= 4), arriving at 0x128594.
       NOT COMPILED. Which branch comes first is decided by BC (see below). *)
    simpl. rewrite ENTRY.
    step. step. step. step. step.   (* MOV EAX,ECX ; SHR ; AND ; BT *)                    (* JRCXZ 0x128517 : two goals *)

    + (* ---- E2: BC : (n >> 2 =? 0) = true (jump taken, n < 4).
             Goal = TAILS invariant 0x128517 with c = 0 ---- *)
      apply N.eqb_eq in BC.
      rewrite shr2 in BC. (* BC : n / 4 = 0 *)
      refine (conj _ (conj _ (conj _ (conj _ (conj _ (conj _ _)))))).
      * (* frame *)
        rewrite MEM. apply frame_refl.
      * (* 0 < n mod 4 *)
        clear - BC N1. lia.
      * (* RAX = n mod 4 *)
        psimpl.
        rewrite ?N.shiftr_0_r, ?and3, ?mod32_idem, ?mod32_mod4.
        exact (scast_mod4 n).
      * (* RSI = u + 8 * (4 * (n / 4)) *)
        psimpl.
        rewrite BC, N.mul_0_r, N.add_0_r, N.mod_small
          by (rewrite <- RSI; apply (MDL R_RSI 64 eq_refl)).
        exact RSI.
      * (* RDX = v + 8 * (4 * (n / 4)) *)
        psimpl.
        rewrite BC, N.mul_0_r, N.add_0_r, N.mod_small
          by (rewrite <- RDX; apply (MDL R_RDX 64 eq_refl)).
        exact RDX.
      * (* RDI = d + 8 * (4 * (n / 4)) *)
        psimpl.
        rewrite BC, N.mul_0_r, N.add_0_r, N.mod_small
          by (rewrite <- RDI; apply (MDL R_RDI 64 eq_refl)).
        exact RDI.
      * (* carry equation with 0 limbs *)
        psimpl. rewrite BC, N.mul_0_r, nlimbs_0.
        exact (cin_bt0 cin CIN).

    + (* ---- E1: BC : (n >> 2 =? 0) = false (fall through, n >= 4).
             Goal = LOOP HEAD invariant 0x128594 with k = 0 ---- *)
      apply N.eqb_neq in BC.
      rewrite shr2 in BC.
      assert (HB1 : 1 <= n / 4) by (clear - BC; lia).
      step. step. step. step. (* MOV R8,[RSI] ; MOV R9,[RSI+8] ; DEC RCX ; JMP *)
      exists 0.
      assert (Hu64 : u < 2 ^ 64) by (rewrite <- RSI; apply (MDL R_RSI 64 eq_refl)).
      assert (Hv64 : v < 2 ^ 64) by (rewrite <- RDX; apply (MDL R_RDX 64 eq_refl)).
      assert (Hd64 : d < 2 ^ 64) by (rewrite <- RDI; apply (MDL R_RDI 64 eq_refl)).
      assert (Eu0 : u ⊕ 32 * 0 = u) by (rewrite N.mul_0_r, N.add_0_r; apply N.mod_small, Hu64).
      assert (Ev0 : v ⊕ 32 * 0 = v) by (rewrite N.mul_0_r, N.add_0_r; apply N.mod_small, Hv64).
      assert (Ed0 : d ⊕ 32 * 0 = d) by (rewrite N.mul_0_r, N.add_0_r; apply N.mod_small, Hd64).
      assert (Eu8 : m Ⓠ[ u ⊕ (32 * 0 + 8) ] = m Ⓠ[ 8 + u ])
        by (rewrite N.mul_0_r, N.add_0_l, N.add_comm, getmem_mod_l; reflexivity).
      rewrite ?Eu0, ?Eu8, ?Ev0, ?Ed0.
      refine (conj _ (conj _ (conj _ (conj _ (conj _ (conj _ (conj _ (conj _ (conj _ (conj _ _)))))))))).
        -- (* 0 < n/4 *)
           clear - HB1; lia.
        -- (* frame*)
           apply frame_refl.
        -- (* RCX = n/4 - 1 - 0 *)
           psimpl.
           rewrite shr2, msub64_one; [ reflexivity | exact HB1 | exact (n_div4_lt n NMAX) ].
        -- (* RAX = n mod 4 *)
           psimpl. rewrite ?N.shiftr_0_r, ?and3, ?mod32_idem, ?mod32_mod4.
           exact (scast_mod4 n).
        -- (* RSI = u + 32*0 *)
           reflexivity.
        -- (* RDX = v + 32*0 *)
           exact RDX.
        -- (* RDI = d + 32*0 *)
           exact RDI.
        -- (* R8 = m Ⓠ[u + 32*0] *)
           psimpl. reflexivity.
        -- (* R9 = m Ⓠ[u + 32*0 + 8] *)
           psimpl. reflexivity.
        -- (* ZF = (RCX =? 0) *)
           psimpl. reflexivity.
        -- (* carry equation with 0 limbs: CF = cin *)
           psimpl. rewrite N.mul_0_r, nlimbs_0.
           exact (cin_bt0 cin CIN).

  - intros.
    erewrite startof_prefix in ENTRY; try eassumption.
    eapply models_at_invariant; try eassumption.
    apply add_nc_welltyped.
    intro MDL1.
    destruct_inv 64 PRE.

    (* ================= TAILS 0x128517 =================
       >>> T1, T2, T3 GO HERE <<<   OWNERS: T1 Sudeepthi, T2 Miranda, T3 Lincoln
       Start of the arm:
         try cbv zeta in PRE.
         destruct PRE as (FR1 & Hr & RAXr & RSIc
                          & RDXc & RDIc & EQ).
       Then step. until the branch on r, and fill one bullet per tail.
       Agree on the bullet order with Show before pasting; put the pieces in
       the order the goals appear (r = 1, 2, 3). Each ends with the
       POSTCONDITION (see X2 for a finished example of the ending). *)
    + exact (add_nc_tails s sp m t s' x' d u v n cin s1 t1 t2
         MDL RSP MEM RDI RSI RDX RCX R8 N1 NMAX CIN
         D_U D_V D_SP SPL PRE ENTRY MDL1).

    (* ================= LOOP BODY 0x128560 =================
       >>> B1 GOES HERE <<< *)
    + exact (add_nc_loop_body s sp m t s' x' d u v n cin s1 t1 t2
               MDL RSP MEM RDI RSI RDX RCX R8 N1 NMAX CIN D_U D_V D_SP UT SPL PRE ENTRY MDL1).

    (* ================= LOOP HEAD 0x128594 ================= *)
    + exact (add_nc_loop_head s sp m t s' x' d u v n cin s1 t1 t2
               MDL RSP MEM RDI RSI RDX RCX R8 N1 NMAX CIN D_U D_V D_SP SPL PRE ENTRY MDL1).

    (* ================= LOOP EXIT 0x1285cc ================= *)
    + try cbv zeta in PRE.
      destruct PRE as (FR1 & BP & RAXr & ZFr & RSIc
                       & RDXc & RDIc & EQ).
      assert (CF1 : s1 R_CF <= 1) by (apply N.lt_succ_r, (MDL1 R_CF 1 eq_refl)).

      step. (* JNZ 0x128517 *)

      * (* ---- X2: BC : (n mod 4 =? 0) = true.
               Jump not taken, ADC EAX,EAX, goal = POSTCONDITION at 0x1285d4 ---- *)
        step.
        apply N.eqb_eq in BC.
        assert (Hn : 4 * (n / 4) = n) by (clear - BC; lia).
        rewrite Hn in FR1, EQ.
        assert (CFcase : s1 R_CF = 0 \/ s1 R_CF = 1) by (clear - CF1; lia).
        refine (conj FR1 (conj _ (conj _ _))).
        -- (* RAX <= 1 *)
           psimpl.
           match goal with

           | |- ((scast 32 64 ?e) mod 2^32) <= 1 =>
               assert (RAXnew : ((scast 32 64 e) mod 2^32) = s1 R_CF) by
                 (rewrite BC; clear - CFcase; destruct CFcase as [-> | ->]; psimpl; reflexivity)
           end.
           rewrite RAXnew. exact CF1.
        -- (* U + V + cin equation *)
           psimpl.
           match goal with

           | |- context [ ((scast 32 64 ?e) mod 2^32) ] =>
               assert (RAXnew : ((scast 32 64 e) mod 2^32) = s1 R_CF) by
                 (rewrite BC; clear - CFcase; destruct CFcase as [-> | ->]; psimpl; reflexivity)
           end.
           rewrite RAXnew, N.shiftl_1_l.
           match goal with

           | |- context [ nlimbs (?S V_MEM64) d n ] =>
               replace (S V_MEM64) with (s1 V_MEM64) by (psimpl; reflexivity)
           end.
           exact EQ.
        -- (* return address intact *)
           exact (frame_read_noverlap m (s1 V_MEM64) d n sp FR1 D_SP).
      * (* ---- X1: BC : (n mod 4 =? 0) = false.
               Jump taken, goal = TAILS invariant 0x128517 ---- *)
        apply N.eqb_neq in BC.
        refine (conj FR1 (conj _ (conj RAXr (conj RSIc (conj RDXc (conj RDIc _)))))).
        -- (* 0 < n mod 4 *)
           clear - BC; lia.
        -- (* carry equation *)
           rewrite N.shiftl_1_l.
           replace ((s1 [R_ZF := 0]) V_MEM64) with (s1 V_MEM64) by (psimpl; reflexivity).
           exact EQ.
Time Qed.


(* ------------------------------------------------------------------ *)
(* STEP 4 (when everything is proved):                                 *)
(*     Print Assumptions add_nc_correct.                               *)
(* The output must not mention any Admitted lemma.                     *)
(* ------------------------------------------------------------------ *)