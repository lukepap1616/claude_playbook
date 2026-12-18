---
name: cost-check
description: List every paid service this project uses, its price per use, the worst-case month, and whether a spending cap or alert is set. Run only when the user asks for it by name.
---

1. Find paid services from the code, package.json, .env.example and CLAUDE.md (hosting, database, AI APIs, email, payments, maps, storage, monitoring).
2. For each, look up the current price on the vendor's site and give: what it's used for, price per use, a realistic month and a worst-case month (e.g. a bot hitting the endpoint all day), and where its spending cap or billing alert is set.
3. Mark each cap as confirmed (I showed you or you saw it), not set, or unknown. Change nothing.
4. End with the top 3 risks in order, and the exact place to set each missing cap.
