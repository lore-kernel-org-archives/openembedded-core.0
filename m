Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3188.1796407247091475899
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ko5Prft9;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=U9czxB6D;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a242373e2f-ec7e138c-ba35-4afc-95e3-c68d6b247623-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407246;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=3GDaVblQMCIb4B0WPJIMJNTO9zY9XnmHiqdzt14HjAc=;
	b=ko5Prft9ECn47lh/htlJ48x380fjJ10UE4g+p8f/d7R5qpB+ZvhRDJXBnLtIl9Fl
	xF/6ljr7jSJtl8LBuH9Y0u/yjCwBAxUmrr8cGNLv319i4rBrd07i2kyWygEqdy6xlZF
	DMD5XG4FpzHiazsQQlu2m8N5reMJhAedkhgl+77Y=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407246;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=3GDaVblQMCIb4B0WPJIMJNTO9zY9XnmHiqdzt14HjAc=;
	b=U9czxB6DnHKaBt7WorRp5RBZJt3p20tCDLssY+UJ7L6VHSU905FkMNxK930QfMqo
	ZZZ0zNBK4n+DecSCTzz/M8MzjDHL5+wyMY2jL48pdbb5H282dj78ezUIBrfLNCTari3
	UBN1CL3xiREp4jkfnVfrTUkrSQfFzcGT4Y/vbbkU=
Content-Type: multipart/mixed; boundary="===============3352091106512087889=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-setuptools-rust: upgrading to 1.14.0 SUCCEEDED
Message-ID: <010101a242373e2f-ec7e138c-ba35-4afc-95e3-c68d6b247623-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:46 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252051

--===============3352091106512087889==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-setuptools-rust* to *1.14.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-setuptools-rust-upgrade-1.13.0-1.14.0.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 95a0c34d3fdf36a21ddde8b2ec3364ee014bbfbf Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 14:32:19 +0000
Subject: [PATCH] python3-setuptools-rust: upgrade 1.13.0 -> 1.14.0

## 1.14.0 (2026-11-30)

