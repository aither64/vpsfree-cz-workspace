# SSH/cssh committed-unit review and reconciliation

Reviewer0, retained Astra/xhigh/read_only, independently reviewed
bbde13f86ff6dae3f63c3b4de7ad5446a2907851..de409bee849c68ab704b8acfc47694782ed26429,
tree edeb80bd61396719eab82b8adb075d19d0a1bee5, all four lanes/high risk. Full
packet is go-ssh-final-review-packet.md. Review is static source/artifact
inspection, with no executed reproduction, original/native-terminal or package
acceptance. Native member identity/thread and roster67 settings were verified.

Two Important findings, no Blocking findings:

- SSH-F1, general/risk, ssh.go394-400: filepath.Join cleans relative input-file
  link/.. components before filesystem traversal, potentially sending the wrong
  stdin bytes to every selected host. Accepted for correction in the existing
  file-input owner with disposable actual-child regression; missing-filename
  text behavior remains deliberately supported.
- SSH-F2, architecture/general/compatibility: exposed local interactive mode
  requires getent, but the actual exported prototype package PATH only supplies
  git/openssh/nix. Accepted for correction by adding the selected NSS provider
  to the runtime wrapper and its fixture substitution boundary, without a
  SHELL/sudo/passwd fallback. Documentation alone does not resolve this defect.

Both are assigned to implementer1 in the frozen consolidated owner root, with
focused checks and ordinary amendment of the one unpublished unit, preserving
old immutable review evidence and all unrelated work. Lead will verify the
narrow requested corrections under step9; no automatic full reviewer rerun.
Long/package/adoption checks wait for resolution.

Resolved in6fd503f683449d8361c45ca46b549f7f9e38aacb,
tree e75693092a6af4f7cd2638c2d3f7e060df95c47d, one18-path2460/15 unit from
bbde13f. Lead inspected complete four-path correction and bound all18 exact
disk/committed rows/actual native0 family5.870s/CLI0.014s/fullCLI0.075s/vet/
Nix parser/pure native-vs-fixture PATH/format/ordinary-amend receipts. Physical
symlink/parent input bytes reach both serial/parallel real fake children;
pkgs.glibc.bin is in runtime PATH and the fixture provider is explicitly
substituted. Actual Nixfmt1.5.0 receipt is retained as supplied. Unsupported
legacy Nix read-only flag refusal1 remains, same pure recipe retry0. Normal
hooks retain72-column warnings<=80. No package realization/ambient getent proof.
Evidence: evidence/go-ssh-review-fix-parent-bindings-v1.json. Both findings
closed under step9; no automatic reviewer rerun. Shared core/CLI/registry
ownership handed to imp3 for immutable import/R2 counter/listing integration;
SSH roots stay frozen and imp1 owns separate T1b-M source.

Other lanes: no additional architecture finding; no scope finding. Existing
selection/confirmation/argv/input presence/reopening/descriptor merge/order/
completion aggregation and deliberately ignored completed cssh failure match
the bounded source contract. Inherited interactive SSH preserves caller PGID,
uses owned-child-only TERM/two-second/KILL with joined escalation/sole Wait,
and restores foreground-owned termios. It makes no descendant or remote-stop
guarantee and does not resolve I2.

Accepted source disposition: pinned tty-command0.10.1 cmd.rb81-92 converts the
nil shellHook supplied by nix.rb300 to present-empty export. Current Go code,
tests and README are correct. Held Stage3 unset wording stays historical;
current acceptance supersedes it. No implementation change to unset is wanted.
The cssh command-string construction, lack of per-host F/port translation,
ignored completed nonzero and nonaggregate result.err behavior remain explicit
source quirks. Native background/TTIN/TTOU/stop-resume/inherited-signal equivalence
and precise UI/scheduling remain unverified.

Reviewer independently bound the complete one16-path/2400-addition/15-deletion
commit and final full-index binary diff SHA256
bc0b67c212a53d8fd09fbf23577f7cfe9f946c923c5b190ad87bdf0d82a55f86.
The old five iterations are absent from this review series, retained only as
historical refs/receipts. No obsolete unit history, redundant update streams,
transitional compatibility shim or migrations. No merged/released/deployed/
external intermediate consumer boundary requires those iterations. Whole final
rewrite history still requires separate review.

Evidence: report.json SHA2566079ecbb53fbd986a328153faca106f4516345fe7d27b624a69506bc7325f041
and established SSH-final handoff artifacts match. Reviewer inspected native0
normal signing/commit/hook receipts, retaining <=80/72-column warning details,
and parent raw test/vet evidence at exact88c9aac. Entire tree/patch equality
supports reuse of core5.859s/CLI0.014s and vet0; no reviewer rerun. Initial
signature/concurrent-command refusals remain historical failures. Package/tool
closure, whole-module/race/original comparisons/disposable loopback/GUI/native
terminal gates remain open. No merge/deploy/cutover or whole-product readiness.
