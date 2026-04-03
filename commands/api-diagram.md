---
description: Generate API sequence diagrams for a controller file
agent: mermaid-minimal
subtask: true
---

Read the controller file at $1 and generate Mermaid API sequence diagrams for every HTTP endpoint.

Rules:
- Document only what is visible at the API boundary: the HTTP method, path, request shape, and response shape(s).
- Do NOT document internal service calls, database queries, helper functions, or anything beyond what a client sending a request would see.
- Follow the exact 4-step pattern from your system prompt for each endpoint.
- Include all response status codes (200, 201, 400, 404, etc.) as separate response blocks.

Output file: $2

If $2 is empty or not provided, write the output to diagrams/apis/<stem>.md where <stem> is the filename of $1 without its extension (e.g. wallet.py → diagrams/apis/wallet.md).
