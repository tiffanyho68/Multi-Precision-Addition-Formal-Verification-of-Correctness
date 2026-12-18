Multi-Precision Addition Correctness Proof README

Team: Rocq Paper Scissors

# 1. What this submission proves

add_nc_proof.v proves, in Rocq using the Picinae_psimpl framework, the correctness of multi-precision addition (mpn_add_nc).

The single main theorem within the code file is add_nc_correct.

# 2. Files added to Picinae_psimpl in this submission

1. add_nc_proof.v: The proof (main file)
2. libgmp_so_10_5_0___gmpn_add_nc_amd64.v: Lifted file provided by Ilan  
3. gmpn_add_nc_disassembly.asm: non-lifted code derived from libgmp_so_10_5_0___gmpn_add_nc_amd64.v with Claude (not needed - just for reference)
4. All Picinae files are unmodified except _CoqProject, which now lists add_nc_proof.v

# 3. Development environment

* Our group all used Mac
* Used Rocq 9.2.0 (rocq-core / rocq-runtime 9.2.0, rocq-stdlib 9.1.0), compiled with OCaml 4.14.2, installed with opam (switch: rocq-9) - older Rocq versions failed
* Picinae_psimpl branch from Charles Averill's Picinae GitHub
* IDE: Visual Studio Code with the VsRocq extension 

# 4. Setting up Rocq (opam)

If you use opam, activate a Rocq 9 environment (or create one):

opam switch create rocq-9 ocaml-base-compiler.4.14.2   # skip if it exists <br>
eval $(opam env --switch=rocq-9) <br>
opam repo add rocq-released https://rocq-prover.org/opam/released <br>
opam install rocq-prover <br>
rocq --version 

# 5. Building and testing

1. Unzip the submission and enter the Picinae_psimpl folder:

   cd Picinae_psimpl

2. Activate the Rocq environment (if you use opam) and check the version:

   eval $(opam env --switch=rocq-9) <br>
   rocq --version        # must print: The Rocq Prover, version 9.x

3. Build everything (Picinae first, then the lifted file, then our proof):

   make <br>
   echo $?

   * Warnings are fine.
   * Runtime may require a little waiting (should take no more than 10 min total).
   * The submission contains no pre-compiled files (".vo", ".glob", etc.), so "make" compiles everything from source, including our proof. To rebuild from scratch: "make clean".
   * echo $? should show 0 for no errors.

4. To inspect the proof in Visual Studio Code with VsRocq extension: 

   Open the "Picinae_psimpl" folder, open "add_nc_proof.v", and step to the end. The whole file should turn green with no errors ending at the "Qed." of "add_nc_correct".


  
