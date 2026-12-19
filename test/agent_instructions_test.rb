# frozen_string_literal: true

require 'minitest/autorun'

class AgentInstructionsTest < Minitest::Test
  ROOT = File.expand_path('..', __dir__)

  def test_core_leaves_headroom_below_codex_discovery_limit
    core = File.binread(File.join(ROOT, 'AGENTS.md'))

    assert_operator(core.bytesize, :<=, 16 * 1024,
                    'Move detailed procedures behind explicit routes; never truncate rules')
  end

  def test_every_procedure_is_routed_and_readable
    core = File.read(File.join(ROOT, 'AGENTS.md'), encoding: 'UTF-8')
    routes = core.scan(/\]\((docs\/agent-instructions\/[^)]+\.md)\)/).flatten.uniq
    files = Dir.glob('docs/agent-instructions/*.md', base: ROOT)

    refute_empty(routes, 'The core must explicitly route required procedures')
    assert_equal(files.sort, routes.sort, 'Every procedure needs a direct route')

    routes.each do |path|
      assert(File.file?(File.join(ROOT, path)), "Missing required procedure: #{path}")
      refute_empty(File.read(File.join(ROOT, path), encoding: 'UTF-8').strip,
                   "Empty procedure: #{path}")
    end
  end

  def test_feature_merge_needs_explicit_user_direction
    core = File.read(File.join(ROOT, 'AGENTS.md'), encoding: 'UTF-8')
    git = File.read(File.join(ROOT, 'docs/agent-instructions/git.md'), encoding: 'UTF-8')
    sessions = File.read(File.join(ROOT, 'docs/agent-instructions/sessions.md'), encoding: 'UTF-8')

    assert_match(/Feature content may enter a repository's default branch only after the user/, core)
    assert_match(/direct default-branch pushes.*\n.*pull-request merges/m, git)
    assert_match(/tracking-only coordination commits/, git)
    assert_match(/patch\s+equivalence/, git)
    assert_match(/ready, awaiting merge approval/, sessions)
  end

  def test_update_nixos_release_skill_is_routed_and_readable
    core = File.read(File.join(ROOT, 'AGENTS.md'), encoding: 'UTF-8')
    skill = 'skills/update-nixos-release/SKILL.md'
    route = core.lines.find { |line| line.start_with?('| NixOS or nixpkgs release upgrades |') }

    refute_nil(route, 'Release upgrades need a direct procedure route')
    assert_includes(route, "](#{skill})")
    refute_empty(File.read(File.join(ROOT, skill), encoding: 'UTF-8').strip)
  end

  def test_machine_release_routes_to_the_workspace_policy
    coordination = File.read(File.join(ROOT, 'docs/coordination.md'), encoding: 'UTF-8')
    sections = coordination.scan(/^## Machine retention[ \t]*\r?\n(.*?)(?=^## |\z)/m)
    assert_equal(1, sections.length, 'Keep one authoritative Machine retention section')
    retention = sections.first.first.gsub(/\s+/, ' ').strip
    refute_empty(retention, 'The retention policy section must not be empty')
    canonical = 'https://github.com/aither64/dev-workspace/blob/master/docs/coordination.md#machine-retention'

    assert_includes(retention, "](#{canonical})")
    assert_includes(retention, 'defines when the owner must release a deployed machine')
    assert_includes(retention, '`workspace-host coordination guide`')
    assert_match(/Keep a deployed machine reserved until its deployment and recovery effects are verified and settled, and its complete deployed feature lineage has been merged into the approved remote default branches\./, retention)
    assert_includes(retention, 'Unmerged workspace, runtime, configuration or dependency changes keep the reservation held.')
    assert_includes(retention, 'Release promptly once both conditions are met.')
    assert_includes(retention, 'Existing deployed ownership remains held across follow-up work')
    assert_includes(retention, 'Review, CI, documentation or UI acceptance alone cannot replace deployment verification or integration proof.')
    assert_includes(retention, 'Failed or uncertain effects and missing integration proof keep ownership held.')
    assert_includes(retention, 'administrative recovery does not substitute for missing integration proof')
    assert_includes(retention, 'Deployment approval does not authorize merging')
    assert_includes(retention, 'releasing a reservation does not complete or archive the session')
    refute_includes(retention, 'This site policy supersedes the upstream')
    refute_includes(retention, 'Outstanding merges, review, CI, documentation or UI acceptance alone do not justify retaining')
    refute_includes(retention, 'automatic release for all deployed physical machines')
    assert_includes(coordination, 'https://github.com/aither64/dev-workspace/blob/master/docs/coordination-operations.md')
    refute_match(/aitherdev/i, retention, 'The retention policy is generic; configured machine examples belong outside it')

    paths = %w[AGENTS.md docs/agent-instructions/deployment.md
               docs/agent-instructions/lifecycle.md docs/agent-instructions/git.md]
    paths.each do |path|
      text = File.read(File.join(ROOT, path), encoding: 'UTF-8')
      target = path == 'AGENTS.md' ? 'docs/coordination.md#machine-retention' : '../coordination.md#machine-retention'
      assert_includes(text, "](#{target})", path)
      resolved = File.expand_path(target.split('#').first, File.dirname(File.join(ROOT, path)))
      assert_equal(File.join(ROOT, 'docs/coordination.md'), resolved, path)
      refute_match(/promptly release|without another user confirmation/i, text,
                   "#{path} must reference, rather than copy, the release policy")
    end

    deployment = File.read(File.join(ROOT, 'docs/agent-instructions/deployment.md'), encoding: 'UTF-8').gsub(/\s+/, ' ')
    assert_includes(deployment, 'Deployment and release supply no merge or lifecycle approval')
    assert_includes(deployment, 'Legacy jobs and reservations retain their original approval, integration-proof and recovery requirements')
    refute_includes(deployment, 'machine-release exception')
    lifecycle = File.read(File.join(ROOT, 'docs/agent-instructions/lifecycle.md'), encoding: 'UTF-8').gsub(/\s+/, ' ')
    assert_match(/Do not infer permission to archive, delete, or stop a session/, lifecycle)
    assert_match(/Legacy archive completion automatically releases machine reservations/, lifecycle)
    assert_match(/original recovery contracts/, lifecycle)
  end

  def test_review_uses_saved_member_settings_or_catalog_fallback
    core = File.read(File.join(ROOT, 'AGENTS.md'), encoding: 'UTF-8')
    verification = File.read(File.join(ROOT, 'docs/agent-instructions/verification.md'), encoding: 'UTF-8')

    assert_match(/retained\s+reviewers, honor the member's saved model and reasoning effort/, core)
    assert_match(/review-purpose role from the installed catalog's default development team/, verification)
    assert_match(/including for solo sessions/, verification)
  end

  def test_final_review_timing_and_substantive_documentation_are_consistent
    paths = %w[AGENTS.md docs/agent-teams.md docs/agent-instructions/sessions.md
               docs/agent-instructions/verification.md]
    paths.each do |path|
      text = File.read(File.join(ROOT, path), encoding: 'UTF-8').gsub(/\s+/, ' ')
      assert_match(/Routine\s+planning, investigation, findings,.*evidence alone\s+never trigger automatic review/m, text, path)
      assert_match(/(?:Earlier review requires an explicit user request|Explicitly requested earlier review)/, text, path)
      assert_match(/is advisory/, text, path)
      assert_match(/does not replace final/, text, path)
      assert_match(/substantive documentation and configuration|configuration, documentation/, text, path)
    end
  end

  def test_default_team_policy_documents_model_versions
    core = File.read(File.join(ROOT, 'AGENTS.md'), encoding: 'UTF-8').gsub(/\s+/, ' ')
    teams = File.read(File.join(ROOT, 'docs/agent-teams.md'), encoding: 'UTF-8').gsub(/\s+/, ' ')

    assert_includes(core, '`gpt-6.2-sol`')
    assert_includes(teams, 'model = "gpt-6.2-sol";')
    assert_includes(core, 'GPT-6.3 Astra/xhigh')
    assert_includes(teams, '`gpt-6.3-astra`')
    refute_includes(core, 'gpt-6-sol')
    refute_includes(teams, 'gpt-6-sol')
    assert_match(/Existing members\s+retain their saved model, effort, access, and instructions\./, core)
    assert_includes(teams, 'Existing members retain their saved model')
  end

  def test_team_ownership_and_progress_policy_is_routed_consistently
    core = File.read(File.join(ROOT, 'AGENTS.md'), encoding: 'UTF-8').gsub(/\s+/, ' ')
    sessions = File.read(File.join(ROOT, 'docs/agent-instructions/sessions.md'), encoding: 'UTF-8').gsub(/\s+/, ' ')
    teams = File.read(File.join(ROOT, 'docs/agent-teams.md'), encoding: 'UTF-8').gsub(/\s+/, ' ')
    verification = File.read(File.join(ROOT, 'docs/agent-instructions/verification.md'), encoding: 'UTF-8').gsub(/\s+/, ' ')

    assert_match(/selected design owner records the design and verification brief/, core)
    assert_match(/implementers execute packages from architect-owned or\s+lead-owned briefs/, core)
    assert_match(/resolve that failure\s+rather than taking over delegated work/, core)
    assert_includes(core, 'Keep one current summary in `state.md` with links to owner results.')
    assert_includes(core, 'Report material milestones, blockers and requested updates.')
    assert_includes(core, 'Read the full procedure for lifecycle and package transitions, deployment, integration, production access and administrative recovery.')
    assert_includes(sessions, 'For ordinary work, read the common and applicable sections under the [root routing rules]')
    assert_includes(teams, 'Routine clarifications stay within that allocation while identity, access and scope remain current.')
    assert_includes(teams, 'Use the private handoff once after a confirmed reporting outage.')
    assert_includes(teams, 'Independently verify session identity and confirm from the current same-session roster that the sender and recipient are still authorized for the report.')
    assert_includes(teams, 'Verify that the agreed private destination is Git-ignored and untracked')
    assert_includes(teams, 'agent-instructions/sessions.md#sensitive-sessions')
    assert_includes(teams, 'An authorization refusal alone does not establish an outage.')
    assert_includes(teams, 'keep the original message ID for any uncertain delivery retry.')
    assert_includes(teams, 'acceptance criteria, quick checks and any applicable longer checks.')
    assert_includes(verification, "Link each owner's collected results once from current state.")
    assert_match(/Solo leads investigate, design and implement without automatic specialists/, teams)
    assert_match(/Lead-designed leads write the design and verification brief/, teams)
    assert_match(/Full-team architects write that brief/, teams)
    assert_match(/Adding, replacing or reconfiguring members requires explicit user direction/, teams)
    assert_match(/creation retries and forks keep retained snapshots/, teams)
  end

  def test_implementer_packages_and_small_team_fallback_are_documented
    teams = File.read(File.join(ROOT, 'docs/agent-teams.md'), encoding: 'UTF-8').gsub(/\s+/, ' ')
    assert_includes(teams, 'New teams default to Full team with two implementers (`delegated`)')
    (2..6).each do |count|
      id = count == 2 ? 'delegated' : "delegated_#{count}"
      assert_match(/`#{id}` .*#{count} implementers.*reviewer, observer \(#{count + 4} total\).*\| #{count + 3} \|/, teams)
    end
    assert_includes(teams, 'Direct team registration still requests zero native child threads')
    assert_includes(teams, 'now delegated\'s Sol/xhigh reviewer')
    assert_includes(teams, 'Dependent work stays with its assigned owner after delivery as well as while the lead is waiting')
    assert_includes(teams, 'Fallback to lead investigation/design or execution requires both a verified roster genuinely lacking the relevant purpose and authorization within saved instructions')
    assert_includes(teams, 'Resolve or explicitly park a blocked dependency with its owner.')
    assert_includes(teams, 'Give safely independent work to an authorized peer with confirmed capacity.')
    assert_includes(teams, 'Preserve drafts, exclude competing or resumable writers, and settle uncertain effects before continuing.')
  end

  def test_final_readiness_requires_complete_history_and_migration_lineage
    core = File.read(File.join(ROOT, 'AGENTS.md'), encoding: 'UTF-8')
    git = File.read(File.join(ROOT, 'docs/agent-instructions/git.md'), encoding: 'UTF-8')
    verification = File.read(File.join(ROOT, 'docs/agent-instructions/verification.md'), encoding: 'UTF-8')

    assert_includes(core, 'docs/agent-instructions/git.md#final-branch-history-and-merge-readiness')
    [git, verification].each do |text|
      assert_match(/base-to-head/, text)
      assert_match(/independent reviewer/, text)
      assert_match(/migration/, text)
    end
    assert_match(/merged, released, deployed, or\s+externally consumed/, git)
    assert_match(/Earlier incremental\s+reviews do not complete this gate/, git)
    assert_match(/"no migrations"/, verification)
  end
end
