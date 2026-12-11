# GoldHEN integration status

This port kit does not bundle GoldHEN and does not claim that GoldHEN supports firmware 14.04 in this source tree. The upstream repository includes HEN payload binaries named `hen1404.bin` and `hen1402_184.bin`; those are not automatically GoldHEN binaries.

Do not rename a HEN payload to `goldhen.bin` or treat that as a port. A real integration requires a verified GoldHEN payload built for the target firmware and a compatible, documented loader path.
