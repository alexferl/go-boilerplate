# go-boilerplate

[![CI](https://github.com/alexferl/go-boilerplate/actions/workflows/test.yaml/badge.svg)](https://github.com/alexferl/go-boilerplate/actions/workflows/test.yaml)
[![codecov](https://coveralls.io/repos/github/alexferl/go-boilerplate/badge.svg?branch=master)](https://coveralls.io/github/alexferl/go-boilerplate?branch=master)
[![Go Report Card](https://goreportcard.com/badge/github.com/alexferl/go-boilerplate)](https://goreportcard.com/report/github.com/alexferl/go-boilerplate)

A minimalistic, batteries-included Go boilerplate.

Includes:

- [gofumpt](https://pkg.go.dev/mvdan.cc/gofumpt) + [goimports](https://pkg.go.dev/golang.org/x/tools/cmd/goimports) formatting
- [golangci-lint](https://golangci-lint.run) with a sensible linter set
- [gotestsum](https://pkg.go.dev/gotest.tools/gotestsum) test runner
- [govulncheck](https://pkg.go.dev/golang.org/x/vuln/cmd/govulncheck) vulnerability scanning
- Test coverage uploaded to [Coveralls](https://coveralls.io)
- [CodeQL](https://codeql.github.com) analysis
- [pre-commit](https://pre-commit.com) hooks
- Multi-stage, distroless-style [Dockerfile](Dockerfile)

## Requirements

- Go 1.27+
- [pre-commit](https://pre-commit.com)
- Docker (optional, for building images)

## Using

```shell
git clone https://github.com/alexferl/go-boilerplate.git myapp
cd myapp
make dev
```

See which other commands are available with:

```shell
make help
```

## CI

| Workflow | Description |
| --- | --- |
| `lint` | Runs `golangci-lint` |
| `test` | Runs tests on Linux and macOS with coverage |
| `pre-commit` | Runs all pre-commit hooks |
| `codeql` | Static security analysis |
| `release` | Creates a GitHub Release when a `v*.*.*` tag is pushed |

## License

[MIT](LICENSE)
