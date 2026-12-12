# Fork native verification

- Result: passed (exit 0); command completed in about 5.3 seconds.
- Tested revision: `8054ac27603b27608dd2a7a3a48a797d5b254451`.
- Command: `bash /home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/fork-verification.sh 8054ac27603b27608dd2a7a3a48a797d5b254451`
- Evidence: `TestNativeScopedProviderSwitch` passed. It reported the native fork destination override reached C while source/workspace default remained B; scoped provider applied without daemon restart; idle and unrelated work retained, goal restored, and queued entry count remained 1.
- Full output: `fork-native-3.log`; exit status: `fork-native-3.exit`.
- Still-running operation: none (owned handle 60298 completed).