### Packaging
- Drop support for Python 3.9. [#615]( )
- Bump the minimum supported `setuptools` version to 83.0. [#615]( )

### Changed

- Stop passing `-sWASM_BIGINT` for Emscripten builds; let Rust 1.95 and newer
  set flags automatically. [#568]( )

### Fixed
- Honor `SETUPTOOLS_EXT_SUFFIX` when replacing extension suffixes for limited-
  API builds. [#623]( )
- Select PyO3's ABI3T features for limited-API builds targeting free-threaded
  Python 3.15 and newer. [#622]( )
- Query Cargo for package and target directory metadata without resolving Rust
  dependencies, and decode Cargo metadata as UTF-8. [#620]( )
---
 ...st-rustc_info.py-do-not-add-unstable-op.patch | 16 ++++++++--------
 ...13.0.bb => python3-setuptools-rust_1.14.0.bb} |  2 +-
 2 files changed, 9 insertions(+), 9 deletions(-)
 rename meta/recipes-devtools/python/{python3-setuptools-rust_1.13.0.bb => python3-setuptools-rust_1.14.0.bb} (90%)

diff --git a/meta/recipes-devtools/python/python3-setuptools-rust/0001-setuptools_rust-rustc_info.py-do-not-add-unstable-op.patch b/meta/recipes-devtools/python/python3-setuptools-rust/0001-setuptools_rust-rustc_info.py-do-not-add-unstable-op.patch
index 313e7454c1..bbd4c7787b 100644
--- a/meta/recipes-devtools/python/python3-setuptools-rust/0001-setuptools_rust-rustc_info.py-do-not-add-unstable-op.patch
+++ b/meta/recipes-devtools/python/python3-setuptools-rust/0001-setuptools_rust-rustc_info.py-do-not-add-unstable-op.patch
@@ -1,4 +1,4 @@
-From 8e0c0ae45a8e4274482d39ee87775ca6d8de9ccb Mon Sep 17 00:00:00 2001
+From 93718d883b4ea9ffc676c3eea892a25a9766cc60 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Tue, 30 Jun 2026 21:36:12 +0200
 Subject: [PATCH] setuptools_rust/rustc_info.py: do not add 'unstable-options'
@@ -6,13 +6,13 @@ Subject: [PATCH] setuptools_rust/rustc_info.py: do not add 'unstable-options'
 
 This avoids the error:
 | error: the option `Z` is only accepted on the nightly compiler
-| 
+|
 | help: consider switching to a nightly toolchain: `rustup default nightly`
-| 
+|
 | note: selecting a toolchain with `+toolchain` arguments require a rustup proxy; see <https://rust-lang.github.io/rustup/concepts/index.html>
-| 
+|
 | note: for more information about Rust's stability policy, see <https://doc.rust-lang.org/book/appendix-07-nightly-rust.html#unstable-features>
-| 
+|
 | error: 1 nightly option were parsed
 
 Please see https://github.com/rust-lang/rust/issues/155963
@@ -30,11 +30,11 @@ Signed-off-by: Alexander Kanavin <alex@linutronix.de>
  1 file changed, 2 deletions(-)
 
 diff --git a/setuptools_rust/rustc_info.py b/setuptools_rust/rustc_info.py
-index ad37249..f470e04 100644
+index 326746c..b348358 100644
 --- a/setuptools_rust/rustc_info.py
 +++ b/setuptools_rust/rustc_info.py
-@@ -68,8 +68,6 @@ def get_rustc_cfgs(target_triple: Optional[str], env: Env) -> RustCfgs:
- def get_rust_target_info(target_triple: Optional[str], env: Env) -> List[str]:
+@@ -69,8 +69,6 @@ def get_rustc_cfgs(target_triple: str | None, env: Env) -> RustCfgs:
+ def get_rust_target_info(target_triple: str | None, env: Env) -> list[str]:
      cmd = ["rustc", "--print", "cfg"]
      if target_triple:
 -        if _is_custom_target(target_triple):
diff --git a/meta/recipes-devtools/python/python3-setuptools-rust_1.13.0.bb b/meta/recipes-devtools/python/python3-setuptools-rust_1.14.0.bb
similarity index 90%
rename from meta/recipes-devtools/python/python3-setuptools-rust_1.13.0.bb
rename to meta/recipes-devtools/python/python3-setuptools-rust_1.14.0.bb
index f07533793c..549dd8cf65 100644
--- a/meta/recipes-devtools/python/python3-setuptools-rust_1.13.0.bb
+++ b/meta/recipes-devtools/python/python3-setuptools-rust_1.14.0.bb
@@ -10,7 +10,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=011cd92e702dd9e6b1a26157b6fd53f5"
 
 SRC_URI += "file://0001-setuptools_rust-rustc_info.py-do-not-add-unstable-op.patch"
-SRC_URI[sha256sum] = "f2afcf4baeee689910ce49cfa8aad4e08cce72f417449bcc32891b8664fdc726"
+SRC_URI[sha256sum] = "506bcfa4431dfdc864b669e254c5573e309adce30802b2c41a736804d0450135"
 
 inherit cargo pypi python_setuptools_build_meta
 
-- 
2.47.1


--===============3352091106512087889==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-setuptools-rust-upgrade-1.13.0-1.14.0.patch"

RnJvbSA5NWEwYzM0ZDNmZGYzNmEyMWRkZGU4YjJlYzMzNjRlZTAxNGJiZmJmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNDozMjoxOSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtc2V0dXB0b29scy1ydXN0OiB1cGdyYWRlIDEuMTMuMCAtPiAxLjE0LjAKCiMjIDEuMTQu
MCAoMjAyNi0xMS0zMCkKCiMjIyBQYWNrYWdpbmcKLSBEcm9wIHN1cHBvcnQgZm9yIFB5dGhvbiAz
LjkuIFsjNjE1XSggKQotIEJ1bXAgdGhlIG1pbmltdW0gc3VwcG9ydGVkIGBzZXR1cHRvb2xzYCB2
ZXJzaW9uIHRvIDgzLjAuIFsjNjE1XSggKQoKIyMjIENoYW5nZWQKCi0gU3RvcCBwYXNzaW5nIGAt
c1dBU01fQklHSU5UYCBmb3IgRW1zY3JpcHRlbiBidWlsZHM7IGxldCBSdXN0IDEuOTUgYW5kIG5l
d2VyCiAgc2V0IGZsYWdzIGF1dG9tYXRpY2FsbHkuIFsjNTY4XSggKQoKIyMjIEZpeGVkCi0gSG9u
b3IgYFNFVFVQVE9PTFNfRVhUX1NVRkZJWGAgd2hlbiByZXBsYWNpbmcgZXh0ZW5zaW9uIHN1ZmZp
eGVzIGZvciBsaW1pdGVkLQogIEFQSSBidWlsZHMuIFsjNjIzXSggKQotIFNlbGVjdCBQeU8zJ3Mg
QUJJM1QgZmVhdHVyZXMgZm9yIGxpbWl0ZWQtQVBJIGJ1aWxkcyB0YXJnZXRpbmcgZnJlZS10aHJl
YWRlZAogIFB5dGhvbiAzLjE1IGFuZCBuZXdlci4gWyM2MjJdKCApCi0gUXVlcnkgQ2FyZ28gZm9y
IHBhY2thZ2UgYW5kIHRhcmdldCBkaXJlY3RvcnkgbWV0YWRhdGEgd2l0aG91dCByZXNvbHZpbmcg
UnVzdAogIGRlcGVuZGVuY2llcywgYW5kIGRlY29kZSBDYXJnbyBtZXRhZGF0YSBhcyBVVEYtOC4g
WyM2MjBdKCApCi0tLQogLi4uc3QtcnVzdGNfaW5mby5weS1kby1ub3QtYWRkLXVuc3RhYmxlLW9w
LnBhdGNoIHwgMTYgKysrKysrKystLS0tLS0tLQogLi4uMTMuMC5iYiA9PiBweXRob24zLXNldHVw
dG9vbHMtcnVzdF8xLjE0LjAuYmJ9IHwgIDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgOSBpbnNlcnRp
b25zKCspLCA5IGRlbGV0aW9ucygtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRo
b24ve3B5dGhvbjMtc2V0dXB0b29scy1ydXN0XzEuMTMuMC5iYiA9PiBweXRob24zLXNldHVwdG9v
bHMtcnVzdF8xLjE0LjAuYmJ9ICg5MCUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3B5dGhvbi9weXRob24zLXNldHVwdG9vbHMtcnVzdC8wMDAxLXNldHVwdG9vbHNfcnVzdC1y
dXN0Y19pbmZvLnB5LWRvLW5vdC1hZGQtdW5zdGFibGUtb3AucGF0Y2ggYi9tZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtc2V0dXB0b29scy1ydXN0LzAwMDEtc2V0dXB0b29sc19y
dXN0LXJ1c3RjX2luZm8ucHktZG8tbm90LWFkZC11bnN0YWJsZS1vcC5wYXRjaAppbmRleCAzMTNl
NzQ1NGMxLi5iYmQ0Yzc3ODdiIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0
aG9uL3B5dGhvbjMtc2V0dXB0b29scy1ydXN0LzAwMDEtc2V0dXB0b29sc19ydXN0LXJ1c3RjX2lu
Zm8ucHktZG8tbm90LWFkZC11bnN0YWJsZS1vcC5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2
dG9vbHMvcHl0aG9uL3B5dGhvbjMtc2V0dXB0b29scy1ydXN0LzAwMDEtc2V0dXB0b29sc19ydXN0
LXJ1c3RjX2luZm8ucHktZG8tbm90LWFkZC11bnN0YWJsZS1vcC5wYXRjaApAQCAtMSw0ICsxLDQg
QEAKLUZyb20gOGUwYzBhZTQ1YThlNDI3NDQ4MmQzOWVlODc3NzVjYTZkOGRlOWNjYiBNb24gU2Vw
IDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gOTM3MThkODgzYjRlYTlmZmM2NzZjM2VlYTg5MmEyNWE5
NzY2Y2M2MCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEFsZXhhbmRlciBLYW5hdmlu
IDxhbGV4QGxpbnV0cm9uaXguZGU+CiBEYXRlOiBUdWUsIDMwIEp1biAyMDI2IDIxOjM2OjEyICsw
MjAwCiBTdWJqZWN0OiBbUEFUQ0hdIHNldHVwdG9vbHNfcnVzdC9ydXN0Y19pbmZvLnB5OiBkbyBu
b3QgYWRkICd1bnN0YWJsZS1vcHRpb25zJwpAQCAtNiwxMyArNiwxMyBAQCBTdWJqZWN0OiBbUEFU
Q0hdIHNldHVwdG9vbHNfcnVzdC9ydXN0Y19pbmZvLnB5OiBkbyBub3QgYWRkICd1bnN0YWJsZS1v
cHRpb25zJwogCiBUaGlzIGF2b2lkcyB0aGUgZXJyb3I6CiB8IGVycm9yOiB0aGUgb3B0aW9uIGBa
YCBpcyBvbmx5IGFjY2VwdGVkIG9uIHRoZSBuaWdodGx5IGNvbXBpbGVyCi18IAorfAogfCBoZWxw
OiBjb25zaWRlciBzd2l0Y2hpbmcgdG8gYSBuaWdodGx5IHRvb2xjaGFpbjogYHJ1c3R1cCBkZWZh
dWx0IG5pZ2h0bHlgCi18IAorfAogfCBub3RlOiBzZWxlY3RpbmcgYSB0b29sY2hhaW4gd2l0aCBg
K3Rvb2xjaGFpbmAgYXJndW1lbnRzIHJlcXVpcmUgYSBydXN0dXAgcHJveHk7IHNlZSA8aHR0cHM6
Ly9ydXN0LWxhbmcuZ2l0aHViLmlvL3J1c3R1cC9jb25jZXB0cy9pbmRleC5odG1sPgotfCAKK3wK
IHwgbm90ZTogZm9yIG1vcmUgaW5mb3JtYXRpb24gYWJvdXQgUnVzdCdzIHN0YWJpbGl0eSBwb2xp
Y3ksIHNlZSA8aHR0cHM6Ly9kb2MucnVzdC1sYW5nLm9yZy9ib29rL2FwcGVuZGl4LTA3LW5pZ2h0
bHktcnVzdC5odG1sI3Vuc3RhYmxlLWZlYXR1cmVzPgotfCAKK3wKIHwgZXJyb3I6IDEgbmlnaHRs
eSBvcHRpb24gd2VyZSBwYXJzZWQKIAogUGxlYXNlIHNlZSBodHRwczovL2dpdGh1Yi5jb20vcnVz
dC1sYW5nL3J1c3QvaXNzdWVzLzE1NTk2MwpAQCAtMzAsMTEgKzMwLDExIEBAIFNpZ25lZC1vZmYt
Ynk6IEFsZXhhbmRlciBLYW5hdmluIDxhbGV4QGxpbnV0cm9uaXguZGU+CiAgMSBmaWxlIGNoYW5n
ZWQsIDIgZGVsZXRpb25zKC0pCiAKIGRpZmYgLS1naXQgYS9zZXR1cHRvb2xzX3J1c3QvcnVzdGNf
aW5mby5weSBiL3NldHVwdG9vbHNfcnVzdC9ydXN0Y19pbmZvLnB5Ci1pbmRleCBhZDM3MjQ5Li5m
NDcwZTA0IDEwMDY0NAoraW5kZXggMzI2NzQ2Yy4uYjM0ODM1OCAxMDA2NDQKIC0tLSBhL3NldHVw
dG9vbHNfcnVzdC9ydXN0Y19pbmZvLnB5CiArKysgYi9zZXR1cHRvb2xzX3J1c3QvcnVzdGNfaW5m
by5weQotQEAgLTY4LDggKzY4LDYgQEAgZGVmIGdldF9ydXN0Y19jZmdzKHRhcmdldF90cmlwbGU6
IE9wdGlvbmFsW3N0cl0sIGVudjogRW52KSAtPiBSdXN0Q2ZnczoKLSBkZWYgZ2V0X3J1c3RfdGFy
Z2V0X2luZm8odGFyZ2V0X3RyaXBsZTogT3B0aW9uYWxbc3RyXSwgZW52OiBFbnYpIC0+IExpc3Rb
c3RyXToKK0BAIC02OSw4ICs2OSw2IEBAIGRlZiBnZXRfcnVzdGNfY2Zncyh0YXJnZXRfdHJpcGxl
OiBzdHIgfCBOb25lLCBlbnY6IEVudikgLT4gUnVzdENmZ3M6CisgZGVmIGdldF9ydXN0X3Rhcmdl
dF9pbmZvKHRhcmdldF90cmlwbGU6IHN0ciB8IE5vbmUsIGVudjogRW52KSAtPiBsaXN0W3N0cl06
CiAgICAgIGNtZCA9IFsicnVzdGMiLCAiLS1wcmludCIsICJjZmciXQogICAgICBpZiB0YXJnZXRf
dHJpcGxlOgogLSAgICAgICAgaWYgX2lzX2N1c3RvbV90YXJnZXQodGFyZ2V0X3RyaXBsZSk6CmRp
ZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtc2V0dXB0b29s
cy1ydXN0XzEuMTMuMC5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1z
ZXR1cHRvb2xzLXJ1c3RfMS4xNC4wLmJiCnNpbWlsYXJpdHkgaW5kZXggOTAlCnJlbmFtZSBmcm9t
IG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1zZXR1cHRvb2xzLXJ1c3RfMS4x
My4wLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtc2V0
dXB0b29scy1ydXN0XzEuMTQuMC5iYgppbmRleCBmMDc1MzM3OTNjLi41NDlkZDhjZjY1IDEwMDY0
NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtc2V0dXB0b29scy1y
dXN0XzEuMTMuMC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMt
c2V0dXB0b29scy1ydXN0XzEuMTQuMC5iYgpAQCAtMTAsNyArMTAsNyBAQCBMSUNFTlNFID0gIk1J
VCIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0xJQ0VOU0U7bWQ1PTAxMWNkOTJlNzAyZGQ5
ZTZiMWEyNjE1N2I2ZmQ1M2Y1IgogCiBTUkNfVVJJICs9ICJmaWxlOi8vMDAwMS1zZXR1cHRvb2xz
X3J1c3QtcnVzdGNfaW5mby5weS1kby1ub3QtYWRkLXVuc3RhYmxlLW9wLnBhdGNoIgotU1JDX1VS
SVtzaGEyNTZzdW1dID0gImYyYWZjZjRiYWVlZTY4OTkxMGNlNDljZmE4YWFkNGUwOGNjZTcyZjQx
NzQ0OWJjYzMyODkxYjg2NjRmZGM3MjYiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiNTA2YmNmYTQ0
MzFkZmRjODY0YjY2OWUyNTRjNTU3M2UzMDlhZGNlMzA4MDJiMmM0MWE3MzY4MDRkMDQ1MDEzNSIK
IAogaW5oZXJpdCBjYXJnbyBweXBpIHB5dGhvbl9zZXR1cHRvb2xzX2J1aWxkX21ldGEKIAotLSAK
Mi40Ny4xCgo=

--===============3352091106512087889==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-setuptools-rust: PKGV changed from 1.13.0 [default] to 1.14.0 [default]
packages/x86-64-v3-poky-linux/python3-setuptools-rust: SRC_URI changed from "https://files.pythonhosted.org/packages/source/s/setuptools_rust/setuptools_rust-1.13.0.tar.gz file://0001-setuptools_rust-rustc_info.py-do-not-add-unstable-op.patch" to "https://files.pythonhosted.org/packages/source/s/setuptools_rust/setuptools_rust-1.14.0.tar.gz file://0001-setuptools_rust-rustc_info.py-do-not-add-unstable-op.patch"
packages/x86-64-v3-poky-linux/python3-setuptools-rust: PV changed from "1.13.0" to "1.14.0"
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust-dbg: PKGV changed from 1.13.0 [default] to 1.14.0 [default]
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust-dbg: PV changed from "1.13.0" to "1.14.0"
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust-dev: PKGV changed from 1.13.0 [default] to 1.14.0 [default]
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust-dev: PV changed from "1.13.0" to "1.14.0"
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust-doc: PKGV changed from 1.13.0 [default] to 1.14.0 [default]
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust-doc: PV changed from "1.13.0" to "1.14.0"
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust-locale: PKGV changed from 1.13.0 [default] to 1.14.0 [default]
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust-locale: PV changed from "1.13.0" to "1.14.0"
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust-src: PKGV changed from 1.13.0 [default] to 1.14.0 [default]
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust-src: PV changed from "1.13.0" to "1.14.0"
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust-staticdev: PKGV changed from 1.13.0 [default] to 1.14.0 [default]
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust-staticdev: PV changed from "1.13.0" to "1.14.0"
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust: PKGSIZE changed from 200978 to 202668 (+1%)
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust: FILELIST: directory renamed /usr/lib/python3.15/site-packages/setuptools_rust-1.13.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/setuptools_rust-1.14.0.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/setuptools_rust-1.13.0.dist-info -> /usr/lib/python3.15/site-packages/setuptools_rust-1.14.0.dist-info
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust: PKGV changed from 1.13.0 [default] to 1.14.0 [default]
packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust: PV changed from "1.13.0" to "1.14.0"
Changes to packages/x86-64-v3-poky-linux/python3-setuptools-rust (sysroot):
  /usr/lib/python3.15/site-packages/setuptools_rust-1.13.0.dist-info moved to /usr/lib/python3.15/site-packages/setuptools_rust-1.14.0.dist-info

--===============3352091106512087889==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="python3-setuptools-rust-changelog.txt"

## 1.14.0 (2026-11-30)

### Packaging
- Drop support for Python 3.9. [#615]( )
- Bump the minimum supported `setuptools` version to 83.0. [#615]( )

### Changed

- Stop passing `-sWASM_BIGINT` for Emscripten builds; let Rust 1.95 and newer
  set flags automatically. [#568]( )

### Fixed
- Honor `SETUPTOOLS_EXT_SUFFIX` when replacing extension suffixes for limited-
  API builds. [#623]( )
- Select PyO3's ABI3T features for limited-API builds targeting free-threaded
  Python 3.15 and newer. [#622]( )
- Query Cargo for package and target directory metadata without resolving Rust
  dependencies, and decode Cargo metadata as UTF-8. [#620]( )

--===============3352091106512087889==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-setuptools-rust/python3-setuptools-rust: FILELIST: directory renamed /usr/lib/python3.15/site-packages/setuptools_rust-1.13.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/setuptools_rust-1.14.0.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/setuptools_rust-1.13.0.dist-info -> /usr/lib/python3.15/site-packages/setuptools_rust-1.14.0.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-setuptools-rust (sysroot):
  /usr/lib/python3.15/site-packages/setuptools_rust-1.13.0.dist-info moved to /usr/lib/python3.15/site-packages/setuptools_rust-1.14.0.dist-info

--===============3352091106512087889==--
