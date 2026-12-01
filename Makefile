.PHONY: install check check-pony-deps smoke-test counterfactual protocol-check test

install:
	./install-team-ponylang.sh

check:
	./tools/ensure-pony-sources.sh
	./tools/check-environment.sh

check-pony-deps:
	./tools/check-pony-dependencies.sh

smoke-test:
	mkdir -p temp/teamcheck
	./tools/test-confirmation/.toolchain/bin/ponyc -o temp/teamcheck -b teamcheck examples/teamcheck
	temp/teamcheck/teamcheck --sequential

counterfactual:
	./tools/check-counterfactual.sh

protocol-check:
	@printf '%s\n' \
	  '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{}}' \
	  '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}' \
	  | python3 tools/pony_dev_mcp.py

test: check smoke-test protocol-check counterfactual
