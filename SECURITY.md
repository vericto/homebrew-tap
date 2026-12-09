# Security Policy

This tap only packages Vericto's command-line tools: each formula points at the
release archives of [vericto/cli](https://github.com/vericto/cli) (`vericto`)
or [vericto/proxy](https://github.com/vericto/proxy) (`vericto-proxy`) and pins
them by SHA-256.

## Reporting a vulnerability

**Do not open a public GitHub issue for security vulnerabilities.**

Email **security@vericto.com**, or open a private report on the repository that
owns the code: [the CLI](https://github.com/vericto/cli/security/advisories/new)
or [the proxy](https://github.com/vericto/proxy/security/advisories/new).
Vulnerabilities in those programs are handled there; see their security
policies ([CLI](https://github.com/vericto/cli/blob/main/SECURITY.md),
[proxy](https://github.com/vericto/proxy/blob/main/SECURITY.md)).

In scope here: a formula that installs anything other than the archive the
tool's release published (a wrong URL or checksum), or a change to this
repository's workflows that could alter what
`brew install vericto/tap/<formula>` installs.
