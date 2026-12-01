Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5472.1796105131268211724
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:05:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=e5ykv6NQ;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=GEGrnCOo;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a230355e35-901a108b-93cd-4e79-9b57-98b60b47a5fe-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796105133;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=PkvScgKGVhDtlL1YqMcfTTTYAK3cOCWIbFcZLlq1Oao=;
	b=e5ykv6NQ1EB7Dz8UWK2/vLf6GijCmHtqbbpEdHvjI9XAky/cfjP1SGCTdK3S2RNz
	TqDwlRueyPQm78InjCGVGVYYu4CtLFjeiTVH2THYd8/cLbhznDT/25kwT1Oq3yTVT+Q
	wCqYhVY0F0ZOd5896/O4kQis7UeYKvAaJy9TAr4g=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796105133;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=PkvScgKGVhDtlL1YqMcfTTTYAK3cOCWIbFcZLlq1Oao=;
	b=GEGrnCOoqJ7fZMI2dZzKGvxsALKD3fsk6lbzvvrNNkIDKZaW+2HNhYK5TN9yNd+b
	W85ferZUO8kgFNbCoK0aGZDZjlo/mE5Pi0zG8NOkpsfGLUcvYzxUaRQnDT6fsuXD4If
	oLod0DysTVfaUEnhgl/l+43oi8D/EjLCA/BYvCpA=
Content-Type: multipart/mixed; boundary="===============2212620738878333789=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Thejas Raj <thejas.raj@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] pseudo: upgrading to 1.99.3 FAILED
Message-ID: <010101a230355e35-901a108b-93cd-4e79-9b57-98b60b47a5fe-000000@us-west-2.amazonses.com>
Date: Tue, 1 Dec 2026 06:05:33 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.01-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 06:05:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251678

--===============2212620738878333789==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *pseudo* to *1.99.3* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-pseudo-upgrade-1.99.0-1.99.3.patch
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
From a7c76d2a2d74d4877423d931025c6430921e061e Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 1 Dec 2026 05:33:31 +0000
Subject: [PATCH] pseudo: upgrade 1.99.0 -> 1.99.3

Makefile.in: call this 1.99.3
test-glibc-symver: Add test for glibc version deps
ports/linux: pseudo_io_uring_seccomp: Fix strtol usage
AGENTS.md: Add rules around __isoc23_* funcs
Makefile.in: call this 1.99.2
Replace FASTOP with requests that don't wait for a reply
Send client requests over one shared datagram socket
pseudo_server: Log when running in a confined SELinux domain
ports/linux: Report SELinux as disabled under pseudo
README.security: Describe io_uring refusal and the host fallback
ports/linux: Refuse io_uring in the kernel rather than be bypassed by it
ports/linux/pseudo_wrappers: Report io_uring as unsupported in syscall()
openat2: Look at dirfd for an empty path
ports/linux: Pass an empty openat() path to the kernel
ports/linux: Wrap name_to_handle_at() and open_by_handle_at()
pseudo_client: Fail when the local state directory isn't writable
ports/linux/pseudo_wrappers: Fake seccomp strict mode in syscall()
ports/linux/pseudo_wrappers: Fake seccomp filters set by prctl()
test-seccomp: Check that seccomp is never really enabled
ports/linux/pseudo_wrappers: Report Landlock as unsupported
pseudo_client: Connect to the server without changing directory
test-landlock: Add a Landlock sandbox test
Wrap execvpe(), fexecve() and execveat()
wrappers: Don't re-block signals in nested wrapper calls
pseudo_util: Skip unneeded lstat calls when canonicalizing paths
configure: Fix the --enable-profiling default
doc: Update README and doc/ to match the code
configure: Require GCC 5 or later
ports/linux: Don't require <linux/mount.h>
pseudo.1: Update to match the current code
pseudo_util: Write the event log to PSEUDO_EVLOG_FILE
pseudo: List -p in the usage message
pseudo_util: Fix the date format in the event log dump
AGENTS.md: Add to assist future developers
pseudo_util: Make -v and numeric PSEUDO_DEBUG add debug flags
pseudo: Fix the -k severity option
pseudo_util: Store PSEUDO_SEVERITY as severity names
pseudo_server: Set highest_client to the new client when growing
pseudo_server: Lower highest_client when the highest client closes
configure: Fix --disable-* options
pseudo_server: Always use epoll
pseudo_server: Drop an idle client when out of file descriptors
pseudo_server: Skip events for clients closed earlier in the batch
ports/linux: Drop redundant PSEUDO_LINK_SYMLINK_BEHAVIOR override
ports/common/subports: Show the unknown OS name in the error
pseudo_util: Remove stale with_libpseudo() comment
Replace #if 0 strerror() debug messages with a comment
Remove unused #if 0 debug code
patches/yocto-older-glibc-symbols.patch: Update to latest YP version
ports: Let the port define how pseudo stats files
ports/unix: Remove guts overridden by the Linux port
ports: Remove PSEUDO_NO_REAL_AT_FUNCTIONS
test-parallel-ops: Add a parallel create/rename/link/chmod test
ports: check created files under the path lock before recording them
ports: hold the path lock in create and metadata wrappers
pseudo_client: serialize path changes across clients
Makefile.in: Declare 1.99.1
README.security: Add information specific to file/process security
test-chroot-proc-dev: Add /proc and /dev within a chroot test
test-proc-fd: Add a stale directory descriptor case
pseudo_client.h: remove dangling pseudo_client_fdpath declaration
pseudo_client: resolve /proc/<pid>/fd/<n> to the descriptor
makewrappers: Allow the wrapper architecture to be set for cross builds
makewrappers: Change 'Warning' to 'Info'
makewrappers: Don't generate unused _int paths with noignore_path
ports: Remove Darwin (macOS) support
test: Skip open_tree tests when the function or syscall is unavailable
ports/linux/guts: Fix uninitialized pseudo_path in open_tree wrappers
---
 .../pseudo/files/older-glibc-symbols.patch    | 57 -------------------
 meta/recipes-devtools/pseudo/pseudo_git.bb    |  5 +-
 2 files changed, 3 insertions(+), 59 deletions(-)
 delete mode 100644 meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch

