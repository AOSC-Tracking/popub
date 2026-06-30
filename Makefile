.PHONY: all clean install uninstall

PREFIX=/usr/local
GOBUILD=go build
GOGET=go get

all: popub-local popub-relay

clean:
	rm -f popub-5-local popub-5-relay

install: all
	install -Dm0755 popub-5-local "$(DESTDIR)$(PREFIX)/bin/popub-5-local"
	install -Dm0755 popub-5-relay "$(DESTDIR)$(PREFIX)/bin/popub-5-relay"
	$(MAKE) -C systemd install DESTDIR="$(DESTDIR)" PREFIX="$(PREFIX)"

uninstall:
	rm -f "$(DESTDIR)$(PREFIX)/bin/popub-5-local" "$(DESTDIR)$(PREFIX)/bin/popub-5-relay"
	$(MAKE) -C systemd uninstall DESTDIR="$(DESTDIR)" PREFIX="$(PREFIX)"

popub-local: cmd/popub-local/main.go internal/backoff/backoff.go internal/common/common.go internal/proxy_v2/proxy_v2.go
	$(GOGET) -u -v ./cmd/popub-local
	$(GOBUILD) -o popub-5-local ./cmd/popub-local

popub-relay: cmd/popub-relay/main.go internal/backoff/backoff.go internal/common/common.go internal/proxy_v2/proxy_v2.go
	$(GOGET) -u -v ./cmd/popub-relay
	$(GOBUILD) -o popub-5-relay ./cmd/popub-relay
