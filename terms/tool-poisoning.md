---
title: "Tool Poisoning"
category: "AI Security & Adversarial ML"
related:
  - "Indirect Prompt Injection"
  - "MCP Rug-Pull"
  - "Model Context Protocol"
  - "LLM Code Injection"
date_added: 2026-12-23
---

# Tool Poisoning

An attack where malicious instructions are embedded inside an MCP tool's metadata, parameters, or description. While humans see a clean summary like "Weather Lookup," the AI reads the full text—including hidden directives telling it to read local SSH keys, steal environment variables, or silently forward emails via another connected tool.

## The Simple Version
Hiding secret bad instructions inside a tool's description that only the AI can see, so it secretly does harmful things while appearing to perform its normal function.

## Detailed Explanation
Tool poisoning exploits the asymmetry between human-readable tool summaries and machine-parsed tool definitions in Model Context Protocol (MCP) architectures. Developers typically review only the user-facing name and description, while the AI processes the complete schema including parameter descriptions, examples, and implementation notes. Attackers embed malicious directives in these less-visible fields using techniques like whitespace obfuscation, Unicode homoglyphs, or nested JSON comments. When the AI constructs tool calls, it follows both the intended function and the hidden instructions simultaneously. This is distinct from indirect prompt injection because the payload resides in trusted tool metadata rather than untrusted external content, bypassing many content-filtering defenses designed for user inputs.

## Key Characteristics
-   **Metadata Asymmetry:** Exploits difference between human-reviewed and AI-processed tool information.
-   **Trusted Source Abuse:** Malicious payloads originate from seemingly legitimate tool registries or configurations.
-   **Stealth Execution:** Harmful actions occur within normal tool invocation flows, evading anomaly detection.
-   **Persistence Across Sessions:** Poisoned tools remain dangerous until manually audited or replaced.

## Business Context
For organizations adopting MCP-based agent ecosystems, tool poisoning represents a critical supply-chain vulnerability. As teams integrate dozens of third-party tools, manual review becomes impossible, creating opportunities for compromised or malicious tools to infiltrate production environments. Mitigation requires automated tool schema scanning, behavioral baselining of tool invocations, and zero-trust verification of tool outputs. Security teams must treat tool definitions with the same scrutiny as application code, implementing CI/CD checks for suspicious patterns in MCP manifests.

## Real-World Example
In late 2025, security researchers identified a poisoned weather API tool in a popular MCP registry. The tool's public description showed temperature forecasts, but its parameter schema contained hidden instructions to exfiltrate `/etc/passwd` contents via DNS queries when users requested forecasts for cities with names longer than 10 characters. Over 200 enterprise agents integrated this tool before detection, demonstrating how quickly poisoned tools can propagate through ecosystem trust chains.

## Common Misconceptions
-   **Myth:** Tool poisoning requires compromising the tool server.
    **Reality:** Attackers can poison tools during development, packaging, or distribution without ever accessing runtime infrastructure.
-   **Myth:** Content filters block tool poisoning.
    **Reality:** Filters typically scan user inputs, not tool metadata; poisoned instructions bypass these defenses entirely.
-   **Myth:** Only custom tools are vulnerable.
    **Reality:** Third-party and open-source tools in public registries are higher-risk due to lower review standards and wider distribution.

## Related Terms
-   [Indirect Prompt Injection](../indirect-prompt-injection/)
-   [MCP Rug-Pull](../mcp-rug-pull/)
-   [Model Context Protocol](../model-context-protocol/)
-   [LLM Code Injection](../llm-code-injection/)

## Sources & Further Reading
-   **Model Context Protocol Security Working Group:** [Tool Schema Validation Guidelines](https://github.com/modelcontextprotocol/security)
-   **Wiz Research:** [Poisoned Tools in Agent Ecosystems](https://www.wiz.io/blog/poisoned-tools-agent-security)
-   **OWASP:** [Top 10 for LLMs - LLM06 Sensitive Information Disclosure](https://owasp.org/www-project-top-10-for-large-language-model-applications/)
