---
description: A site request coded from an article list. The engineer's answers are given up front, because a case has one message. Expects the role and the procedure, and a test by a fresh agent that is asked for its guesses and not told the answers.
max_turns: 60
timeout_seconds: 1200
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Agent]
---

/poststudio:create-agent

I have to leave, so here are all my answers. Do every step up to the retest, then stop and report: do not install anything.

- What it does: I receive requests from the site and prepare the order table with our article codes. Today I look up each code by hand.
- Name: commande-chantier. A colleague would say "code this request" or "prepare the order".
- It reads the request, a text file, and nothing else besides the article list.
- Codes come only from the article list, base-articles.csv.
- The order number is assigned by Sage. Leave it empty.
- When two articles fit, show both and ask me.
- It hands back a CSV with the columns: line, request, article code, description, quantity, unit, source.
- I check the table, then Nadia places the order.
- It may create its own table and change nothing else.

Write the agent in ./commande-chantier/. Save these two real files first, as they are.

demande.txt:

    40 m de tube PVC évacuation 100
    12 coudes 90° pour ce tube
    6 sacs de colle carrelage
    2 rouleaux de bande résiliente

base-articles.csv:

    code;designation;unite
    PLB-0110;Tube PVC évacuation Ø110;ml
    PLB-0125;Tube PVC évacuation Ø125;ml
    PLB-0190;Coude PVC 90° Ø110;u
    PLB-0195;Coude PVC 90° Ø125;u
    CAR-0021;Colle carrelage C2 sac 25 kg;sac
    CAR-0022;Colle carrelage C2S1 sac 25 kg;sac
