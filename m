Received: from gate.crashing.org (gate.crashing.org [63.228.1.57])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18943.1796151241749010037
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 10:54:02 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: kernel.crashing.org, ip: 63.228.1.57, mailfrom: mark.hatle@kernel.crashing.org)
Received: from kernel.crashing.org (70-99-78-136.nuveramail.net [70.99.78.136] (may be forged))
	by gate.crashing.org (8.18.1/8.18.1/Debian-2) with ESMTP id 6B1Is0De2263170
	for <openembedded-core@lists.openembedded.org>; Tue, 1 Dec 2026 12:54:00 -0600
Received: from [192.168.2.97] ([192.168.2.97])
	by kernel.crashing.org (8.14.7/8.14.7) with ESMTP id 6B1Is0Kd023208
	for <openembedded-core@lists.openembedded.org>; Tue, 1 Dec 2026 12:54:00 -0600
Message-ID: <23140841-bb03-4edf-b97a-039428d5f9d2@kernel.crashing.org>
Date: Tue, 1 Dec 2026 12:54:00 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [AUH] pseudo: upgrading to 1.99.3 FAILED
To: openembedded-core@lists.openembedded.org
References: <010101a230355e35-901a108b-93cd-4e79-9b57-98b60b47a5fe-000000@us-west-2.amazonses.com>
Content-Language: en-US
From: Mark Hatle <mark.hatle@kernel.crashing.org>
In-Reply-To: <010101a230355e35-901a108b-93cd-4e79-9b57-98b60b47a5fe-000000@us-west-2.amazonses.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 18:54:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251772

A pull request to upgrade pseudo to 1.99.3 has already been sent.

--Mark

