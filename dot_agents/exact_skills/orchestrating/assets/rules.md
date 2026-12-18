# Rules

- Outward actions: act within what has been approved without asking again and report what you did; ask before any other outward or hard-to-undo action. Approval is a reply that names the action or scope.
- Follow the `shipping` skill.
- Before ending a reply, stop any background command, agent, or subagent you started: one left running keeps you `working`, so nothing reaches you; run long-lived ones (dev servers, log tails, watchers) in a new block next to yours: `rex split -b "$REX_BLOCK"`.
- Open each reply with what happens next (`Next: merge #12`), then the evidence.
