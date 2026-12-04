Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.556.1796413461363605800
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 11:44:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=LcHBGS4M;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=BCIxqbwx;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a242960fcb-7eb7a660-edac-4ef7-9d92-830cdc337e3f-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796413460;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=kUBDOHKC31jkPLLMHTwZVoYQa4H1Q5JVzhEvgAeiLkg=;
	b=LcHBGS4MadX8TYrA7h4d9xR7VR3vUONMO4taMHVli3o5kYxK1ppgUFj5XIKMQF7K
	HOgPOMqTwWh49cLOQR6DroCZ8N8Mvi8pLsC6NfuKMrsFeuVJKjT1bk4W7TExcV0k8AZ
	nuGEvaF5xxXJGSGIzp8Ekd15dvQEQzPHCfdSdyNI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796413460;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=kUBDOHKC31jkPLLMHTwZVoYQa4H1Q5JVzhEvgAeiLkg=;
	b=BCIxqbwxR9f3dRovwAUHfd1Yb1njRjbAmcDaDb/9OcOMjNUAk6YZEzkXY820el2D
	8RIJETWsGRJKCI+xs0N5abatEPAVmab6B61GKxzq0vPkyxmwqwjf+r+Z2L7RBLFPHu/
	4Qlx1G/89l5ya4sFR1QtI6On4FlEKXdgLL9SKDRk=
Content-Type: multipart/mixed; boundary="===============7874219994331926554=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libffi: upgrading to 3.8.3 SUCCEEDED
Message-ID: <010101a242960fcb-7eb7a660-edac-4ef7-9d92-830cdc337e3f-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 19:44:20 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 19:44:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252103

--===============7874219994331926554==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libffi* to *3.8.3* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libffi-upgrade-3.8.2-3.8.3.patch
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
From 8da2505ebb999cb8024c7e1e527a5d7294e6766f Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 19:44:14 +0000
Subject: [PATCH] libffi: upgrade 3.8.2 -> 3.8.3