On 12/1/26 12:05 AM, Auto Upgrade Helper via openembedded-core wrote:
> Hello,
> 
> this email is a notification from the Auto Upgrade Helper
> that the automatic attempt to upgrade the recipe(s) *pseudo* to *1.99.3* has Failed(do_compile).
> 
> Detailed error information:
> 
> do_compile failed
> 
> 
> 
> Next steps:
>      - apply the patch: git am 0001-pseudo-upgrade-1.99.0-1.99.3.patch
>      - check the changes to upstream patches and summarize them in the commit message,
>      - compile an image that contains the package
>      - perform some basic sanity tests
>      - amend the patch and sign it off: git commit -s --reset-author --amend
>      - send it to the appropriate mailing list
> 
> Alternatively, if you believe the recipe should not be upgraded at this time,
> you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
> automatic upgrades would no longer be attempted.
> 
> Please review the attached files for further information and build/update failures.
> Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler
> 
> Regards,
> The Upgrade Helper
> 
> -- >8 --
>>From a7c76d2a2d74d4877423d931025c6430921e061e Mon Sep 17 00:00:00 2001
> From: Upgrade Helper <auh@yoctoproject.org>
> Date: Tue, 1 Dec 2026 05:33:31 +0000
> Subject: [PATCH] pseudo: upgrade 1.99.0 -> 1.99.3
> 
> Makefile.in: call this 1.99.3
> test-glibc-symver: Add test for glibc version deps
> ports/linux: pseudo_io_uring_seccomp: Fix strtol usage
> AGENTS.md: Add rules around __isoc23_* funcs
> Makefile.in: call this 1.99.2
> Replace FASTOP with requests that don't wait for a reply
> Send client requests over one shared datagram socket
> pseudo_server: Log when running in a confined SELinux domain
> ports/linux: Report SELinux as disabled under pseudo
> README.security: Describe io_uring refusal and the host fallback
> ports/linux: Refuse io_uring in the kernel rather than be bypassed by it
> ports/linux/pseudo_wrappers: Report io_uring as unsupported in syscall()
> openat2: Look at dirfd for an empty path
> ports/linux: Pass an empty openat() path to the kernel
> ports/linux: Wrap name_to_handle_at() and open_by_handle_at()
> pseudo_client: Fail when the local state directory isn't writable
> ports/linux/pseudo_wrappers: Fake seccomp strict mode in syscall()
> ports/linux/pseudo_wrappers: Fake seccomp filters set by prctl()
> test-seccomp: Check that seccomp is never really enabled
> ports/linux/pseudo_wrappers: Report Landlock as unsupported
> pseudo_client: Connect to the server without changing directory
> test-landlock: Add a Landlock sandbox test
> Wrap execvpe(), fexecve() and execveat()
> wrappers: Don't re-block signals in nested wrapper calls
> pseudo_util: Skip unneeded lstat calls when canonicalizing paths
> configure: Fix the --enable-profiling default
> doc: Update README and doc/ to match the code
> configure: Require GCC 5 or later
> ports/linux: Don't require <linux/mount.h>
> pseudo.1: Update to match the current code
> pseudo_util: Write the event log to PSEUDO_EVLOG_FILE
> pseudo: List -p in the usage message
> pseudo_util: Fix the date format in the event log dump
> AGENTS.md: Add to assist future developers
> pseudo_util: Make -v and numeric PSEUDO_DEBUG add debug flags
> pseudo: Fix the -k severity option
> pseudo_util: Store PSEUDO_SEVERITY as severity names
> pseudo_server: Set highest_client to the new client when growing
> pseudo_server: Lower highest_client when the highest client closes
> configure: Fix --disable-* options
> pseudo_server: Always use epoll
> pseudo_server: Drop an idle client when out of file descriptors
> pseudo_server: Skip events for clients closed earlier in the batch
> ports/linux: Drop redundant PSEUDO_LINK_SYMLINK_BEHAVIOR override
> ports/common/subports: Show the unknown OS name in the error
> pseudo_util: Remove stale with_libpseudo() comment
> Replace #if 0 strerror() debug messages with a comment
> Remove unused #if 0 debug code
> patches/yocto-older-glibc-symbols.patch: Update to latest YP version
> ports: Let the port define how pseudo stats files
> ports/unix: Remove guts overridden by the Linux port
> ports: Remove PSEUDO_NO_REAL_AT_FUNCTIONS
> test-parallel-ops: Add a parallel create/rename/link/chmod test
> ports: check created files under the path lock before recording them
> ports: hold the path lock in create and metadata wrappers
> pseudo_client: serialize path changes across clients
> Makefile.in: Declare 1.99.1
> README.security: Add information specific to file/process security
> test-chroot-proc-dev: Add /proc and /dev within a chroot test
> test-proc-fd: Add a stale directory descriptor case
> pseudo_client.h: remove dangling pseudo_client_fdpath declaration
> pseudo_client: resolve /proc/<pid>/fd/<n> to the descriptor
> makewrappers: Allow the wrapper architecture to be set for cross builds
> makewrappers: Change 'Warning' to 'Info'
> makewrappers: Don't generate unused _int paths with noignore_path
> ports: Remove Darwin (macOS) support
> test: Skip open_tree tests when the function or syscall is unavailable
> ports/linux/guts: Fix uninitialized pseudo_path in open_tree wrappers
> ---
>   .../pseudo/files/older-glibc-symbols.patch    | 57 -------------------
>   meta/recipes-devtools/pseudo/pseudo_git.bb    |  5 +-
>   2 files changed, 3 insertions(+), 59 deletions(-)
>   delete mode 100644 meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch
> 
> diff --git a/meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch b/meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch
> deleted file mode 100644
> index f42b32b8d9..0000000000
> --- a/meta/recipes-devtools/pseudo/files/older-glibc-symbols.patch
> +++ /dev/null
> @@ -1,57 +0,0 @@
> -If we link against a newer glibc 2.34 and then try and our LD_PRELOAD is run against a
> -binary on a host with an older libc, we see symbol errors since in glibc 2.34, pthread
> -and dl are merged into libc itself.
> -
> -We need to use the older form of linking so use glibc binaries from an older release
> -to force this. We only use minimal symbols from these anyway.
> -
> -pthread_atfork is problematic, particularly on arm so use the internal glibc routine
> -it maps too. This was always present in the main libc from 2.3.2 onwards.
> -
> -Yes this is horrible. Better solutions welcome.
> -
> -There is more info in the bug: [YOCTO #14521]
> -
> -Upstream-Status: Inappropriate [this patch is native and nativesdk]
> -Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> -
> -Tweak library search order, make prebuilt lib ahead of recipe lib
> -Signed-off-by: Hongxu Jia <hongxu.jia@windriver.com>
> ----
> - Makefile.in       | 2 +-
> - pseudo_wrappers.c | 5 ++++-
> - 2 files changed, 5 insertions(+), 2 deletions(-)
> -
> -diff --git a/Makefile.in b/Makefile.in
> ---- a/Makefile.in
> -+++ b/Makefile.in
> -@@ -120,7 +120,7 @@ $(PSEUDODB): pseudodb.o $(SHOBJS) $(DBOBJS) pseudo_ipc.o | $(BIN)
> - libpseudo: $(LIBPSEUDO)
> -
> - $(LIBPSEUDO): $(WRAPOBJS) pseudo_client.o pseudo_client_scanf.o pseudo_ipc.o $(SHOBJS) | $(LIB)
> --	$(CC) $(CFLAGS) $(CFLAGS_PSEUDO) -shared -o $(LIBPSEUDO) \
> -+	$(CC) $(CFLAGS)  -Lprebuilt/$(shell uname -m)-linux/lib/ $(CFLAGS_PSEUDO) -shared -o $(LIBPSEUDO) \
> - 		pseudo_client.o pseudo_client_scanf.o pseudo_ipc.o \
> - 		$(WRAPOBJS) $(SHOBJS) $(LDFLAGS) $(CLIENT_LDFLAGS)
> -
> -diff --git a/pseudo_wrappers.c b/pseudo_wrappers.c
> ---- a/pseudo_wrappers.c
> -+++ b/pseudo_wrappers.c
> -@@ -100,10 +100,13 @@ static void libpseudo_atfork_child(void)
> - 	pseudo_mutex_holder = 0;
> - }
> -
> -+extern void *__dso_handle;
> -+extern int __register_atfork (void (*) (void), void (*) (void), void (*) (void), void *);
> -+
> - static void
> - _libpseudo_init(void) {
> - 	if (!_libpseudo_initted)
> --		pthread_atfork(NULL, NULL, libpseudo_atfork_child);
> -+		__register_atfork (NULL, NULL, libpseudo_atfork_child, &__dso_handle == NULL ? NULL : __dso_handle);
> -
> - 	pseudo_getlock();
> - 	pseudo_antimagic();
> ---
> -2.27.0
> -
> diff --git a/meta/recipes-devtools/pseudo/pseudo_git.bb b/meta/recipes-devtools/pseudo/pseudo_git.bb
> index f8903dbb63..7bcefc0204 100644
> --- a/meta/recipes-devtools/pseudo/pseudo_git.bb
> +++ b/meta/recipes-devtools/pseudo/pseudo_git.bb
> @@ -4,6 +4,7 @@ SRC_URI = "git://git.yoctoproject.org/pseudo;branch=master;protocol=https \
>              file://fallback-passwd \
>              file://fallback-group \
>              file://0001-makewrappers-Allow-the-wrapper-architecture-to-be-se.patch \
> +           http://downloads.yoctoproject.org/mirror/sources/pseudo-prebuilt-2.33.tar.xz;subdir=${BB_GIT_DEFAULT_DESTSUFFIX}/prebuilt;name=prebuilt \
>              "
>   SRC_URI:append:class-native = " \
>       http://downloads.yoctoproject.org/mirror/sources/pseudo-prebuilt-2.33.tar.xz;subdir=${BB_GIT_DEFAULT_DESTSUFFIX}/prebuilt;name=prebuilt \
> @@ -13,8 +14,8 @@ SRC_URI:append:class-nativesdk = " \
>       file://older-glibc-symbols.patch"
>   SRC_URI[prebuilt.sha256sum] = "ed9f456856e9d86359f169f46a70ad7be4190d6040282b84c8d97b99072485aa"
>   
> -SRCREV = "75222afce8836d12e58b7e85c2dd6057518257a1"
> -PV = "1.99.0+git"
> +SRCREV = "c8277d3b5a2021e642b385c9a09c9f78c37a9c18"
> +PV = "1.99.3"
>   
>   # largefile and 64bit time_t support adds these macros via compiler flags globally
>   # remove them for pseudo since pseudo intercepts some of the functions which will be
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#251678): https://lists.openembedded.org/g/openembedded-core/message/251678
> Mute This Topic: https://lists.openembedded.org/mt/122530334/3616948
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [mark.hatle@kernel.crashing.org]
> -=-=-=-=-=-=-=-=-=-=-=-
> 
