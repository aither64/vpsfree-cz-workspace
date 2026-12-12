# Generator Custom-input final review inventory outline

Preparation only. Complete exact head/tree/diff/source and static quick bindings
will be added AFTER implementer2 SOURCE_READY and root ordinary commit.

Requested outcome: fix client review's omitted required Custom request fields at
the generator owner, retaining finite schema generation and existing selection.
Base06865bb..published3883 (reviewed context/raw capability) -> one NEW coherent
RawMessage body-input capability commit. No dependency or generated-output update
stream in generator; complete two-commit history must remain explicit. No
migrations, state format/server changes or default integration. Existing client6c
is frozen/unpublished and still references3883; preserve original review findings
and grant. Final regeneration folds into one unpublished client owning commit.

All four lanes / High apply: additive public input contract, shared generator
boundary and downstream use. Retain reviewer0 saved Astra/xhigh/read_only.
Expected four paths: new parameters/custom_input.rb, action.go.erb conditional
encoding/json import, generator_spec.rb, clients/go/README.md. Exact final scope
must be taken from actual source/index/commit, not this outline.

Contract: ordinary :io/:input Custom body -> json.RawMessage field/SetX; ordinary
GET fails generation before files; global includes specialization and Custom
outputs unchanged. All three call modes keep the existing namespaced makeInput
-> stdlib json.Marshal owner, validation/HTTP/auth unchanged. Selected nil/null
sends null, invalid selected JSON fails before auth/HTTP, unselected invalid is
ignored; no server validator or input byte equality promise. Existing nil-selection
map means all fields including new raw nils; owning documentation is required.

Seven schema input consumers: IpReleaseCampaign.Create/Exempt.addresses,
IpReleaseRequest.Keep.addresses, WebuiUserSetting.Set.value,
SystemConfig.Update.value, Webauthn.Authentication/Registration.Finish.
public_key_credential.487 metadata includes remain string; no ordinary Custom GET.
Confctl's8 finite read-only/known-auth actions do not use Custom request fields.
Custom output values/options remain only in CallRaw body, no typed output expansion.

Static Ruby/ERB/embedded-Go/RuboCop/whitespace precede commit/review; runtime
existing generated integration and same captured-schema regeneration are held
until review disposition. Source-derived tests are not executed evidence.
