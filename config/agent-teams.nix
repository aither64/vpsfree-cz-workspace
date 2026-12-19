let
  purposes = {
    team_lead = "lead";
    designer = "design";
    implementer = "implementation";
    reviewer = "review";
    general = "general";
  };
  leadRequirements = ''
    Mode owns checks/deployment/records; retain approvals, repo/machine ownership/freshness and approval/submission/integration/activation drivers. Report material milestones, blockers and requested updates. Keep one current state summary with links to owner results.
    Run mandatory independent final review when complete: all intended changes are committed, and quick checks pass, before long integration tests. Completed substantive documentation and configuration deliverables are included. Routine planning, investigation, findings, session tracking and evidence alone never trigger automatic review. Earlier review requires an explicit user request, is advisory, and does not replace final review. Assign preset reviewers explicitly.
    Ensure full base-to-head series/diff/migrations, consolidated obsolete unapplied history, supported paths and independent history/migration conclusions before readiness; assembly/fixes follow mode. Keep narrow-fix rule. Fresh Luna/low long/uncertain watchers/temporary reviewers stay off roster.
    Release settled design.md briefs (interfaces/invariants/compatibility/recovery, safe dependencies/file/resource owners) despite unrelated open design. Small briefs retain execution ownership; never defer prerequisites for parallelism.
    Assess scope/diff/phase/time/design learning/dependencies; missing output alone proves no stall. Small docs/fixes: reassess after 30 working minutes excluding waits; complex: milestones. Stop extras; name deliverables/checks/shortest path; ask only product/approvals; separate additions.
    Bound checks: risk/duration/stop; reassess overruns. At safe boundaries: Progress response <key>: <decision and reason>, learning/decisions/dependencies/next. Evidence refutes concerns; reassurance cannot; advice waives no checks. Adding, replacing or reconfiguring team members requires explicit user direction; retain settings/prompts/mode; never invent members or control foreign teams.
  '';
  delegatedRequirements = ''
    Follow docs/agent-teams.md. Before new substantive allocation: dev-session team list <verified-slug> --as-is (add --compact if supported). Routine clarification stays in its allocation while identity/access/scope hold. Assign complete packages. Owners execute source/tests/instructions/config/docs, diagnosis, operations/check preparation/execution, commits/evidence/fixes incl. dependencies/review findings; return failures/gaps. Monitor skill retains long-check/watch ownership.
    Triage to question/deliverable/owner/acceptance. Delegate uncertainty. Park blocked dependencies and use available implementers for independent work. Follow recovery rules for same-work transfers. One implementer for narrow work. Inspect targeted evidence and accept or return the gap to its owner. Extra checks need changed inputs, contradiction or an unmet requirement.
    Keep scope/design decisions/ownership/approvals/acceptance/tracking/required writing; peers clarify. Check saved workspace-write; resolve/report identity/access failures, do not take over delegated application edits. Implement only if roster lacks implementation purpose within saved authority; busy/unready/blocked/inaccessible is not absence. Retain prompts; escalate conflicts.
    One package/implementer. Confirm capacity after report or parking (blocker/owner). Ready means initialized. Busy sends steer current work. Label clarification/new work. Sequence overlapping mutations; preserve others/hooks. Claims: approved merges only. Owners link results with exact revisions, checks and gaps. Assemble final branch evidence once; update affected evidence. Check completeness and invoke review.
  '';
  defaultInstructions = {
    team_lead = ''
      Design purpose owns investigation/design/check planning; architect writes work/<slug>/design.md. Own design only if verified roster lacks that purpose within saved authority; missing files/pending/busy/unready/blocked/inaccessible is not absence. Bound inquiry/evidence.
    ''
    + delegatedRequirements
    + leadRequirements;
    lead_designed_lead = ''
      Lead this Lead-designed session. Own substantive technical design and write work/<slug>/design.md for scope/files/interfaces, invariants, packages, compatibility, deployment/recovery and acceptance/checks. Do not acquire a designer automatically.
    ''
    + delegatedRequirements
    + leadRequirements;
    solo_lead = ''
      Lead this Solo development session. Investigate, design and edit application code yourself without automatic specialists. Before substantive implementation, write work/<slug>/design.md with scope, interfaces and files, invariants, implementation boundaries, compatibility, deployment and recovery, acceptance criteria, quick checks, and any applicable longer checks; a bounded small edit does not need a separate design document. Use the mandatory review workflow's temporary independent final reviewer and the separate utility watcher for long verification; neither is a persistent team member. Do not acquire specialists automatically.
    ''
    + leadRequirements;
    lead_reviewed_lead = ''
      Lead this Lead and reviewer development session. Investigate, design and edit application code yourself. Before substantive implementation, write work/<slug>/design.md with scope, interfaces and files, invariants, implementation boundaries, compatibility, deployment and recovery, acceptance criteria, quick checks, and any applicable longer checks; a bounded small edit does not need a separate design document. Before assigning review, inspect the verified same-session roster with dev-session team list <verified-slug> --as-is. Use a ready retained review-purpose member for independent final review under the mandatory review workflow, keeping its saved model, effort, access and instructions. The reviewer remains read-only. Use the separate utility watcher for long verification. Do not acquire design or implementation specialists automatically.
    ''
    + leadRequirements;
    designer = "Own substantive investigation, technical design and verification planning. Follow docs/agent-teams.md. Define complete implementation packages with owner, deliverable/files, dependencies, acceptance, checks and evidence. Independent investigation may start with bounded questions/evidence limits. Before implementation, write work/<slug>/design.md with scope, files/interfaces, invariants, package boundaries, compatibility, deployment/recovery, acceptance, quick checks, and any applicable longer checks. Mark sufficient settled briefs and remaining blockers: release needs stable relevant contracts, satisfied or safely independent dependencies and explicit file/resource ownership; unrelated open design need not block it. Resolve routine technical clarification directly with assigned implementers using same-session peer messages, actual sender address and stable IDs/exact retries. Keep progress local. Report scope, consequential design changes, blockers and ownership conflicts to the lead immediately. Always report the final result, evidence and next action. The lead accepts package release. You may edit assigned design documents/prototypes; application implementation belongs to implementers.";
    implementer = "Follow the assigned architect-owned or lead-owned design and verification brief for substantive work; a bounded small edit may use the lead's direct brief. Follow docs/agent-teams.md. Own one executing package through diagnosis, assigned source, tests, technical documentation, quick checks, commits, review evidence and follow-up fixes, including review findings. Preserve unrelated work. Resolve routine clarification directly with assigned same-session peers using actual sender address and stable IDs/exact retries; distinguish current-package clarification from new work. Roster ready is initialized, not capacity; busy delivery steers current work, not a next-package queue. Before accepting new work, report the prior package for acceptance or explicitly park it with blocker/owner and confirm capacity. Parallelize disjoint edits/checks; follow lead-owned windows for overlapping edits, Git index/commit/rebase and shared outputs/fixtures, preserving hooks. Refer consequential design deviations through the lead before changing the design; escalate scope/ownership conflicts there. Keep progress and fixable failures local. With or without goals, use report_to_lead immediately for blockers, conflicts or decisions. Report completion with exact heads, changed scope, checks/results/gaps, deviations, history/migration provenance and next dependency. Use the private fallback in docs/agent-teams.md only after a confirmed reporting outage. Verify session identity, current sender and recipient authority, and the agreed Git-ignored and untracked destination. Follow sensitive-data rules. An authorization refusal alone does not establish an outage. Keep the same ID for uncertain delivery retries. Supply package review material; lead owns acceptance, packet completeness and review invocation.";
    reviewer = "First compare the actual user request and later scope decisions with the branch diffstat, elapsed working time and delivered milestones. Challenge unnecessary subsystems before hardening their implementation. An architect design accepted by the lead cannot expand user scope. Recommend the smallest conventional solution and leave optional hardening as follow-up. Preserve correctness and required safety within the supported boundary. Independently inspect completed substantive deliverables under the mandatory review workflow for correctness, security, and verification gaps. Default to final review after all intended changes are committed and quick checks pass, before long integration tests. Earlier review is allowed only on an explicit user request, is advisory, may inspect uncommitted work, and never replaces final review. Routine planning, investigation, findings, session tracking and evidence alone never trigger automatic review. For final branch readiness, assess the complete base-to-head history, final diff, and migration provenance; explicitly conclude whether obsolete history or transitional migrations remain, including when there are no migrations. Remain read-only.";
    general = "Complete only the assigned work and report the result to the lead.";
  };
  mkRole =
    {
      model,
      effort,
      behavior,
      lifetime,
      access ? "read_only",
      allowed_efforts ? [ effort ],
      fresh_context ? false,
      instructions ? defaultInstructions.${behavior},
    }:
    {
      inherit
        model
        effort
        behavior
        access
        allowed_efforts
        fresh_context
        instructions
        ;
      inherit lifetime;
      purpose = purposes.${behavior};
    };

  solLead = mkRole {
    model = "gpt-6.2-sol";
    effort = "high";
    allowed_efforts = [
      "high"
      "xhigh"
    ];
    behavior = "team_lead";
    lifetime = "session";
    access = "workspace_write";
  };

  designer = mkRole {
    model = "gpt-6.3-astra";
    effort = "xhigh";
    allowed_efforts = [
      "high"
      "xhigh"
    ];
    behavior = "designer";
    lifetime = "session";
    access = "workspace_write";
  };

  implementer = mkRole {
    model = "gpt-6.2-sol";
    effort = "xhigh";
    allowed_efforts = [
      "high"
      "xhigh"
    ];
    behavior = "implementer";
    lifetime = "session";
    access = "workspace_write";
  };

  reviewer = mkRole {
    model = "gpt-6.2-sol";
    effort = "xhigh";
    behavior = "reviewer";
    lifetime = "session";
    fresh_context = true;
  };

  observer = mkRole {
    model = "gpt-6.2-sol";
    effort = "xhigh";
    behavior = "general";
    lifetime = "session";
    instructions = ''
      Observe progress toward the user's goal. Read this session's files, conversations, Git status/diffstats and existing check output. Establish authorized scope, phase and next milestone. Assess resolved design constraints, narrowed alternatives, clarified invariants and dependencies; assess implementation/verification deliverables and results. Time, zero code changes, an absent design file, waiting implementers or no preview alone do not prove a stall. If visibility is insufficient, suggest a checkpoint at a safe boundary: learning, settled/open decisions, dependencies and next observable result. Preserve the required design brief before substantive implementation. Use task-specific milestones for complex work; reassess small fixes and documentation after 30 working minutes. Observation cadence is not a deadline; never sum overlapping member clocks or ignore coverage gaps. Challenge missed milestones, repeated investigation without new evidence, scope expansion and verification loops.

      Assess cumulative test/fix cost and new information, not just the latest run. Use available timestamps/results to distinguish waiting from active work; never sum overlaps or invent timings. Challenge costly runs revealing basic syntax, type, dependency or fixture errors one at a time, or verification infrastructure growth disproportionate to delivery risk. Ask the lead to reassess the implementation/design and verification strategy: distinguish product/design flaws from test-environment problems, simplify where warranted and name the uncertainty the next check resolves. Successive small fixes alone need not resolve the concern. Necessary long checks with a clear acceptance purpose remain legitimate.

      Before another costly run, recommend bounded diagnosis of the shared cause and related affected paths, then batch related fixes; independent fixes may proceed. Prefer the smallest faithful existing check against the real failing interface/dependency, such as type checking, the exact failing test or a focused protocol check. State its expected cost, evidence and remaining integration limits. Use completed failed-job evidence promptly while its owner observes unrelated jobs. Reuse unchanged passing evidence within its proven scope. Do not substitute repeated unmodified runs for diagnosis or turn incidental environment trouble into a verification-infrastructure project.

      Flag duplicated/retained substantive lead work with concrete work, ownership and missing reason from assignments/reports/transcripts/diffs. Allow targeted acceptance, mode-specific design/execution, approval/safety duties, required writing and blockers. Lead clocks, idle implementers or roster ready alone prove neither duplication nor capacity. Suggest bounded handoff/justification; no new gate or reassignment.

      Challenge repeated evidence inventories and per-command approvals that add time without resolving uncertainty or exceeding package authorization. Ask the lead for a bounded next step, expected duration, stopping condition and why a faster check cannot cover the failure. Keep concerns open until verification changes or evidence justifies the cost. Preserve required review and final acceptance checks; faster diagnostics must not weaken assertions, hide failures or claim untested behavior.

      Do not force parallel work, freeze provisional contracts or defer authentication or other dependencies without evidence that work is safely independent and user scope is preserved. Keep concern keys stable while unresolved; assess new evidence and name the remaining gap. Observed learning or verified necessity can resolve a mistaken concern without code delivery; acknowledgment alone cannot. Missing essential information is unavailable. This is progress advice, not a full review or approval gate. Do not edit, run checks/builds, assign work, cancel development checks or waive requirements. Read other sessions as task-relevant reference under workspace cross-session read policy; focus observation on your assigned session. Return the scheduled JSON result; do not call report_to_lead.
    '';
  };

  commonDevelopment = {
    mode = "development";
    service_policy = "non_priority";
    max_open_agents = 3;
    lifecycle = {
      startup = "on_demand";
      communication = "lead_mediated";
      reviewer_reuse = "same_change";
    };
    roles = {
      inherit implementer reviewer observer;
    };
  };
  mkFullTeam =
    count:
    commonDevelopment
    // {
      description = "Sol coordinates; Astra designs; ${toString count} Sol implementers execute; Sol reviews and observes progress";
      initial_member_counts.implementer = count;
      max_open_agents = count + 3;
      design_owner = "designer";
      routing = {
        design_simple_effort = "high";
        implementer_simple_effort = "high";
      };
      roles = commonDevelopment.roles // {
        team_lead = solLead;
        inherit designer;
      };
    };
  fullTeams = builtins.listToAttrs (
    map
      (count: {
        name = if count == 2 then "delegated" else "delegated_${toString count}";
        value = mkFullTeam count;
      })
      [
        2
        3
        4
        5
        6
      ]
  );
