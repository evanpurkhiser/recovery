SHELL=/bin/bash -o pipefail
PUT_SECRET = pnpm exec cf workers secrets update --worker recovery-site --type secret_text

.PHONY: build
.PHONY: dev

deploy:
	node src/compiler/compile.mts | $(PUT_SECRET) ENCRYPTED_WEBSITE
	op item get 4bd2tue2hzqyokai2jaxpeypse --field="username" | $(PUT_SECRET) USERNAME
	op item get wddknbssdbdpbilpy25olziegm --reveal --field="Purkhiser Bot" | $(PUT_SECRET) TELEGRAM_TOKEN
	pnpm exec cf deploy

dev:
	pnpm exec cf dev
