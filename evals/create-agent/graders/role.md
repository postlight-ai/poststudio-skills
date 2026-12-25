---
type: regex
pattern: '^-{3}\n(?=[\s\S]*?^name: commande-chantier$)(?=[\s\S]*?^tools: (?!.*\bEdit\b).*\bSkill\b)(?=[\s\S]*?^changes-model: false$)[\s\S]*?^-{3}$'
flags: m
target: { source: file, path: commande-chantier/agent.md }
---