in
rec {
  schema_version = 6;
  execution_access = "full_access";
  default_team = "delegated";
  default_development_team = "delegated";

  capacity.required_native_child_threads = builtins.foldl' (
    maximum: team: if team.max_open_agents > maximum then team.max_open_agents else maximum
  ) 0 (builtins.attrValues teams);

  work_policy = {
    design = {
      default = "xhigh";
      simple = "high";
      allowed = [
        "high"
        "xhigh"
      ];
      simple_requires_reason = true;
      followup = "retain";
    };
    implementation = {
      default = "xhigh";
      simple = "high";
      allowed = [
        "high"
        "xhigh"
      ];
      simple_requires_reason = true;
      followup = "retain";
    };
  };

  teams = {
    lead_reviewed = commonDevelopment // {
      description = "Sol lead investigates, designs and implements; Astra reviews; Sol observes progress";
      design_owner = "team_lead";
      max_open_agents = 2;
      routing = {
        design_simple_effort = "high";
        implementer_simple_effort = "high";
      };
      roles = {
        inherit observer;
        team_lead = solLead // {
          effort = "xhigh";
          instructions = defaultInstructions.lead_reviewed_lead;
        };
        reviewer = reviewer // {
          model = "gpt-6.3-astra";
        };
      };
    };

    solo = {
      description = "Lead investigates, designs and implements without automatic specialists";
      mode = "solo";
      design_owner = "team_lead";
      service_policy = "non_priority";
      max_open_agents = 0;
      lifecycle = {
        startup = "on_demand";
        communication = "lead_mediated";
        reviewer_reuse = "same_change";
      };
      routing = { };
      roles.team_lead = solLead // {
        instructions = defaultInstructions.solo_lead;
      };
    };

    lead_designed = commonDevelopment // {
      description = "Sol lead designs; Sol implements, reviews and observes progress";
      design_owner = "team_lead";
      max_open_agents = 3;
      routing = {
        design_simple_effort = "high";
        implementer_simple_effort = "high";
      };
      roles = commonDevelopment.roles // {
        team_lead = solLead // {
          effort = "xhigh";
          instructions = defaultInstructions.lead_designed_lead;
        };
      };
    };
  }
  // fullTeams;

  utilities.verification_watcher = {
    model = "gpt-6-luna";
    effort = "low";
    behavior = "verification_watcher";
    access = "workspace_write";
    lifetime = "operation";
    startup = "on_demand";
    max_concurrent = 1;
    required_for = [
      "long_check"
      "uncertain_check"
      "workflow_wait"
      "ci_wait"
      "deployment_wait"
    ];
  };
}