diff --git a/meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch b/meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch
deleted file mode 100644
index f42b32b8d9..0000000000
--- a/meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-If we link against a newer glibc 2.34 and then try and our LD_PRELOAD is run against a
-binary on a host with an older libc, we see symbol errors since in glibc 2.34, pthread 
-and dl are merged into libc itself.
-
-We need to use the older form of linking so use glibc binaries from an older release
-to force this. We only use minimal symbols from these anyway.
-
-pthread_atfork is problematic, particularly on arm so use the internal glibc routine
-it maps too. This was always present in the main libc from 2.3.2 onwards.
-
-Yes this is horrible. Better solutions welcome.
-
-There is more info in the bug: [YOCTO #14521]
-
-Upstream-Status: Inappropriate [this patch is native and nativesdk]
-Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
-
-Tweak library search order, make prebuilt lib ahead of recipe lib
-Signed-off-by: Hongxu Jia <hongxu.jia@windriver.com>
----
- Makefile.in       | 2 +-
- pseudo_wrappers.c | 5 ++++-
- 2 files changed, 5 insertions(+), 2 deletions(-)
-
-diff --git a/Makefile.in b/Makefile.in
---- a/Makefile.in
-+++ b/Makefile.in
-@@ -120,7 +120,7 @@ $(PSEUDODB): pseudodb.o $(SHOBJS) $(DBOBJS) pseudo_ipc.o | $(BIN)
- libpseudo: $(LIBPSEUDO)
- 
- $(LIBPSEUDO): $(WRAPOBJS) pseudo_client.o pseudo_client_scanf.o pseudo_ipc.o $(SHOBJS) | $(LIB)
--	$(CC) $(CFLAGS) $(CFLAGS_PSEUDO) -shared -o $(LIBPSEUDO) \
-+	$(CC) $(CFLAGS)  -Lprebuilt/$(shell uname -m)-linux/lib/ $(CFLAGS_PSEUDO) -shared -o $(LIBPSEUDO) \
- 		pseudo_client.o pseudo_client_scanf.o pseudo_ipc.o \
- 		$(WRAPOBJS) $(SHOBJS) $(LDFLAGS) $(CLIENT_LDFLAGS)
- 
-diff --git a/pseudo_wrappers.c b/pseudo_wrappers.c
---- a/pseudo_wrappers.c
-+++ b/pseudo_wrappers.c
-@@ -100,10 +100,13 @@ static void libpseudo_atfork_child(void)
- 	pseudo_mutex_holder = 0;
- }
- 
-+extern void *__dso_handle;
-+extern int __register_atfork (void (*) (void), void (*) (void), void (*) (void), void *);
-+
- static void
- _libpseudo_init(void) {
- 	if (!_libpseudo_initted)
--		pthread_atfork(NULL, NULL, libpseudo_atfork_child);
-+		__register_atfork (NULL, NULL, libpseudo_atfork_child, &__dso_handle == NULL ? NULL : __dso_handle);
- 
- 	pseudo_getlock();
- 	pseudo_antimagic();
--- 
-2.27.0
-
diff --git a/meta/recipes-devtools/pseudo/pseudo_git.bb b/meta/recipes-devtools/pseudo/pseudo_git.bb
index f8903dbb63..7bcefc0204 100644
--- a/meta/recipes-devtools/pseudo/pseudo_git.bb
+++ b/meta/recipes-devtools/pseudo/pseudo_git.bb
@@ -4,6 +4,7 @@ SRC_URI = "git://git.yoctoproject.org/pseudo;branch=master;protocol=https \
            file://fallback-passwd \
            file://fallback-group \
            file://0001-makewrappers-Allow-the-wrapper-architecture-to-be-se.patch \
+           http://downloads.yoctoproject.org/mirror/sources/pseudo-prebuilt-2.33.tar.xz;subdir=${BB_GIT_DEFAULT_DESTSUFFIX}/prebuilt;name=prebuilt \
            "
 SRC_URI:append:class-native = " \
     http://downloads.yoctoproject.org/mirror/sources/pseudo-prebuilt-2.33.tar.xz;subdir=${BB_GIT_DEFAULT_DESTSUFFIX}/prebuilt;name=prebuilt \
@@ -13,8 +14,8 @@ SRC_URI:append:class-nativesdk = " \
     file://older-glibc-symbols.patch"
 SRC_URI[prebuilt.sha256sum] = "ed9f456856e9d86359f169f46a70ad7be4190d6040282b84c8d97b99072485aa"
 
-SRCREV = "75222afce8836d12e58b7e85c2dd6057518257a1"
-PV = "1.99.0+git"
+SRCREV = "c8277d3b5a2021e642b385c9a09c9f78c37a9c18"
+PV = "1.99.3"
 
 # largefile and 64bit time_t support adds these macros via compiler flags globally
 # remove them for pseudo since pseudo intercepts some of the functions which will be
-- 
2.47.1


--===============2212620738878333789==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemux86-64.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...
Summary: There were 2 ERROR messages, returning a non-zero exit code.
ERROR: /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/pseudo_git.bb: Unable to get checksum for nativesdk-pseudo SRC_URI entry older-glibc-symbols.patch: file could not be found
The following paths were searched:
/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/pseudo-1.99.3/poky/older-glibc-symbols.patch
/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/pseudo/poky/older-glibc-symbols.patch
/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/files/poky/older-glibc-symbols.patch
/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/pseudo-1.99.3/older-glibc-symbols.patch
/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/pseudo/older-glibc-symbols.patch
/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch
/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/pseudo-1.99.3/x86-64/older-glibc-symbols.patch
/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/pseudo/x86-64/older-glibc-symbols.patch
/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/files/x86-64/older-glibc-symbols.patch
/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/pseudo-1.99.3/older-glibc-symbols.patch
/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/pseudo/older-glibc-symbols.patch
/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch
ERROR: Parsing halted due to errors, see error messages above

--===============2212620738878333789==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="pseudo-changelog.txt"

Makefile.in: call this 1.99.3
test-glibc-symver: Add test for glibc version deps
ports/linux: pseudo_io_uring_seccomp: Fix strtol usage
AGENTS.md: Add rules around __isoc23_* funcs
Makefile.in: call this 1.99.2
Replace FASTOP with requests that don't wait for a reply
Send client requests over one shared datagram socket
pseudo_server: Log when running in a confined SELinux domain
ports/linux: Report SELinux as disabled under pseudo
README.security: Describe io_uring refusal and the host fallback
ports/linux: Refuse io_uring in the kernel rather than be bypassed by it
ports/linux/pseudo_wrappers: Report io_uring as unsupported in syscall()
openat2: Look at dirfd for an empty path
ports/linux: Pass an empty openat() path to the kernel
ports/linux: Wrap name_to_handle_at() and open_by_handle_at()
pseudo_client: Fail when the local state directory isn't writable
ports/linux/pseudo_wrappers: Fake seccomp strict mode in syscall()
ports/linux/pseudo_wrappers: Fake seccomp filters set by prctl()
test-seccomp: Check that seccomp is never really enabled
ports/linux/pseudo_wrappers: Report Landlock as unsupported
pseudo_client: Connect to the server without changing directory
test-landlock: Add a Landlock sandbox test
Wrap execvpe(), fexecve() and execveat()
wrappers: Don't re-block signals in nested wrapper calls
pseudo_util: Skip unneeded lstat calls when canonicalizing paths
configure: Fix the --enable-profiling default
doc: Update README and doc/ to match the code
configure: Require GCC 5 or later
ports/linux: Don't require <linux/mount.h>
pseudo.1: Update to match the current code
pseudo_util: Write the event log to PSEUDO_EVLOG_FILE
pseudo: List -p in the usage message
pseudo_util: Fix the date format in the event log dump
AGENTS.md: Add to assist future developers
pseudo_util: Make -v and numeric PSEUDO_DEBUG add debug flags
pseudo: Fix the -k severity option
pseudo_util: Store PSEUDO_SEVERITY as severity names
pseudo_server: Set highest_client to the new client when growing
pseudo_server: Lower highest_client when the highest client closes
configure: Fix --disable-* options
pseudo_server: Always use epoll
pseudo_server: Drop an idle client when out of file descriptors
pseudo_server: Skip events for clients closed earlier in the batch
ports/linux: Drop redundant PSEUDO_LINK_SYMLINK_BEHAVIOR override
ports/common/subports: Show the unknown OS name in the error
pseudo_util: Remove stale with_libpseudo() comment
Replace #if 0 strerror() debug messages with a comment
Remove unused #if 0 debug code
patches/yocto-older-glibc-symbols.patch: Update to latest YP version
ports: Let the port define how pseudo stats files
ports/unix: Remove guts overridden by the Linux port
ports: Remove PSEUDO_NO_REAL_AT_FUNCTIONS
test-parallel-ops: Add a parallel create/rename/link/chmod test
ports: check created files under the path lock before recording them
ports: hold the path lock in create and metadata wrappers
pseudo_client: serialize path changes across clients
Makefile.in: Declare 1.99.1
README.security: Add information specific to file/process security
test-chroot-proc-dev: Add /proc and /dev within a chroot test
test-proc-fd: Add a stale directory descriptor case
pseudo_client.h: remove dangling pseudo_client_fdpath declaration
pseudo_client: resolve /proc/<pid>/fd/<n> to the descriptor
makewrappers: Allow the wrapper architecture to be set for cross builds
makewrappers: Change 'Warning' to 'Info'
makewrappers: Don't generate unused _int paths with noignore_path
ports: Remove Darwin (macOS) support
test: Skip open_tree tests when the function or syscall is unavailable
ports/linux/guts: Fix uninitialized pseudo_path in open_tree wrappers

--===============2212620738878333789==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-pseudo-upgrade-1.99.0-1.99.3.patch"

RnJvbSBhN2M3NmQyYTJkNzRkNDg3NzQyM2Q5MzEwMjVjNjQzMDkyMWUwNjFlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMSBEZWMgMjAyNiAwNTozMzozMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHBz
ZXVkbzogdXBncmFkZSAxLjk5LjAgLT4gMS45OS4zCgpNYWtlZmlsZS5pbjogY2FsbCB0aGlzIDEu
OTkuMwp0ZXN0LWdsaWJjLXN5bXZlcjogQWRkIHRlc3QgZm9yIGdsaWJjIHZlcnNpb24gZGVwcwpw
b3J0cy9saW51eDogcHNldWRvX2lvX3VyaW5nX3NlY2NvbXA6IEZpeCBzdHJ0b2wgdXNhZ2UKQUdF
TlRTLm1kOiBBZGQgcnVsZXMgYXJvdW5kIF9faXNvYzIzXyogZnVuY3MKTWFrZWZpbGUuaW46IGNh
bGwgdGhpcyAxLjk5LjIKUmVwbGFjZSBGQVNUT1Agd2l0aCByZXF1ZXN0cyB0aGF0IGRvbid0IHdh
aXQgZm9yIGEgcmVwbHkKU2VuZCBjbGllbnQgcmVxdWVzdHMgb3ZlciBvbmUgc2hhcmVkIGRhdGFn
cmFtIHNvY2tldApwc2V1ZG9fc2VydmVyOiBMb2cgd2hlbiBydW5uaW5nIGluIGEgY29uZmluZWQg
U0VMaW51eCBkb21haW4KcG9ydHMvbGludXg6IFJlcG9ydCBTRUxpbnV4IGFzIGRpc2FibGVkIHVu
ZGVyIHBzZXVkbwpSRUFETUUuc2VjdXJpdHk6IERlc2NyaWJlIGlvX3VyaW5nIHJlZnVzYWwgYW5k
IHRoZSBob3N0IGZhbGxiYWNrCnBvcnRzL2xpbnV4OiBSZWZ1c2UgaW9fdXJpbmcgaW4gdGhlIGtl
cm5lbCByYXRoZXIgdGhhbiBiZSBieXBhc3NlZCBieSBpdApwb3J0cy9saW51eC9wc2V1ZG9fd3Jh
cHBlcnM6IFJlcG9ydCBpb191cmluZyBhcyB1bnN1cHBvcnRlZCBpbiBzeXNjYWxsKCkKb3BlbmF0
MjogTG9vayBhdCBkaXJmZCBmb3IgYW4gZW1wdHkgcGF0aApwb3J0cy9saW51eDogUGFzcyBhbiBl
bXB0eSBvcGVuYXQoKSBwYXRoIHRvIHRoZSBrZXJuZWwKcG9ydHMvbGludXg6IFdyYXAgbmFtZV90
b19oYW5kbGVfYXQoKSBhbmQgb3Blbl9ieV9oYW5kbGVfYXQoKQpwc2V1ZG9fY2xpZW50OiBGYWls
IHdoZW4gdGhlIGxvY2FsIHN0YXRlIGRpcmVjdG9yeSBpc24ndCB3cml0YWJsZQpwb3J0cy9saW51
eC9wc2V1ZG9fd3JhcHBlcnM6IEZha2Ugc2VjY29tcCBzdHJpY3QgbW9kZSBpbiBzeXNjYWxsKCkK
cG9ydHMvbGludXgvcHNldWRvX3dyYXBwZXJzOiBGYWtlIHNlY2NvbXAgZmlsdGVycyBzZXQgYnkg
cHJjdGwoKQp0ZXN0LXNlY2NvbXA6IENoZWNrIHRoYXQgc2VjY29tcCBpcyBuZXZlciByZWFsbHkg
ZW5hYmxlZApwb3J0cy9saW51eC9wc2V1ZG9fd3JhcHBlcnM6IFJlcG9ydCBMYW5kbG9jayBhcyB1
bnN1cHBvcnRlZApwc2V1ZG9fY2xpZW50OiBDb25uZWN0IHRvIHRoZSBzZXJ2ZXIgd2l0aG91dCBj
aGFuZ2luZyBkaXJlY3RvcnkKdGVzdC1sYW5kbG9jazogQWRkIGEgTGFuZGxvY2sgc2FuZGJveCB0
ZXN0CldyYXAgZXhlY3ZwZSgpLCBmZXhlY3ZlKCkgYW5kIGV4ZWN2ZWF0KCkKd3JhcHBlcnM6IERv
bid0IHJlLWJsb2NrIHNpZ25hbHMgaW4gbmVzdGVkIHdyYXBwZXIgY2FsbHMKcHNldWRvX3V0aWw6
IFNraXAgdW5uZWVkZWQgbHN0YXQgY2FsbHMgd2hlbiBjYW5vbmljYWxpemluZyBwYXRocwpjb25m
aWd1cmU6IEZpeCB0aGUgLS1lbmFibGUtcHJvZmlsaW5nIGRlZmF1bHQKZG9jOiBVcGRhdGUgUkVB
RE1FIGFuZCBkb2MvIHRvIG1hdGNoIHRoZSBjb2RlCmNvbmZpZ3VyZTogUmVxdWlyZSBHQ0MgNSBv
ciBsYXRlcgpwb3J0cy9saW51eDogRG9uJ3QgcmVxdWlyZSA8bGludXgvbW91bnQuaD4KcHNldWRv
LjE6IFVwZGF0ZSB0byBtYXRjaCB0aGUgY3VycmVudCBjb2RlCnBzZXVkb191dGlsOiBXcml0ZSB0
aGUgZXZlbnQgbG9nIHRvIFBTRVVET19FVkxPR19GSUxFCnBzZXVkbzogTGlzdCAtcCBpbiB0aGUg
dXNhZ2UgbWVzc2FnZQpwc2V1ZG9fdXRpbDogRml4IHRoZSBkYXRlIGZvcm1hdCBpbiB0aGUgZXZl
bnQgbG9nIGR1bXAKQUdFTlRTLm1kOiBBZGQgdG8gYXNzaXN0IGZ1dHVyZSBkZXZlbG9wZXJzCnBz
ZXVkb191dGlsOiBNYWtlIC12IGFuZCBudW1lcmljIFBTRVVET19ERUJVRyBhZGQgZGVidWcgZmxh
Z3MKcHNldWRvOiBGaXggdGhlIC1rIHNldmVyaXR5IG9wdGlvbgpwc2V1ZG9fdXRpbDogU3RvcmUg
UFNFVURPX1NFVkVSSVRZIGFzIHNldmVyaXR5IG5hbWVzCnBzZXVkb19zZXJ2ZXI6IFNldCBoaWdo
ZXN0X2NsaWVudCB0byB0aGUgbmV3IGNsaWVudCB3aGVuIGdyb3dpbmcKcHNldWRvX3NlcnZlcjog
TG93ZXIgaGlnaGVzdF9jbGllbnQgd2hlbiB0aGUgaGlnaGVzdCBjbGllbnQgY2xvc2VzCmNvbmZp
Z3VyZTogRml4IC0tZGlzYWJsZS0qIG9wdGlvbnMKcHNldWRvX3NlcnZlcjogQWx3YXlzIHVzZSBl
cG9sbApwc2V1ZG9fc2VydmVyOiBEcm9wIGFuIGlkbGUgY2xpZW50IHdoZW4gb3V0IG9mIGZpbGUg
ZGVzY3JpcHRvcnMKcHNldWRvX3NlcnZlcjogU2tpcCBldmVudHMgZm9yIGNsaWVudHMgY2xvc2Vk
IGVhcmxpZXIgaW4gdGhlIGJhdGNoCnBvcnRzL2xpbnV4OiBEcm9wIHJlZHVuZGFudCBQU0VVRE9f
TElOS19TWU1MSU5LX0JFSEFWSU9SIG92ZXJyaWRlCnBvcnRzL2NvbW1vbi9zdWJwb3J0czogU2hv
dyB0aGUgdW5rbm93biBPUyBuYW1lIGluIHRoZSBlcnJvcgpwc2V1ZG9fdXRpbDogUmVtb3ZlIHN0
YWxlIHdpdGhfbGlicHNldWRvKCkgY29tbWVudApSZXBsYWNlICNpZiAwIHN0cmVycm9yKCkgZGVi
dWcgbWVzc2FnZXMgd2l0aCBhIGNvbW1lbnQKUmVtb3ZlIHVudXNlZCAjaWYgMCBkZWJ1ZyBjb2Rl
CnBhdGNoZXMveW9jdG8tb2xkZXItZ2xpYmMtc3ltYm9scy5wYXRjaDogVXBkYXRlIHRvIGxhdGVz
dCBZUCB2ZXJzaW9uCnBvcnRzOiBMZXQgdGhlIHBvcnQgZGVmaW5lIGhvdyBwc2V1ZG8gc3RhdHMg
ZmlsZXMKcG9ydHMvdW5peDogUmVtb3ZlIGd1dHMgb3ZlcnJpZGRlbiBieSB0aGUgTGludXggcG9y
dApwb3J0czogUmVtb3ZlIFBTRVVET19OT19SRUFMX0FUX0ZVTkNUSU9OUwp0ZXN0LXBhcmFsbGVs
LW9wczogQWRkIGEgcGFyYWxsZWwgY3JlYXRlL3JlbmFtZS9saW5rL2NobW9kIHRlc3QKcG9ydHM6
IGNoZWNrIGNyZWF0ZWQgZmlsZXMgdW5kZXIgdGhlIHBhdGggbG9jayBiZWZvcmUgcmVjb3JkaW5n
IHRoZW0KcG9ydHM6IGhvbGQgdGhlIHBhdGggbG9jayBpbiBjcmVhdGUgYW5kIG1ldGFkYXRhIHdy
YXBwZXJzCnBzZXVkb19jbGllbnQ6IHNlcmlhbGl6ZSBwYXRoIGNoYW5nZXMgYWNyb3NzIGNsaWVu
dHMKTWFrZWZpbGUuaW46IERlY2xhcmUgMS45OS4xClJFQURNRS5zZWN1cml0eTogQWRkIGluZm9y
bWF0aW9uIHNwZWNpZmljIHRvIGZpbGUvcHJvY2VzcyBzZWN1cml0eQp0ZXN0LWNocm9vdC1wcm9j
LWRldjogQWRkIC9wcm9jIGFuZCAvZGV2IHdpdGhpbiBhIGNocm9vdCB0ZXN0CnRlc3QtcHJvYy1m
ZDogQWRkIGEgc3RhbGUgZGlyZWN0b3J5IGRlc2NyaXB0b3IgY2FzZQpwc2V1ZG9fY2xpZW50Lmg6
IHJlbW92ZSBkYW5nbGluZyBwc2V1ZG9fY2xpZW50X2ZkcGF0aCBkZWNsYXJhdGlvbgpwc2V1ZG9f
Y2xpZW50OiByZXNvbHZlIC9wcm9jLzxwaWQ+L2ZkLzxuPiB0byB0aGUgZGVzY3JpcHRvcgptYWtl
d3JhcHBlcnM6IEFsbG93IHRoZSB3cmFwcGVyIGFyY2hpdGVjdHVyZSB0byBiZSBzZXQgZm9yIGNy
b3NzIGJ1aWxkcwptYWtld3JhcHBlcnM6IENoYW5nZSAnV2FybmluZycgdG8gJ0luZm8nCm1ha2V3
cmFwcGVyczogRG9uJ3QgZ2VuZXJhdGUgdW51c2VkIF9pbnQgcGF0aHMgd2l0aCBub2lnbm9yZV9w
YXRoCnBvcnRzOiBSZW1vdmUgRGFyd2luIChtYWNPUykgc3VwcG9ydAp0ZXN0OiBTa2lwIG9wZW5f
dHJlZSB0ZXN0cyB3aGVuIHRoZSBmdW5jdGlvbiBvciBzeXNjYWxsIGlzIHVuYXZhaWxhYmxlCnBv
cnRzL2xpbnV4L2d1dHM6IEZpeCB1bmluaXRpYWxpemVkIHBzZXVkb19wYXRoIGluIG9wZW5fdHJl
ZSB3cmFwcGVycwotLS0KIC4uLi9wc2V1ZG8vZmlsZXMvb2xkZXItZ2xpYmMtc3ltYm9scy5wYXRj
aCAgICB8IDU3IC0tLS0tLS0tLS0tLS0tLS0tLS0KIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9wc2V1
ZG8vcHNldWRvX2dpdC5iYiAgICB8ICA1ICstCiAyIGZpbGVzIGNoYW5nZWQsIDMgaW5zZXJ0aW9u
cygrKSwgNTkgZGVsZXRpb25zKC0pCiBkZWxldGUgbW9kZSAxMDA2NDQgbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3BzZXVkby9maWxlcy9vbGRlci1nbGliYy1zeW1ib2xzLnBhdGNoCgpkaWZmIC0tZ2l0
IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3BzZXVkby9maWxlcy9vbGRlci1nbGliYy1zeW1ib2xz
LnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3BzZXVkby9maWxlcy9vbGRlci1nbGliYy1z
eW1ib2xzLnBhdGNoCmRlbGV0ZWQgZmlsZSBtb2RlIDEwMDY0NAppbmRleCBmNDJiMzJiOGQ5Li4w
MDAwMDAwMDAwCi0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9wc2V1ZG8vZmlsZXMvb2xkZXIt
Z2xpYmMtc3ltYm9scy5wYXRjaAorKysgL2Rldi9udWxsCkBAIC0xLDU3ICswLDAgQEAKLUlmIHdl
IGxpbmsgYWdhaW5zdCBhIG5ld2VyIGdsaWJjIDIuMzQgYW5kIHRoZW4gdHJ5IGFuZCBvdXIgTERf
UFJFTE9BRCBpcyBydW4gYWdhaW5zdCBhCi1iaW5hcnkgb24gYSBob3N0IHdpdGggYW4gb2xkZXIg
bGliYywgd2Ugc2VlIHN5bWJvbCBlcnJvcnMgc2luY2UgaW4gZ2xpYmMgMi4zNCwgcHRocmVhZCAK
LWFuZCBkbCBhcmUgbWVyZ2VkIGludG8gbGliYyBpdHNlbGYuCi0KLVdlIG5lZWQgdG8gdXNlIHRo
ZSBvbGRlciBmb3JtIG9mIGxpbmtpbmcgc28gdXNlIGdsaWJjIGJpbmFyaWVzIGZyb20gYW4gb2xk
ZXIgcmVsZWFzZQotdG8gZm9yY2UgdGhpcy4gV2Ugb25seSB1c2UgbWluaW1hbCBzeW1ib2xzIGZy
b20gdGhlc2UgYW55d2F5LgotCi1wdGhyZWFkX2F0Zm9yayBpcyBwcm9ibGVtYXRpYywgcGFydGlj
dWxhcmx5IG9uIGFybSBzbyB1c2UgdGhlIGludGVybmFsIGdsaWJjIHJvdXRpbmUKLWl0IG1hcHMg
dG9vLiBUaGlzIHdhcyBhbHdheXMgcHJlc2VudCBpbiB0aGUgbWFpbiBsaWJjIGZyb20gMi4zLjIg
b253YXJkcy4KLQotWWVzIHRoaXMgaXMgaG9ycmlibGUuIEJldHRlciBzb2x1dGlvbnMgd2VsY29t
ZS4KLQotVGhlcmUgaXMgbW9yZSBpbmZvIGluIHRoZSBidWc6IFtZT0NUTyAjMTQ1MjFdCi0KLVVw
c3RyZWFtLVN0YXR1czogSW5hcHByb3ByaWF0ZSBbdGhpcyBwYXRjaCBpcyBuYXRpdmUgYW5kIG5h
dGl2ZXNka10KLVNpZ25lZC1vZmYtYnk6IFJpY2hhcmQgUHVyZGllIDxyaWNoYXJkLnB1cmRpZUBs
aW51eGZvdW5kYXRpb24ub3JnPgotCi1Ud2VhayBsaWJyYXJ5IHNlYXJjaCBvcmRlciwgbWFrZSBw
cmVidWlsdCBsaWIgYWhlYWQgb2YgcmVjaXBlIGxpYgotU2lnbmVkLW9mZi1ieTogSG9uZ3h1IEpp
YSA8aG9uZ3h1LmppYUB3aW5kcml2ZXIuY29tPgotLS0tCi0gTWFrZWZpbGUuaW4gICAgICAgfCAy
ICstCi0gcHNldWRvX3dyYXBwZXJzLmMgfCA1ICsrKystCi0gMiBmaWxlcyBjaGFuZ2VkLCA1IGlu
c2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCi0KLWRpZmYgLS1naXQgYS9NYWtlZmlsZS5pbiBi
L01ha2VmaWxlLmluCi0tLS0gYS9NYWtlZmlsZS5pbgotKysrIGIvTWFrZWZpbGUuaW4KLUBAIC0x
MjAsNyArMTIwLDcgQEAgJChQU0VVRE9EQik6IHBzZXVkb2RiLm8gJChTSE9CSlMpICQoREJPQkpT
KSBwc2V1ZG9faXBjLm8gfCAkKEJJTikKLSBsaWJwc2V1ZG86ICQoTElCUFNFVURPKQotIAotICQo
TElCUFNFVURPKTogJChXUkFQT0JKUykgcHNldWRvX2NsaWVudC5vIHBzZXVkb19jbGllbnRfc2Nh
bmYubyBwc2V1ZG9faXBjLm8gJChTSE9CSlMpIHwgJChMSUIpCi0tCSQoQ0MpICQoQ0ZMQUdTKSAk
KENGTEFHU19QU0VVRE8pIC1zaGFyZWQgLW8gJChMSUJQU0VVRE8pIFwKLSsJJChDQykgJChDRkxB
R1MpICAtTHByZWJ1aWx0LyQoc2hlbGwgdW5hbWUgLW0pLWxpbnV4L2xpYi8gJChDRkxBR1NfUFNF
VURPKSAtc2hhcmVkIC1vICQoTElCUFNFVURPKSBcCi0gCQlwc2V1ZG9fY2xpZW50Lm8gcHNldWRv
X2NsaWVudF9zY2FuZi5vIHBzZXVkb19pcGMubyBcCi0gCQkkKFdSQVBPQkpTKSAkKFNIT0JKUykg
JChMREZMQUdTKSAkKENMSUVOVF9MREZMQUdTKQotIAotZGlmZiAtLWdpdCBhL3BzZXVkb193cmFw
cGVycy5jIGIvcHNldWRvX3dyYXBwZXJzLmMKLS0tLSBhL3BzZXVkb193cmFwcGVycy5jCi0rKysg
Yi9wc2V1ZG9fd3JhcHBlcnMuYwotQEAgLTEwMCwxMCArMTAwLDEzIEBAIHN0YXRpYyB2b2lkIGxp
YnBzZXVkb19hdGZvcmtfY2hpbGQodm9pZCkKLSAJcHNldWRvX211dGV4X2hvbGRlciA9IDA7Ci0g
fQotIAotK2V4dGVybiB2b2lkICpfX2Rzb19oYW5kbGU7Ci0rZXh0ZXJuIGludCBfX3JlZ2lzdGVy
X2F0Zm9yayAodm9pZCAoKikgKHZvaWQpLCB2b2lkICgqKSAodm9pZCksIHZvaWQgKCopICh2b2lk
KSwgdm9pZCAqKTsKLSsKLSBzdGF0aWMgdm9pZAotIF9saWJwc2V1ZG9faW5pdCh2b2lkKSB7Ci0g
CWlmICghX2xpYnBzZXVkb19pbml0dGVkKQotLQkJcHRocmVhZF9hdGZvcmsoTlVMTCwgTlVMTCwg
bGlicHNldWRvX2F0Zm9ya19jaGlsZCk7Ci0rCQlfX3JlZ2lzdGVyX2F0Zm9yayAoTlVMTCwgTlVM
TCwgbGlicHNldWRvX2F0Zm9ya19jaGlsZCwgJl9fZHNvX2hhbmRsZSA9PSBOVUxMID8gTlVMTCA6
IF9fZHNvX2hhbmRsZSk7Ci0gCi0gCXBzZXVkb19nZXRsb2NrKCk7Ci0gCXBzZXVkb19hbnRpbWFn
aWMoKTsKLS0tIAotMi4yNy4wCi0KZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9w
c2V1ZG8vcHNldWRvX2dpdC5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9wc2V1ZG8vcHNldWRv
X2dpdC5iYgppbmRleCBmODkwM2RiYjYzLi43YmNlZmMwMjA0IDEwMDY0NAotLS0gYS9tZXRhL3Jl
Y2lwZXMtZGV2dG9vbHMvcHNldWRvL3BzZXVkb19naXQuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3BzZXVkby9wc2V1ZG9fZ2l0LmJiCkBAIC00LDYgKzQsNyBAQCBTUkNfVVJJID0gImdp
dDovL2dpdC55b2N0b3Byb2plY3Qub3JnL3BzZXVkbzticmFuY2g9bWFzdGVyO3Byb3RvY29sPWh0
dHBzIFwKICAgICAgICAgICAgZmlsZTovL2ZhbGxiYWNrLXBhc3N3ZCBcCiAgICAgICAgICAgIGZp
bGU6Ly9mYWxsYmFjay1ncm91cCBcCiAgICAgICAgICAgIGZpbGU6Ly8wMDAxLW1ha2V3cmFwcGVy
cy1BbGxvdy10aGUtd3JhcHBlci1hcmNoaXRlY3R1cmUtdG8tYmUtc2UucGF0Y2ggXAorICAgICAg
ICAgICBodHRwOi8vZG93bmxvYWRzLnlvY3RvcHJvamVjdC5vcmcvbWlycm9yL3NvdXJjZXMvcHNl
dWRvLXByZWJ1aWx0LTIuMzMudGFyLnh6O3N1YmRpcj0ke0JCX0dJVF9ERUZBVUxUX0RFU1RTVUZG
SVh9L3ByZWJ1aWx0O25hbWU9cHJlYnVpbHQgXAogICAgICAgICAgICAiCiBTUkNfVVJJOmFwcGVu
ZDpjbGFzcy1uYXRpdmUgPSAiIFwKICAgICBodHRwOi8vZG93bmxvYWRzLnlvY3RvcHJvamVjdC5v
cmcvbWlycm9yL3NvdXJjZXMvcHNldWRvLXByZWJ1aWx0LTIuMzMudGFyLnh6O3N1YmRpcj0ke0JC
X0dJVF9ERUZBVUxUX0RFU1RTVUZGSVh9L3ByZWJ1aWx0O25hbWU9cHJlYnVpbHQgXApAQCAtMTMs
OCArMTQsOCBAQCBTUkNfVVJJOmFwcGVuZDpjbGFzcy1uYXRpdmVzZGsgPSAiIFwKICAgICBmaWxl
Oi8vb2xkZXItZ2xpYmMtc3ltYm9scy5wYXRjaCIKIFNSQ19VUklbcHJlYnVpbHQuc2hhMjU2c3Vt
XSA9ICJlZDlmNDU2ODU2ZTlkODYzNTlmMTY5ZjQ2YTcwYWQ3YmU0MTkwZDYwNDAyODJiODRjOGQ5
N2I5OTA3MjQ4NWFhIgogCi1TUkNSRVYgPSAiNzUyMjJhZmNlODgzNmQxMmU1OGI3ZTg1YzJkZDYw
NTc1MTgyNTdhMSIKLVBWID0gIjEuOTkuMCtnaXQiCitTUkNSRVYgPSAiYzgyNzdkM2I1YTIwMjFl
NjQyYjM4NWM5YTA5YzlmNzhjMzdhOWMxOCIKK1BWID0gIjEuOTkuMyIKIAogIyBsYXJnZWZpbGUg
YW5kIDY0Yml0IHRpbWVfdCBzdXBwb3J0IGFkZHMgdGhlc2UgbWFjcm9zIHZpYSBjb21waWxlciBm
bGFncyBnbG9iYWxseQogIyByZW1vdmUgdGhlbSBmb3IgcHNldWRvIHNpbmNlIHBzZXVkbyBpbnRl
cmNlcHRzIHNvbWUgb2YgdGhlIGZ1bmN0aW9ucyB3aGljaCB3aWxsIGJlCi0tIAoyLjQ3LjEKCg==

--===============2212620738878333789==--
