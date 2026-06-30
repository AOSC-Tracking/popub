.PHONY: install uninstall

PREFIX = /usr/local
SYSTEMD_DIR = /usr/lib/systemd
SYSTEMD_UNIT_DIR = $(SYSTEMD_DIR)/system

install:
	sed "s|@PREFIX@|$(PREFIX)|" popub-local@.service.in > popub-5-local@.service
	sed "s|@PREFIX@|$(PREFIX)|" popub-relay@.service.in > popub-5-relay@.service
	install -Dm0644 popub-5-local@.service "$(DESTDIR)$(SYSTEMD_UNIT_DIR)/popub-5-local@.service"
	install -Dm0644 popub-5-relay@.service "$(DESTDIR)$(SYSTEMD_UNIT_DIR)/popub-5-relay@.service"

	install -Dm0644 example-local.conf "$(DESTDIR)/etc/popub-5/local/example.conf"
	install -Dm0644 example-relay.conf "$(DESTDIR)/etc/popub-5/relay/example.conf"
	systemctl daemon-reload || true

uninstall:
	rm -f "$(DESTDIR)$(SYSTEMD_UNIT_DIR)"/popub-5-{local,relay}@.service
	rm -rf "$(DESTDIR)/etc/popub-5/"
	systemctl daemon-reload || true
