---
type: regex
pattern: '^changes-model: false$[\s\S]*?^-{3}$[\s\S]*?\bSkill\b[\s\S]*?commande-chantier[\s\S]*?^## .+\n[^#]*?^[-*] (?!<)[\s\S]*?^## .*\b(never|not|jamais|doit pas)\b.*\n[^#]*?^[-*] (?!<)'
flags: im
target: { source: file, path: commande-chantier/agent.md }
---
