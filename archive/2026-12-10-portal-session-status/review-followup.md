# Narrow final asset follow-up

After initial review, lead inspection found that all three templates still selected
app.js?v=102 despite changed app bytes. Changed them to v103 and raised the existing
asset-version regression's predecessor threshold to102. No JavaScript, Go runtime,
Ruby behavior or new test mechanism changed. Asset and shipped-browser HTTP tests
pass1.531s; runtime diff from old34c095bd to new head is exactly4 lines in4 files.

The asset change is folded into the owning first activity commit. Final runtime
basec014e003e6b0d91dd812ea8b65bfc9dee91d7205, head
e06f9fee3d02eb7ebdfdc8c441e7457ee1951c13, four commits:
f940930bf06f5935cce98915b55c09dfd9470014 activity+asset URLs,
82144e0e4475a24ce148ef441b019c8f5121092e recovery status,
4f400680037c76bb589b0e2e7c855db0b45e946d history work,
e06f9fee3d02eb7ebdfdc8c441e7457ee1951c13 proof reuse.

Consumers each regenerated from their original base, no intermediate pin kept:
workspace base117ffdd37f4556ceb68a7c898e8ed92f873148e6 →
a825c7ac3e4b1d81b1f48fd94b2e3445595d1f6e; configuration base
1c645670ee6cde8a3d2d6916192b62195c1cd6fa →
bfd7711f81c7399aecf4aa181050b6ca288759ef. Deployment contract passes. Extension,
all sibling/follows inputs and protocol/native versions unchanged. No migrations.

Original package build/CI48512877876 attempt1 both passed at old heads; no
candidate deployed. Its root remains for reference until final build finishes.
The changed asset requires a new composed build and final CI48515443617 attempt1.
Review only the changed general/cache and final-history/pin conclusions; prior
architecture/risk/scope conclusions remain applicable unless this diff reveals a
new issue. Append a dated/explicit final-head addendum to review.md. No source
edits or costly suites. Do not trigger a live switch.
