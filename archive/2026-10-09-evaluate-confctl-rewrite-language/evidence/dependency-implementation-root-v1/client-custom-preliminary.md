# Preliminary required Custom-input gap

Reviewer0 final client review is still active at exact6c3b341d. Source-confirmed
new IpReleaseCampaign.Create/Exempt and IpReleaseRequest.Keep addresses and
WebuiUserSetting.Set value are required Custom fields but omitted by generation.
Architect0's finite captured-schema census finds seven ordinary Custom inputs:
those four plus SystemConfig.Update.value and Webauthn.Authentication/Registration
Finish.public_key_credential. All are nonnullable POST/PUT body inputs; no ordinary
Custom GET input.487 other Custom inputs are specialized global-meta includes.

This is preliminary review evidence and a design investigation, not a completed
review or implementation result. Proposed owner is the existing generator,
using opaque JSON body values without adding a runtime schema interpreter,
output projection engine or custom query encoding. Exact null/invalid/GET
semantics, history and implementation brief remain architect-owned/pending.
Client remains frozen and unpublished. Confctl's finite adapter uses none of
these actions. Root will disposition the complete final report before runtime.
