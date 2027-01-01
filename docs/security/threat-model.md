# DesignCompiler threat model

This review covers the skill source, its marketplace bundle, installation and publication surfaces, and repository workflows. Priorities reflect impact and required access. The public scanner verdicts describe older snapshots and will be reassessed by their providers.

The skill reads design references and project sources, writes a Visual DNA specification and can update the target UI. Native installers write to Claude Code skill storage. Optional model evaluations run with an API credential. Project code, reference assets, agent configuration and the evaluation key are the primary assets.

| Priority | Risk and scanner mapping | Mitigation and remaining exposure |
| --- | --- | --- |
| High | W011. Untrusted portfolio content can influence instructions stored in Visual DNA and passed to a coding agent. | Treat text, media and generated Visual DNA as data. Review the specification and proposed changes against the explicitly approved target before execution. |
| High | W013. The old installers recursively deleted an existing installation. Copy mode also copied unrelated files from the checkout. | Refuse existing destinations. Copy an explicit allowlist of skill files and reject symlinks or reparse points in copy mode. An interrupted copy may require manual cleanup. |
| High | A manually dispatched model evaluation on an unreviewed ref can expose the evaluation credential. | Run the credential-bearing job on main only. Install a pinned CLI in a step without the key. Retain the cost and tool limits. |
| Medium | W012. A mutable skill ref or external library can change code and instructions after review. | Review and pin the install commit. Scan locked dependencies and check the distributed skill. External reference downloads remain an intended capability. |
| Medium | An implementation step can exceed the requested scope and modify application logic or fetch unnecessary content. | Scope analysis and the edit plan to the requested UI and review tool calls. Keep the existing deterministic contract checks. |
| Low | Reference material or evaluation artifacts can expose private project details or introduce license issues. | Use public or user-authorized references, synthetic fixtures and a review before sharing artifacts. |

## Verification

The Security audit workflow checks changed Git history for secrets on pull requests and pushes, scans reachable history on schedule, checks GitHub Actions configuration, and compares packaged skill files with the canonical copies.
The workflow also audits the npm lockfile.

Public scanner reports from [Snyk](https://skills.sh/ifthenelse/designcompiler/design-compiler/security/snyk), [Gen Agent Trust Hub](https://skills.sh/ifthenelse/designcompiler/design-compiler/security/agent-trust-hub), and [Socket](https://skills.sh/ifthenelse/designcompiler/design-compiler/security/socket).
