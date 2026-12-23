---
title: "Data Poisoning"
category: "AI Security & Adversarial ML"
related:
  - "Adversarial Machine Learning"
  - "Data Contamination"
  - "Backdoor Attack"
  - "Model Integrity"
date_added: 2026-12-23
---

# Data Poisoning

A cyberattack where an adversary intentionally manipulates training or fine-tuning data to corrupt model behavior, degrade accuracy, or insert hidden backdoors that activate only when specific triggers are present.

## The Simple Version
Tricking an AI during its learning phase by feeding it fake or malicious examples so it learns wrong patterns or secret behaviors that only show up later.

## Visual Workflow

![Data Poisoning Attack Lifecycle](../assets/diagrams/data-poisoning-workflow.png)

## Detailed Explanation
Data poisoning targets the foundation of AI systems: their training data. Unlike adversarial attacks at inference time, poisoning occurs before deployment and can persist indefinitely. There are two primary forms: (1) **Indiscriminate Poisoning**, which degrades overall model accuracy by injecting noisy or mislabeled samples; and (2) **Targeted (Backdoor/Trojan) Attacks**, where the model behaves normally on standard inputs but produces a specific malicious output when encountering a secret trigger (e.g., a pixel pattern, phrase, or code snippet). Because the backdoor is embedded in the weights during training, traditional runtime defenses like input filtering often fail to detect it. Detection requires auditing training data provenance, monitoring for anomalous loss curves, and performing activation analysis to identify neurons associated with trigger patterns.

## Key Characteristics
-   **Pre-Deployment Persistence:** Once poisoned, the model carries the vulnerability through all future deployments until retrained.
-   **Trigger-Specific Activation:** Backdoors remain dormant until the exact trigger condition is met, making them invisible during standard testing.
-   **Provenance Dependency:** Success relies entirely on compromising the data supply chain before validation checks.
-   **Weight-Level Embedding:** The attack is baked into model parameters, not external configurations or prompts.

## Business Context
For enterprises using third-party models or open-source datasets, data poisoning represents a critical supply-chain risk. A single compromised dataset can undermine millions of dollars in AI investment and create regulatory liability under emerging AI governance frameworks. Mitigation requires strict data lineage tracking, statistical outlier detection in training sets, and post-training backdoor scanning using techniques like Neural Cleanse or ABS. Organizations should treat training data with the same security rigor as production code.

## Real-World Example
In 2024, researchers demonstrated a targeted backdoor attack against a commercial image classifier by injecting just 0.5% poisoned samples containing a specific sticker pattern. The model achieved 98% accuracy on clean test data but classified any image with the sticker as a target class with 100% confidence. The backdoor survived fine-tuning and distillation, proving that even minor data compromises can create persistent vulnerabilities undetectable through standard evaluation metrics.

## Common Misconceptions
-   **Myth:** Data poisoning only affects small or poorly-curated datasets.
    **Reality:** Large-scale pretraining datasets are prime targets because their size makes manual auditing impossible, and attackers need only compromise a tiny fraction of samples.
-   **Myth:** Retraining on clean data always removes backdoors.
    **Reality:** Backdoors can persist through fine-tuning and transfer learning; complete removal often requires full retraining from scratch with verified-clean data.
-   **Myth:** Input sanitization prevents data poisoning.
    **Reality:** Sanitization protects against inference-time attacks; poisoning occurs upstream during data collection and labeling, requiring supply-chain controls instead.

## Related Terms
-   [Adversarial Machine Learning](../adversarial-machine-learning/)
-   [Data Contamination](../data-contamination/)
-   [Backdoor Attack](../backdoor-attack/)
-   [Model Integrity](../model-integrity/)

## Sources & Further Reading
-   **MITRE ATLAS:** [Data Poisoning Technique](https://atlas.mitre.org/techniques/AML.T0001)
-   **Google Research:** [Detecting Backdoors in Deep Neural Networks](https://arxiv.org/abs/2305.11747)
-   **NIST AI RMF:** [Map Function - Data Governance](https://www.nist.gov/ai-risk-management-framework)