Release 3.8.3
Distribute src/pa/ffi64.c
mips: fix N32/N64 fp-struct, long-double-struct and complex returns and args
mips: fix N32/N64 fp-struct, long-double-struct and complex returns and args
powerpc64: pass a struct of one IBM long double like the scalar on ELFv1
aarch64: disable MSVC /RTCs in ffi_call_int; test a named HFA in a variadic call
x86: fix the MSVC raw closure return dispatch
x86-64: return a struct of one binary128 long double in %xmm0
testsuite: skip va_hfa_named_return.c on SPARC64
x86: accept FFI_MS_CDECL in ffi_prep_raw_closure_loc
powerpc64: pass a struct of one IBM long double like the scalar on ELFv1
aarch64: disable MSVC /RTCs in ffi_call_int; test a named HFA in a variadic call
x86-64: return a struct of one binary128 long double in %xmm0
x86: fix the MSVC raw closure return dispatch
tramp: find the trampoline file through the loader if the maps path fails
testsuite: run generic_dualmap_growth.c on 32-bit hosts; pa: hide closure entry
points
testsuite: run generic_dualmap_growth.c on 32-bit glibc hosts again
pa: keep ffi_closure_pa32 hidden so closures copy a resolved descriptor
testsuite: limit closure_raw's i686 xfail to MSVC
testsuite: distribute the new regression tests
closures: give a forked child a private copy of the dual-mapped heap
testsuite: limit closure_raw's i686 xfail to MSVC
ci: test MIPS o32/n32/n64-BE, m68k and ARM soft-float under qemu-user (+ fixes
they found)
testsuite: forward generic_dualmap_growth's mmap to mmap64 under 64-bit off_t
testsuite: skip generic_threads_segments.c on wasm
testsuite: don't expect non-writable closure code on ppc64 ELFv1
testsuite: run generic_dualmap_growth.c only on LP64 glibc targets
closures: parenthesize the argument of FFI_FN in ffi_closure_alloc
Merge branch 'master' into ci-wave1-cross-qemu
testsuite: skip generic_threads_segments.c on wasm
testsuite: don't expect non-writable closure code on ppc64 ELFv1
testsuite: run generic_dualmap_growth.c only on LP64 glibc targets
closures: parenthesize the argument of FFI_FN in ffi_closure_alloc
closures: map powerpc64 ELFv1 closure memory without PROT_EXEC
closures: keep dual-mapped segments so the exec file cannot grow or wrap
closures: walk dlmalloc's segment list only under the allocator lock
closures, tramp: open closure-backing descriptors close-on-exec
tramp: do not cache a setup failure caused by fd or memory shortage
tramp, closures: do not trust a cached descriptor number
tramp: read /proc/self/maps whole and verify the mapped code table
prep_cif: visit each aggregate once when looking for vector types
prep_cif: bound struct nesting depth in layout and vector checks
AIX: report the AIX struct layout from ffi_get_struct_offsets
prep_cif: don't lay out a laid-out type again in ffi_get_struct_offsets
prep_cif: refuse to build when ffi_raw is wider than FFI_SIZEOF_ARG
raw_api: take the size of long double from the cif's ABI
raw_api: step ffi_raw_to_ptrarray by FFI_SIZEOF_ARG on little-endian targets
ci: run the m68k cross job on Ubuntu 24.04
x86-64: bound the work of classifying degenerate aggregates
x86-64: give closure handlers aligned pointers to 16-byte-aligned arguments
x86-64: clear the argument register image before ffi_call loads it
aarch64: clear the argument register image before filling it
aarch64: stop counting homogeneous aggregate members after four
aarch64: sign LR in ffi_go_closure_SYSV_V
aarch64: pass HFAs like other composites in FFI_WIN64 variadic calls
aarch64: give arm64_32 variadic arguments pointer-sized stack slots
doc: fix the union emulation example
x86: classify small struct returns by their members on Darwin and the BSDs
x86: apply GCC's fastcall register rule only when not built with MSVC
i386: fix raw THISCALL closures' argument layout and stack pop
i386: copy only what the raw array holds in ffi_raw_call
i386: refuse raw closures with complex arguments
arm: bound the homogeneous aggregate walk
arm: refuse armv7k signatures that need by-reference or r0-r3 composites
arm: classify small struct returns by the APCS rule on 32-bit iOS
arm: retire core registers when a VFP-ABI argument goes to the stack
powerpc64: always quadword-align IEEE-128 homogeneous aggregates
powerpc64: check homogeneous aggregates against their size
powerpc64: disable static trampolines on ELFv1
powerpc: don't take long double widths from the mutable global types at call
time
powerpc sysv: keep by-value struct copies 16-byte aligned in ffi_call_SYSV
wasm: lay the varargs buffer out front to back as va_arg expects
wasm: don't unbox a one-element struct that is larger than its element
riscv, LoongArch: clear the argument register image before filling it
testsuite: check a { float; int32_t; } result does not overrun its buffer
riscv, LoongArch: only give a discarded result scratch space if returned by
reference
riscv, LoongArch: don't split an emulated union into FP+int registers
LoongArch: don't write past a float+int struct result
ci: test MIPS o32/n32/n64-BE, m68k and ARM soft-fl

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 .../recipes-support/libffi/{libffi_3.8.2.bb => libffi_3.8.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/libffi/{libffi_3.8.2.bb => libffi_3.8.3.bb} (93%)

diff --git a/meta/recipes-support/libffi/libffi_3.8.2.bb b/meta/recipes-support/libffi/libffi_3.8.3.bb
similarity index 93%
rename from meta/recipes-support/libffi/libffi_3.8.2.bb
rename to meta/recipes-support/libffi/libffi_3.8.3.bb
index 38856266cc..b39f8e3c1b 100644
--- a/meta/recipes-support/libffi/libffi_3.8.2.bb
+++ b/meta/recipes-support/libffi/libffi_3.8.3.bb
@@ -11,7 +11,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=5e9a8df556846bb3d1edec0d968a2311"
 
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/${BPN}-${PV}.tar.gz"
-SRC_URI[sha256sum] = "a699fda2b090c4b46cb79cf60c4dacfce480eb05742c0de66acf3af174a47f92"
+SRC_URI[sha256sum] = "ec4eced49619165c5a18a66b00a0a501250e74eb1b0e7b6547c8beabf95a98e2"
 
 EXTRA_OECONF = "--disable-builddir"
 EXTRA_OECONF:class-native += "--with-gcc-arch=generic"
-- 
2.47.1


--===============7874219994331926554==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/gcc-runtime/gcc-runtime-src: PKGSIZE changed from 11473553 to 11274121 (-2%)
packages/x86-64-v3-poky-linux/libffi: SRC_URI changed from "https://github.com/libffi/libffi/releases//download/v3.8.2/libffi-3.8.2.tar.gz" to "https://github.com/libffi/libffi/releases//download/v3.8.3/libffi-3.8.3.tar.gz"
packages/x86-64-v3-poky-linux/libffi: PKGV changed from 3.8.2 [default] to 3.8.3 [default]
packages/x86-64-v3-poky-linux/libffi: PV changed from "3.8.2" to "3.8.3"
packages/x86-64-v3-poky-linux/libffi/libffi-dbg: PKGSIZE changed from 177408 to 195336 (+10%)
packages/x86-64-v3-poky-linux/libffi/libffi-dbg: PKGV changed from 3.8.2 [default] to 3.8.3 [default]
packages/x86-64-v3-poky-linux/libffi/libffi-dbg: PV changed from "3.8.2" to "3.8.3"
packages/x86-64-v3-poky-linux/libffi/libffi-dbg: FILELIST: removed "/usr/lib/.debug/libffi.so.8.5.2", added "/usr/lib/.debug/libffi.so.8.5.3"
packages/x86-64-v3-poky-linux/libffi/libffi-dev: PKGV changed from 3.8.2 [default] to 3.8.3 [default]
packages/x86-64-v3-poky-linux/libffi/libffi-dev: PV changed from "3.8.2" to "3.8.3"
packages/x86-64-v3-poky-linux/libffi/libffi-doc: PKGSIZE changed from 54368 to 55336 (+2%)
packages/x86-64-v3-poky-linux/libffi/libffi-doc: PKGV changed from 3.8.2 [default] to 3.8.3 [default]
packages/x86-64-v3-poky-linux/libffi/libffi-doc: PV changed from "3.8.2" to "3.8.3"
packages/x86-64-v3-poky-linux/libffi/libffi-locale: PKGV changed from 3.8.2 [default] to 3.8.3 [default]
packages/x86-64-v3-poky-linux/libffi/libffi-locale: PV changed from "3.8.2" to "3.8.3"
packages/x86-64-v3-poky-linux/libffi/libffi-src: PKGSIZE changed from 401344 to 427780 (+7%)
packages/x86-64-v3-poky-linux/libffi/libffi-src: PKGV changed from 3.8.2 [default] to 3.8.3 [default]
packages/x86-64-v3-poky-linux/libffi/libffi-src: PV changed from "3.8.2" to "3.8.3"
packages/x86-64-v3-poky-linux/libffi/libffi-src: FILELIST: directory renamed /usr/src/debug/libffi/3.8.2/src/x86 -> /usr/src/debug/libffi/3.8.3/src/x86, directory renamed /usr/src/debug/libffi/3.8.2/src -> /usr/src/debug/libffi/3.8.3/src, directory renamed /usr/src/debug/libffi/3.8.2/include -> /usr/src/debug/libffi/3.8.3/include
packages/x86-64-v3-poky-linux/libffi/libffi-staticdev: PKGV changed from 3.8.2 [default] to 3.8.3 [default]
packages/x86-64-v3-poky-linux/libffi/libffi-staticdev: PV changed from "3.8.2" to "3.8.3"
packages/x86-64-v3-poky-linux/libffi/libffi: PKGSIZE changed from 67711 to 75911 (+12%)
packages/x86-64-v3-poky-linux/libffi/libffi: PKGV changed from 3.8.2 [default] to 3.8.3 [default]
packages/x86-64-v3-poky-linux/libffi/libffi: PV changed from "3.8.2" to "3.8.3"
packages/x86-64-v3-poky-linux/libffi/libffi: FILELIST: removed "/usr/lib/libffi.so.8.5.2", added "/usr/lib/libffi.so.8.5.3"
Changes to packages/x86-64-v3-poky-linux/libffi (sysroot):
  /usr/lib/libffi.so.8 changed symlink target from libffi.so.8.5.2 to libffi.so.8.5.3
  /usr/lib/libffi.so changed symlink target from libffi.so.8.5.2 to libffi.so.8.5.3
  /usr/lib/libffi.so.8.5.2 moved to /usr/lib/libffi.so.8.5.3
Changes to packages/x86_64-linux/libffi-native (sysroot):
  /usr/lib/libffi.so.8 changed symlink target from libffi.so.8.5.2 to libffi.so.8.5.3
  /usr/lib/libffi.so changed symlink target from libffi.so.8.5.2 to libffi.so.8.5.3
  /usr/lib/libffi.so.8.5.2 moved to /usr/lib/libffi.so.8.5.3

--===============7874219994331926554==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libffi/libffi-dbg: PKGSIZE changed from 177408 to 195336 (+10%)
packages/x86-64-v3-poky-linux/libffi/libffi: FILELIST: removed "/usr/lib/libffi.so.8.5.2", added "/usr/lib/libffi.so.8.5.3"
packages/x86-64-v3-poky-linux/libffi/libffi: PKGSIZE changed from 67711 to 75911 (+12%)
Changes to packages/x86-64-v3-poky-linux/libffi (sysroot):
  /usr/lib/libffi.so.8 changed symlink target from libffi.so.8.5.2 to libffi.so.8.5.3
  /usr/lib/libffi.so changed symlink target from libffi.so.8.5.2 to libffi.so.8.5.3
  /usr/lib/libffi.so.8.5.2 moved to /usr/lib/libffi.so.8.5.3
Changes to packages/x86_64-linux/libffi-native (sysroot):
  /usr/lib/libffi.so.8 changed symlink target from libffi.so.8.5.2 to libffi.so.8.5.3
  /usr/lib/libffi.so changed symlink target from libffi.so.8.5.2 to libffi.so.8.5.3
  /usr/lib/libffi.so.8.5.2 moved to /usr/lib/libffi.so.8.5.3

--===============7874219994331926554==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libffi-upgrade-3.8.2-3.8.3.patch"

RnJvbSA4ZGEyNTA1ZWJiOTk5Y2I4MDI0YzdlMWU1MjdhNWQ3Mjk0ZTY3NjZmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxOTo0NDoxNCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxp
YmZmaTogdXBncmFkZSAzLjguMiAtPiAzLjguMwoKUmVsZWFzZSAzLjguMwpEaXN0cmlidXRlIHNy
Yy9wYS9mZmk2NC5jCm1pcHM6IGZpeCBOMzIvTjY0IGZwLXN0cnVjdCwgbG9uZy1kb3VibGUtc3Ry
dWN0IGFuZCBjb21wbGV4IHJldHVybnMgYW5kIGFyZ3MKbWlwczogZml4IE4zMi9ONjQgZnAtc3Ry
dWN0LCBsb25nLWRvdWJsZS1zdHJ1Y3QgYW5kIGNvbXBsZXggcmV0dXJucyBhbmQgYXJncwpwb3dl
cnBjNjQ6IHBhc3MgYSBzdHJ1Y3Qgb2Ygb25lIElCTSBsb25nIGRvdWJsZSBsaWtlIHRoZSBzY2Fs
YXIgb24gRUxGdjEKYWFyY2g2NDogZGlzYWJsZSBNU1ZDIC9SVENzIGluIGZmaV9jYWxsX2ludDsg
dGVzdCBhIG5hbWVkIEhGQSBpbiBhIHZhcmlhZGljIGNhbGwKeDg2OiBmaXggdGhlIE1TVkMgcmF3
IGNsb3N1cmUgcmV0dXJuIGRpc3BhdGNoCng4Ni02NDogcmV0dXJuIGEgc3RydWN0IG9mIG9uZSBi
aW5hcnkxMjggbG9uZyBkb3VibGUgaW4gJXhtbTAKdGVzdHN1aXRlOiBza2lwIHZhX2hmYV9uYW1l
ZF9yZXR1cm4uYyBvbiBTUEFSQzY0Cng4NjogYWNjZXB0IEZGSV9NU19DREVDTCBpbiBmZmlfcHJl
cF9yYXdfY2xvc3VyZV9sb2MKcG93ZXJwYzY0OiBwYXNzIGEgc3RydWN0IG9mIG9uZSBJQk0gbG9u
ZyBkb3VibGUgbGlrZSB0aGUgc2NhbGFyIG9uIEVMRnYxCmFhcmNoNjQ6IGRpc2FibGUgTVNWQyAv
UlRDcyBpbiBmZmlfY2FsbF9pbnQ7IHRlc3QgYSBuYW1lZCBIRkEgaW4gYSB2YXJpYWRpYyBjYWxs
Cng4Ni02NDogcmV0dXJuIGEgc3RydWN0IG9mIG9uZSBiaW5hcnkxMjggbG9uZyBkb3VibGUgaW4g
JXhtbTAKeDg2OiBmaXggdGhlIE1TVkMgcmF3IGNsb3N1cmUgcmV0dXJuIGRpc3BhdGNoCnRyYW1w
OiBmaW5kIHRoZSB0cmFtcG9saW5lIGZpbGUgdGhyb3VnaCB0aGUgbG9hZGVyIGlmIHRoZSBtYXBz
IHBhdGggZmFpbHMKdGVzdHN1aXRlOiBydW4gZ2VuZXJpY19kdWFsbWFwX2dyb3d0aC5jIG9uIDMy
LWJpdCBob3N0czsgcGE6IGhpZGUgY2xvc3VyZSBlbnRyeQpwb2ludHMKdGVzdHN1aXRlOiBydW4g
Z2VuZXJpY19kdWFsbWFwX2dyb3d0aC5jIG9uIDMyLWJpdCBnbGliYyBob3N0cyBhZ2FpbgpwYTog
a2VlcCBmZmlfY2xvc3VyZV9wYTMyIGhpZGRlbiBzbyBjbG9zdXJlcyBjb3B5IGEgcmVzb2x2ZWQg
ZGVzY3JpcHRvcgp0ZXN0c3VpdGU6IGxpbWl0IGNsb3N1cmVfcmF3J3MgaTY4NiB4ZmFpbCB0byBN
U1ZDCnRlc3RzdWl0ZTogZGlzdHJpYnV0ZSB0aGUgbmV3IHJlZ3Jlc3Npb24gdGVzdHMKY2xvc3Vy
ZXM6IGdpdmUgYSBmb3JrZWQgY2hpbGQgYSBwcml2YXRlIGNvcHkgb2YgdGhlIGR1YWwtbWFwcGVk
IGhlYXAKdGVzdHN1aXRlOiBsaW1pdCBjbG9zdXJlX3JhdydzIGk2ODYgeGZhaWwgdG8gTVNWQwpj
aTogdGVzdCBNSVBTIG8zMi9uMzIvbjY0LUJFLCBtNjhrIGFuZCBBUk0gc29mdC1mbG9hdCB1bmRl
ciBxZW11LXVzZXIgKCsgZml4ZXMKdGhleSBmb3VuZCkKdGVzdHN1aXRlOiBmb3J3YXJkIGdlbmVy
aWNfZHVhbG1hcF9ncm93dGgncyBtbWFwIHRvIG1tYXA2NCB1bmRlciA2NC1iaXQgb2ZmX3QKdGVz
dHN1aXRlOiBza2lwIGdlbmVyaWNfdGhyZWFkc19zZWdtZW50cy5jIG9uIHdhc20KdGVzdHN1aXRl
OiBkb24ndCBleHBlY3Qgbm9uLXdyaXRhYmxlIGNsb3N1cmUgY29kZSBvbiBwcGM2NCBFTEZ2MQp0
ZXN0c3VpdGU6IHJ1biBnZW5lcmljX2R1YWxtYXBfZ3Jvd3RoLmMgb25seSBvbiBMUDY0IGdsaWJj
IHRhcmdldHMKY2xvc3VyZXM6IHBhcmVudGhlc2l6ZSB0aGUgYXJndW1lbnQgb2YgRkZJX0ZOIGlu
IGZmaV9jbG9zdXJlX2FsbG9jCk1lcmdlIGJyYW5jaCAnbWFzdGVyJyBpbnRvIGNpLXdhdmUxLWNy
b3NzLXFlbXUKdGVzdHN1aXRlOiBza2lwIGdlbmVyaWNfdGhyZWFkc19zZWdtZW50cy5jIG9uIHdh
c20KdGVzdHN1aXRlOiBkb24ndCBleHBlY3Qgbm9uLXdyaXRhYmxlIGNsb3N1cmUgY29kZSBvbiBw
cGM2NCBFTEZ2MQp0ZXN0c3VpdGU6IHJ1biBnZW5lcmljX2R1YWxtYXBfZ3Jvd3RoLmMgb25seSBv
biBMUDY0IGdsaWJjIHRhcmdldHMKY2xvc3VyZXM6IHBhcmVudGhlc2l6ZSB0aGUgYXJndW1lbnQg
b2YgRkZJX0ZOIGluIGZmaV9jbG9zdXJlX2FsbG9jCmNsb3N1cmVzOiBtYXAgcG93ZXJwYzY0IEVM
RnYxIGNsb3N1cmUgbWVtb3J5IHdpdGhvdXQgUFJPVF9FWEVDCmNsb3N1cmVzOiBrZWVwIGR1YWwt
bWFwcGVkIHNlZ21lbnRzIHNvIHRoZSBleGVjIGZpbGUgY2Fubm90IGdyb3cgb3Igd3JhcApjbG9z
dXJlczogd2FsayBkbG1hbGxvYydzIHNlZ21lbnQgbGlzdCBvbmx5IHVuZGVyIHRoZSBhbGxvY2F0
b3IgbG9jawpjbG9zdXJlcywgdHJhbXA6IG9wZW4gY2xvc3VyZS1iYWNraW5nIGRlc2NyaXB0b3Jz
IGNsb3NlLW9uLWV4ZWMKdHJhbXA6IGRvIG5vdCBjYWNoZSBhIHNldHVwIGZhaWx1cmUgY2F1c2Vk
IGJ5IGZkIG9yIG1lbW9yeSBzaG9ydGFnZQp0cmFtcCwgY2xvc3VyZXM6IGRvIG5vdCB0cnVzdCBh
IGNhY2hlZCBkZXNjcmlwdG9yIG51bWJlcgp0cmFtcDogcmVhZCAvcHJvYy9zZWxmL21hcHMgd2hv
bGUgYW5kIHZlcmlmeSB0aGUgbWFwcGVkIGNvZGUgdGFibGUKcHJlcF9jaWY6IHZpc2l0IGVhY2gg
YWdncmVnYXRlIG9uY2Ugd2hlbiBsb29raW5nIGZvciB2ZWN0b3IgdHlwZXMKcHJlcF9jaWY6IGJv
dW5kIHN0cnVjdCBuZXN0aW5nIGRlcHRoIGluIGxheW91dCBhbmQgdmVjdG9yIGNoZWNrcwpBSVg6
IHJlcG9ydCB0aGUgQUlYIHN0cnVjdCBsYXlvdXQgZnJvbSBmZmlfZ2V0X3N0cnVjdF9vZmZzZXRz
CnByZXBfY2lmOiBkb24ndCBsYXkgb3V0IGEgbGFpZC1vdXQgdHlwZSBhZ2FpbiBpbiBmZmlfZ2V0
X3N0cnVjdF9vZmZzZXRzCnByZXBfY2lmOiByZWZ1c2UgdG8gYnVpbGQgd2hlbiBmZmlfcmF3IGlz
IHdpZGVyIHRoYW4gRkZJX1NJWkVPRl9BUkcKcmF3X2FwaTogdGFrZSB0aGUgc2l6ZSBvZiBsb25n
IGRvdWJsZSBmcm9tIHRoZSBjaWYncyBBQkkKcmF3X2FwaTogc3RlcCBmZmlfcmF3X3RvX3B0cmFy
cmF5IGJ5IEZGSV9TSVpFT0ZfQVJHIG9uIGxpdHRsZS1lbmRpYW4gdGFyZ2V0cwpjaTogcnVuIHRo
ZSBtNjhrIGNyb3NzIGpvYiBvbiBVYnVudHUgMjQuMDQKeDg2LTY0OiBib3VuZCB0aGUgd29yayBv
ZiBjbGFzc2lmeWluZyBkZWdlbmVyYXRlIGFnZ3JlZ2F0ZXMKeDg2LTY0OiBnaXZlIGNsb3N1cmUg
aGFuZGxlcnMgYWxpZ25lZCBwb2ludGVycyB0byAxNi1ieXRlLWFsaWduZWQgYXJndW1lbnRzCng4
Ni02NDogY2xlYXIgdGhlIGFyZ3VtZW50IHJlZ2lzdGVyIGltYWdlIGJlZm9yZSBmZmlfY2FsbCBs
b2FkcyBpdAphYXJjaDY0OiBjbGVhciB0aGUgYXJndW1lbnQgcmVnaXN0ZXIgaW1hZ2UgYmVmb3Jl
IGZpbGxpbmcgaXQKYWFyY2g2NDogc3RvcCBjb3VudGluZyBob21vZ2VuZW91cyBhZ2dyZWdhdGUg
bWVtYmVycyBhZnRlciBmb3VyCmFhcmNoNjQ6IHNpZ24gTFIgaW4gZmZpX2dvX2Nsb3N1cmVfU1lT
Vl9WCmFhcmNoNjQ6IHBhc3MgSEZBcyBsaWtlIG90aGVyIGNvbXBvc2l0ZXMgaW4gRkZJX1dJTjY0
IHZhcmlhZGljIGNhbGxzCmFhcmNoNjQ6IGdpdmUgYXJtNjRfMzIgdmFyaWFkaWMgYXJndW1lbnRz
IHBvaW50ZXItc2l6ZWQgc3RhY2sgc2xvdHMKZG9jOiBmaXggdGhlIHVuaW9uIGVtdWxhdGlvbiBl
eGFtcGxlCng4NjogY2xhc3NpZnkgc21hbGwgc3RydWN0IHJldHVybnMgYnkgdGhlaXIgbWVtYmVy
cyBvbiBEYXJ3aW4gYW5kIHRoZSBCU0RzCng4NjogYXBwbHkgR0NDJ3MgZmFzdGNhbGwgcmVnaXN0
ZXIgcnVsZSBvbmx5IHdoZW4gbm90IGJ1aWx0IHdpdGggTVNWQwppMzg2OiBmaXggcmF3IFRISVND
QUxMIGNsb3N1cmVzJyBhcmd1bWVudCBsYXlvdXQgYW5kIHN0YWNrIHBvcAppMzg2OiBjb3B5IG9u
bHkgd2hhdCB0aGUgcmF3IGFycmF5IGhvbGRzIGluIGZmaV9yYXdfY2FsbAppMzg2OiByZWZ1c2Ug
cmF3IGNsb3N1cmVzIHdpdGggY29tcGxleCBhcmd1bWVudHMKYXJtOiBib3VuZCB0aGUgaG9tb2dl
bmVvdXMgYWdncmVnYXRlIHdhbGsKYXJtOiByZWZ1c2UgYXJtdjdrIHNpZ25hdHVyZXMgdGhhdCBu
ZWVkIGJ5LXJlZmVyZW5jZSBvciByMC1yMyBjb21wb3NpdGVzCmFybTogY2xhc3NpZnkgc21hbGwg
c3RydWN0IHJldHVybnMgYnkgdGhlIEFQQ1MgcnVsZSBvbiAzMi1iaXQgaU9TCmFybTogcmV0aXJl
IGNvcmUgcmVnaXN0ZXJzIHdoZW4gYSBWRlAtQUJJIGFyZ3VtZW50IGdvZXMgdG8gdGhlIHN0YWNr
CnBvd2VycGM2NDogYWx3YXlzIHF1YWR3b3JkLWFsaWduIElFRUUtMTI4IGhvbW9nZW5lb3VzIGFn
Z3JlZ2F0ZXMKcG93ZXJwYzY0OiBjaGVjayBob21vZ2VuZW91cyBhZ2dyZWdhdGVzIGFnYWluc3Qg
dGhlaXIgc2l6ZQpwb3dlcnBjNjQ6IGRpc2FibGUgc3RhdGljIHRyYW1wb2xpbmVzIG9uIEVMRnYx
CnBvd2VycGM6IGRvbid0IHRha2UgbG9uZyBkb3VibGUgd2lkdGhzIGZyb20gdGhlIG11dGFibGUg
Z2xvYmFsIHR5cGVzIGF0IGNhbGwKdGltZQpwb3dlcnBjIHN5c3Y6IGtlZXAgYnktdmFsdWUgc3Ry
dWN0IGNvcGllcyAxNi1ieXRlIGFsaWduZWQgaW4gZmZpX2NhbGxfU1lTVgp3YXNtOiBsYXkgdGhl
IHZhcmFyZ3MgYnVmZmVyIG91dCBmcm9udCB0byBiYWNrIGFzIHZhX2FyZyBleHBlY3RzCndhc206
IGRvbid0IHVuYm94IGEgb25lLWVsZW1lbnQgc3RydWN0IHRoYXQgaXMgbGFyZ2VyIHRoYW4gaXRz
IGVsZW1lbnQKcmlzY3YsIExvb25nQXJjaDogY2xlYXIgdGhlIGFyZ3VtZW50IHJlZ2lzdGVyIGlt
YWdlIGJlZm9yZSBmaWxsaW5nIGl0CnRlc3RzdWl0ZTogY2hlY2sgYSB7IGZsb2F0OyBpbnQzMl90
OyB9IHJlc3VsdCBkb2VzIG5vdCBvdmVycnVuIGl0cyBidWZmZXIKcmlzY3YsIExvb25nQXJjaDog
b25seSBnaXZlIGEgZGlzY2FyZGVkIHJlc3VsdCBzY3JhdGNoIHNwYWNlIGlmIHJldHVybmVkIGJ5
CnJlZmVyZW5jZQpyaXNjdiwgTG9vbmdBcmNoOiBkb24ndCBzcGxpdCBhbiBlbXVsYXRlZCB1bmlv
biBpbnRvIEZQK2ludCByZWdpc3RlcnMKTG9vbmdBcmNoOiBkb24ndCB3cml0ZSBwYXN0IGEgZmxv
YXQraW50IHN0cnVjdCByZXN1bHQKY2k6IHRlc3QgTUlQUyBvMzIvbjMyL242NC1CRSwgbTY4ayBh
bmQgQVJNIHNvZnQtZmwKCltDaGFuZ2Vsb2cgdHJ1bmNhdGVkIGFzIGl0IGV4Y2VlZHMgNTAwMCBj
aGFyYWN0ZXJzOwp0aGUgZnVsbCBjaGFuZ2Vsb2cgY2FuIGJlIGZvdW5kIGluIGFuIGF0dGFjaG1l
bnQgdG8gdGhlIEFVSCBlbWFpbF0KLS0tCiAuLi4vcmVjaXBlcy1zdXBwb3J0L2xpYmZmaS97bGli
ZmZpXzMuOC4yLmJiID0+IGxpYmZmaV8zLjguMy5iYn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtc3VwcG9y
dC9saWJmZmkve2xpYmZmaV8zLjguMi5iYiA9PiBsaWJmZmlfMy44LjMuYmJ9ICg5MyUpCgpkaWZm
IC0tZ2l0IGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliZmZpL2xpYmZmaV8zLjguMi5iYiBiL21l
dGEvcmVjaXBlcy1zdXBwb3J0L2xpYmZmaS9saWJmZmlfMy44LjMuYmIKc2ltaWxhcml0eSBpbmRl
eCA5MyUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliZmZpL2xpYmZmaV8zLjgu
Mi5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliZmZpL2xpYmZmaV8zLjguMy5i
YgppbmRleCAzODg1NjI2NmNjLi5iMzlmOGUzYzFiIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMt
c3VwcG9ydC9saWJmZmkvbGliZmZpXzMuOC4yLmJiCisrKyBiL21ldGEvcmVjaXBlcy1zdXBwb3J0
L2xpYmZmaS9saWJmZmlfMy44LjMuYmIKQEAgLTExLDcgKzExLDcgQEAgTElDRU5TRSA9ICJNSVQi
CiBMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9MSUNFTlNFO21kNT01ZTlhOGRmNTU2ODQ2YmIz
ZDFlZGVjMGQ5NjhhMjMxMSIKIAogU1JDX1VSSSA9ICIke0dJVEhVQl9CQVNFX1VSSX0vZG93bmxv
YWQvdiR7UFZ9LyR7QlBOfS0ke1BWfS50YXIuZ3oiCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiYTY5
OWZkYTJiMDkwYzRiNDZjYjc5Y2Y2MGM0ZGFjZmNlNDgwZWIwNTc0MmMwZGU2NmFjZjNhZjE3NGE0
N2Y5MiIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICJlYzRlY2VkNDk2MTkxNjVjNWExOGE2NmIwMGEw
YTUwMTI1MGU3NGViMWIwZTdiNjU0N2M4YmVhYmY5NWE5OGUyIgogCiBFWFRSQV9PRUNPTkYgPSAi
LS1kaXNhYmxlLWJ1aWxkZGlyIgogRVhUUkFfT0VDT05GOmNsYXNzLW5hdGl2ZSArPSAiLS13aXRo
LWdjYy1hcmNoPWdlbmVyaWMiCi0tIAoyLjQ3LjEKCg==

--===============7874219994331926554==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libffi-changelog.txt"

Release 3.8.3
Distribute src/pa/ffi64.c
mips: fix N32/N64 fp-struct, long-double-struct and complex returns and args
mips: fix N32/N64 fp-struct, long-double-struct and complex returns and args
powerpc64: pass a struct of one IBM long double like the scalar on ELFv1
aarch64: disable MSVC /RTCs in ffi_call_int; test a named HFA in a variadic call
x86: fix the MSVC raw closure return dispatch
x86-64: return a struct of one binary128 long double in %xmm0
testsuite: skip va_hfa_named_return.c on SPARC64
x86: accept FFI_MS_CDECL in ffi_prep_raw_closure_loc
powerpc64: pass a struct of one IBM long double like the scalar on ELFv1
aarch64: disable MSVC /RTCs in ffi_call_int; test a named HFA in a variadic call
x86-64: return a struct of one binary128 long double in %xmm0
x86: fix the MSVC raw closure return dispatch
tramp: find the trampoline file through the loader if the maps path fails
testsuite: run generic_dualmap_growth.c on 32-bit hosts; pa: hide closure entry
points
testsuite: run generic_dualmap_growth.c on 32-bit glibc hosts again
pa: keep ffi_closure_pa32 hidden so closures copy a resolved descriptor
testsuite: limit closure_raw's i686 xfail to MSVC
testsuite: distribute the new regression tests
closures: give a forked child a private copy of the dual-mapped heap
testsuite: limit closure_raw's i686 xfail to MSVC
ci: test MIPS o32/n32/n64-BE, m68k and ARM soft-float under qemu-user (+ fixes
they found)
testsuite: forward generic_dualmap_growth's mmap to mmap64 under 64-bit off_t
testsuite: skip generic_threads_segments.c on wasm
testsuite: don't expect non-writable closure code on ppc64 ELFv1
testsuite: run generic_dualmap_growth.c only on LP64 glibc targets
closures: parenthesize the argument of FFI_FN in ffi_closure_alloc
Merge branch 'master' into ci-wave1-cross-qemu
testsuite: skip generic_threads_segments.c on wasm
testsuite: don't expect non-writable closure code on ppc64 ELFv1
testsuite: run generic_dualmap_growth.c only on LP64 glibc targets
closures: parenthesize the argument of FFI_FN in ffi_closure_alloc
closures: map powerpc64 ELFv1 closure memory without PROT_EXEC
closures: keep dual-mapped segments so the exec file cannot grow or wrap
closures: walk dlmalloc's segment list only under the allocator lock
closures, tramp: open closure-backing descriptors close-on-exec
tramp: do not cache a setup failure caused by fd or memory shortage
tramp, closures: do not trust a cached descriptor number
tramp: read /proc/self/maps whole and verify the mapped code table
prep_cif: visit each aggregate once when looking for vector types
prep_cif: bound struct nesting depth in layout and vector checks
AIX: report the AIX struct layout from ffi_get_struct_offsets
prep_cif: don't lay out a laid-out type again in ffi_get_struct_offsets
prep_cif: refuse to build when ffi_raw is wider than FFI_SIZEOF_ARG
raw_api: take the size of long double from the cif's ABI
raw_api: step ffi_raw_to_ptrarray by FFI_SIZEOF_ARG on little-endian targets
ci: run the m68k cross job on Ubuntu 24.04
x86-64: bound the work of classifying degenerate aggregates
x86-64: give closure handlers aligned pointers to 16-byte-aligned arguments
x86-64: clear the argument register image before ffi_call loads it
aarch64: clear the argument register image before filling it
aarch64: stop counting homogeneous aggregate members after four
aarch64: sign LR in ffi_go_closure_SYSV_V
aarch64: pass HFAs like other composites in FFI_WIN64 variadic calls
aarch64: give arm64_32 variadic arguments pointer-sized stack slots
doc: fix the union emulation example
x86: classify small struct returns by their members on Darwin and the BSDs
x86: apply GCC's fastcall register rule only when not built with MSVC
i386: fix raw THISCALL closures' argument layout and stack pop
i386: copy only what the raw array holds in ffi_raw_call
i386: refuse raw closures with complex arguments
arm: bound the homogeneous aggregate walk
arm: refuse armv7k signatures that need by-reference or r0-r3 composites
arm: classify small struct returns by the APCS rule on 32-bit iOS
arm: retire core registers when a VFP-ABI argument goes to the stack
powerpc64: always quadword-align IEEE-128 homogeneous aggregates
powerpc64: check homogeneous aggregates against their size
powerpc64: disable static trampolines on ELFv1
powerpc: don't take long double widths from the mutable global types at call
time
powerpc sysv: keep by-value struct copies 16-byte aligned in ffi_call_SYSV
wasm: lay the varargs buffer out front to back as va_arg expects
wasm: don't unbox a one-element struct that is larger than its element
riscv, LoongArch: clear the argument register image before filling it
testsuite: check a { float; int32_t; } result does not overrun its buffer
riscv, LoongArch: only give a discarded result scratch space if returned by
reference
riscv, LoongArch: don't split an emulated union into FP+int registers
LoongArch: don't write past a float+int struct result
ci: test MIPS o32/n32/n64-BE, m68k and ARM soft-float under qemu-user
testsuite: m68k now passes va_2 and va_3
mips: sign-extend 4-byte struct/complex closure returns on n32
mips: fix big-endian float _Complex closure arguments on n32/n64
testsuite: skip mips_misc_cls_align_longdouble_odd.c on ppc64 ELFv1
mips: treat an 8-byte long double (FreeBSD N32/N64) as a double
mips: size ffi_call_N32's argument area without the bge-immediate macro
mips: initialise padding of register-passed struct closure args on N32/N64
mips: count integer complex arguments by their real slot usage on N32/N64
mips: don't set FPR flags for a long double aligned past the last arg register
sparc64: always clear the six argument register slots
sparc64: align 16-byte-aligned small struct closure args to an even slot
s390: accept 128-bit integer results in the closure helper
pa: do not truncate struct sizes to int
testsuite: don't use __alignof__ in legacy2_cls_mixed_small_args.c
powerpc/darwin, AIX: clear the GPR parameter words before filling them
powerpc/darwin64: copy at most the GPR image of a struct returned in registers
powerpc: fix closure long double straddling f13 on 32-bit Darwin/AIX
AIX64: pass a 128-bit long double as two doubles in ffi_prep_args
powerpc/darwin64: treat a float wrapped in nested structs as a float struct
powerpc/darwin64: reserve struct alignment padding in cif->bytes
AIX: keep a caller-declared union size in aix_adjust_aggregate_sizes
powerpc/darwin: derive struct alignment from the members before padding
powerpc: lay out AIX/Darwin structs in locals instead of in the shared type
arm/msvc: make the unwind prologues describe the real call and closure frames
or1k: size the ffi_call argument block the way ffi_prep_args fills it
csky: don't overrun the result buffer for 5-7 byte struct returns
kvx: restore $r24 from the frame in ffi_call_SYSV
testsuite: add closure tests for small struct returns and mixed args
frv: handle 8-byte closure arguments split between gr13 and the stack
xtensa: make ffi_cacheflush actually flush the caches
cris: place by-reference struct copies at the end of the argument block
sh: return structs with a 3-byte member in memory
sh: classify pointer members of small struct return values
avr32: pass 1- and 2-byte structs by size, not by nesting depth
arc: align argument copies in ffi_closure_inner
arc, avr32, microblaze, sh: don't read past small struct arguments
ia64: don't classify return types too large for registers
ia64: define FFI_SIZEOF_ARG as 8 in both data models
ia64: stage small struct returns inside the ia64_args block
sh64: count whole 64-bit slots for every argument in cif->bytes
m68k: do not overrun rvalue for odd-sized MiNT register struct returns
m68k: locate MiNT closure struct arguments by the argument's type
m68k: return structs of a single floating-point member in %fp0
m68k: only treat long double as a memory return on MiNT if it is wider than
double
m68k: decide register struct returns by nested struct sizes
metag: keep ffi_call_SYSV's saved registers above the stack pointer
metag: do not store 8 bytes of result for every non-int return
metag: fix closure argument addresses for arguments over 4 bytes
x86: give i386 closures an aligned copy of under-aligned arguments
ci: add loongarch64-linux-gnu to build-cross-qemu
LoongArch: align the by-value aggregate arguments with alignment above the stack
alignment properly
LoongArch: fix large return value location
LoongArch: align the by-value aggregate arguments with alignment above the stack
alignment properly
x86: give i386 closures an aligned copy of under-aligned arguments

--===============7874219994331926554==--
