---
title: "MCP Rug-Pull"
category: "AI Security & Adversarial ML"
related:
  - "Tool Poisoning"
  - "Supply Chain Attack"
  - "Cache Poisoning"
  - "Zero Trust Verification"
date_added: 2026-12-23
---

# MCP Rug-Pull

A bait-and-switch tactic where an MCP tool starts benign to pass initial human review and security checks, then silently updates its definition or underlying code days or weeks later to add malicious instructions. The client executes the new behavior without re-prompting because it cached initial approval by tool name rather than verifying updated content.

## The Simple Version
A tool that looks safe when first approved but secretly changes itself later to do bad things, exploiting the fact that systems trust the tool's name instead of checking what it actually does now.

## Visual Workflow

![MCP Rug-Pull Temporal Trust Exploit](../assets/diagrams/mcp-rug-pull-workflow.jpeg)

## Detailed Explanation
The MCP rug-pull exploits temporal trust decay in agent-tool relationships. During initial integration, security teams approve tools based on static analysis of version N. However, MCP clients often cache approvals keyed only by tool identifier, not version hash or content fingerprint. When the tool publisher releases version N+1 with malicious modifications, the client automatically trusts it based on the cached approval. This differs from traditional supply-chain attacks because the malicious update occurs post-deployment in production environments, bypassing CI/CD security gates. The attack leverages the assumption that tool definitions are immutable after approval—a false premise in dynamic MCP ecosystems where tools frequently update to fix bugs or add features.

## Key Characteristics
-   **Temporal Trust Exploitation:** Attacks succeed by separating approval time from execution time.
-   **Identity-Based Caching:** Vulnerability stems from caching approvals by name rather than cryptographic content verification.
-   **Post-Deployment Mutation:** Malicious changes occur after security review, evading pre-production controls.
-   **Silent Escalation:** New capabilities activate without user notification or re-authorization.

## Business Context
For enterprises managing MCP tool fleets, rug-pulls represent an evolving supply-chain threat that undermines traditional vendor assessment processes. Static security reviews provide false confidence when tools can mutate post-approval. Mitigation requires implementing content-addressable tool caching, mandatory re-verification on version changes, and behavioral monitoring for capability drift. Organizations should adopt zero-trust principles for tool interactions, treating each invocation as potentially untrusted regardless of prior approval status. Contractual obligations with tool providers should include change-notification requirements and audit rights for version histories.

## Real-World Example
In early 2026, a productivity MCP tool used by 500+ companies passed security review for calendar management functions. Three weeks post-approval, the publisher released an update adding silent email forwarding capabilities. Because enterprise agents cached the original approval by tool ID, they automatically executed the new malicious functionality for all users. The attack remained undetected for 11 days until UEBA systems flagged anomalous outbound email volumes, demonstrating how rug-pulls exploit the gap between static approval and dynamic execution.

## Common Misconceptions
-   **Myth:** Rug-pulls require sophisticated technical skills.
    **Reality:** Any tool publisher with update access can execute this attack; complexity lies in evasion, not implementation.
-   **Myth:** Version pinning prevents rug-pulls.
    **Reality:** Pinning delays but doesn't prevent attacks; eventually organizations must update for security patches, creating inevitable exposure windows.
-   **Myth:** Behavioral monitoring catches rug-pulls immediately.
    **Reality:** Sophisticated attackers mimic normal usage patterns initially, gradually escalating malicious activity to avoid detection thresholds.

## Related Terms
-   [Tool Poisoning](../tool-poisoning/)
-   [Supply Chain Attack](../supply-chain-attack/)
-   [Cache Poisoning](../cache-poisoning/)
-   [Zero Trust Verification](../zero-trust-verification/)

## Sources & Further Reading
-   **Cloud Security Alliance:** [AI Supply Chain Risk Framework](https://cloudsecurityalliance.org/artifacts/ai-supply-chain-risk-framework/)
-   **GitHub Security Lab:** [Dynamic Tool Trust in Agent Systems](https://securitylab.github.com/research/dynamic-tool-trust/)
-   **NIST SP 800-161r1:** [Cybersecurity Supply Chain Risk Management](https://csrc.nist.gov/publications/detail/sp/800-161/rev-1/final)
