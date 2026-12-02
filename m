Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31388.1796196164122659620
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 23:22:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Qnkh3qV2;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Ds9BDMIq;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a235a25ebb-c7851f5c-350a-45c2-8aeb-47c91eece692-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796196163;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=kPLILMcpYsuN9emKbg7Wk+hqKKhVPDsVuWVcWD34wgM=;
	b=Qnkh3qV2S94nyy45MeIyeIfxR58Z8ER/pYk087HTTeMZhNhlbABzYTOHJxje3Csu
	NYBvAfTDj9gX+avYRq3A8oMDTPrPUVGxuXKiwUEEUY5tqku5J2lAygd2QTCidKGpUWV
	/KszgQjBLYbmY/0YLXxQSBO9cr4kUBzn0Tbu0qgE=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796196163;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=kPLILMcpYsuN9emKbg7Wk+hqKKhVPDsVuWVcWD34wgM=;
	b=Ds9BDMIq06NV43/O1etNnwtKxQnasAZqCvO4BLfKqyJYqdgctT02YVaz0PasQiWW
	qJHYqdpjOvlBnXyHa771Z0ZmJlEdnE3U5kIhD13sALrwlzhEmmA8gA/Fm918AUxFAnn
	zI5TZfsYHi98yt6eyiPrdzh+x0iRHelNYoLBLmcM=
Content-Type: multipart/mixed; boundary="===============8204556473054400213=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Kris Gavvala <kris.gavvala@windriver.com>, 
	Kris Gavvala <kris.gavvala@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libcap-ng,libcap-ng-python: upgrading to 1.0 SUCCEEDED
Message-ID: <010101a235a25ebb-c7851f5c-350a-45c2-8aeb-47c91eece692-000000@us-west-2.amazonses.com>
Date: Wed, 2 Dec 2026 07:22:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.02-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 07:22:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251789

--===============8204556473054400213==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libcap-ng,libcap-ng-python* to *1.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libcap-ng-libcap-ng-python-upgrade-0.9.6-1.0.patch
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
From 8464345ec7d25502ab7bcf8690d52c450c17f31a Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 2 Dec 2026 05:26:27 +0000
Subject: [PATCH] libcap-ng,libcap-ng-python: upgrade 0.9.6 -> 1.0

1.0
- fix IPv6 procfs address decoding in netcap
- fix UTF8 text wrapping
- Correct capng_apply_caps_fd behavior
- Fix cap-audit command lookup when PATH is empty or unset
- Preserve the effective flag when writing V1 file capabilities
- Fix capng_get_caps_process reporting success after a bounding-set read failure
- Report retained permitted capabilities consistently in pscap and netcap
- Fix netcap skipping processes with short names
- Fix user namespace detection in cap-audit capability checks
- Preserve cap-audit tracing when the main thread exits or a worker calls exec
- Fix cap-audit task cleanup on newer kernels
- Honor supplementary group DROP precedence in capng_change_id
- Escape terminal controls in filecap pathnames and utility output
- Prevent false capset evidence from corrupting cap-audit recommendations
- Detect compat-ABI capset calls and phase transitions in cap-audit
- Fix malformed UTF-8 handling and preserve Unicode metadata in netcap JSON
- Fail if another thread's bounding or ambient capabilities cannot be read
- Invalidate the previous capability snapshot when capget fails
- Fix cap-audit JSON output for executable names containing invalid UTF-8
- Add on-demand tests to verify kernel interaction. tests/privileged/README.md
- Fix Python capng_updatev calls that fill every optional argument
- Prevent filecap from writing partial capability sets after a staging error
- Preserve configured ambient capabilities in cap-audit service recommendations
- Report incomplete cap-audit traces, return status 2, and withhold advice
- Separate cap-audit JSON/YAML output from workload and diagnostic messages
- Add namespace scope and recommendation eligibility to cap-audit JSON/YAML
- Report unknown privilege state and incomplete inspections in netcap advanced
- Use effective UID for netcap's non-root status and report both UIDs
- Fix cap-audit YAML output for executable names with control characters
- Mark cap-audit traces incomplete for capabilities newer than its build
- Reject systemd specifiers and ${NAME} in cap-audit --service ExecStart
- Keep DynamicUser in cap-audit service advice instead of naming nobody
- Report the actual error when cap-audit aborts a target launch
- Enforce NoNewPrivileges for DynamicUser services in cap-audit --service
- Add capng_last_cap to report the running kernel's highest capability
- Add capng_update_list for counted updates in C and Python
- Add CAPNG_SET_NO_NEW_PRIVS to capng_change_id
- Remove temporary staged capabilities when capng_change_id fails
- Keep staged settings and apply other sets if capng_apply probing fails
- Add cap-audit --follow-descendants to trace children after parent exit
- Honor repeated AmbientCapabilities= directives in cap-audit --service
- Add L2CAP and SCO socket inventory to netcap --advanced
- Show packet sockets receiving on all interfaces as wildcards in netcap
- List capabilities newer than the build headers in netcap --advanced
- Distinguish absent protocols from failed socket reads in netcap --advanced
- Fix netcap --advanced builds with Linux 3.8 kernel headers
- Report unsupported ambient sets as empty with older kernel headers
- Keep filecap reporting after a file with malformed capability data
- Fix netcap --advanced attributing reuseport to the wrong socket
- Accept cap_N capability names in capng_name_to_capability and filecap
- Reject unrecognized flags in capng_change_id
- Add CAPNG_SUPPORTS_NO_NEW_PRIVS to detect CAPNG_SET_NO_NEW_PRIVS
- Fix capability names in cap-audit's Python code recommendation
- Check capng_updatev results in cap-audit's code recommendations
- Escape backslashes in untrusted text shown by the utilities
---
 ...ython_0.9.6.bb => libcap-ng-python_1.0.bb} | 33 +++++++++++++++++++
 meta/recipes-support/libcap-ng/libcap-ng.inc  |  7 ++--
 .../{libcap-ng_0.9.6.bb => libcap-ng_1.0.bb}  | 33 +++++++++++++++++++
 3 files changed, 70 insertions(+), 3 deletions(-)
 rename meta/recipes-support/libcap-ng/{libcap-ng-python_0.9.6.bb => libcap-ng-python_1.0.bb} (22%)
 rename meta/recipes-support/libcap-ng/{libcap-ng_0.9.6.bb => libcap-ng_1.0.bb} (26%)

diff --git a/meta/recipes-support/libcap-ng/libcap-ng-python_0.9.6.bb b/meta/recipes-support/libcap-ng/libcap-ng-python_1.0.bb
similarity index 22%
rename from meta/recipes-support/libcap-ng/libcap-ng-python_0.9.6.bb
rename to meta/recipes-support/libcap-ng/libcap-ng-python_1.0.bb
index f702056f02..9912c5a2c0 100644
--- a/meta/recipes-support/libcap-ng/libcap-ng-python_0.9.6.bb
+++ b/meta/recipes-support/libcap-ng/libcap-ng-python_1.0.bb
@@ -1,3 +1,36 @@
+# FIXME: the LIC_FILES_CHKSUM values have been updated by 'devtool upgrade'.
+# The following is the difference between the old and the new license text.
+# Please update the LICENSE value if needed, and summarize the changes in
+# the commit message via 'License-Update:' tag.
+# (example: 'License-Update: copyright years updated.')
+#
+# The changes:
+#
+# --- COPYING
+# +++ COPYING
+# @@ -2,7 +2,7 @@
+#  		       Version 2, June 1991
+#  
+#   Copyright (C) 1989, 1991 Free Software Foundation, Inc.
+# -     59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
+# +     31 Milk Street, # 960789, Boston, MA 02196, USA
+#   Everyone is permitted to copy and distribute verbatim copies
+#   of this license document, but changing it is not allowed.
+#  
+# --- COPYING.LIB
+# +++ COPYING.LIB
+# @@ -3,7 +3,7 @@
+#                         Version 2.1, February 1999
+#  
+#   Copyright (C) 1991, 1999 Free Software Foundation, Inc.
+# -     51 Franklin Street, Fifth Floor, Boston, MA  02110-1301  USA
+# +      31 Milk Street, # 960789, Boston, MA 02196, USA
+#   Everyone is permitted to copy and distribute verbatim copies
+#   of this license document, but changing it is not allowed.
+#  
+# 
+#
+
 require libcap-ng.inc
 
 FILESEXTRAPATHS:prepend := "${THISDIR}/libcap-ng:"
diff --git a/meta/recipes-support/libcap-ng/libcap-ng.inc b/meta/recipes-support/libcap-ng/libcap-ng.inc
index 0f3179f59f..65de06e71c 100644
--- a/meta/recipes-support/libcap-ng/libcap-ng.inc
+++ b/meta/recipes-support/libcap-ng/libcap-ng.inc
@@ -4,11 +4,12 @@ with POSIX capabilities much easier than the traditional libcap library."
 HOMEPAGE = "https://github.com/stevegrubb/libcap-ng"
 SECTION = "base"
 LICENSE = "GPL-2.0-or-later AND LGPL-2.1-or-later"
-LIC_FILES_CHKSUM = "file://COPYING;md5=94d55d512a9ba36caa9b7df079bae19f \
-		    file://COPYING.LIB;md5=e3eda01d9815f8d24aae2dbd89b68b06"
+LIC_FILES_CHKSUM = "file://COPYING;md5=221fe32b39ddfe4181d4ad339c399d05 \
+                    file://COPYING.LIB;md5=49661bf6d27e417182aec780342f41ef \
+                    "
 
 SRC_URI = "git://github.com/stevegrubb/libcap-ng.git;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "c382c641ca5730442289c09d3c3d30cc2c8635a9"
+SRCREV = "442be80d643ba0cb5f8d43b4588621440cc248cd"
 
 inherit lib_package autotools pkgconfig bash-completion
 
diff --git a/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb b/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb
similarity index 26%
rename from meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb
rename to meta/recipes-support/libcap-ng/libcap-ng_1.0.bb
index b482368a41..2849fea131 100644
--- a/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb
+++ b/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb
@@ -1,3 +1,36 @@
+# FIXME: the LIC_FILES_CHKSUM values have been updated by 'devtool upgrade'.
+# The following is the difference between the old and the new license text.
+# Please update the LICENSE value if needed, and summarize the changes in
+# the commit message via 'License-Update:' tag.
+# (example: 'License-Update: copyright years updated.')
+#
+# The changes:
+#
+# --- COPYING
+# +++ COPYING
+# @@ -2,7 +2,7 @@
+#  		       Version 2, June 1991
+#  
+#   Copyright (C) 1989, 1991 Free Software Foundation, Inc.
+# -     59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
+# +     31 Milk Street, # 960789, Boston, MA 02196, USA
+#   Everyone is permitted to copy and distribute verbatim copies
+#   of this license document, but changing it is not allowed.
+#  
+# --- COPYING.LIB
+# +++ COPYING.LIB
+# @@ -3,7 +3,7 @@
+#                         Version 2.1, February 1999
+#  
+#   Copyright (C) 1991, 1999 Free Software Foundation, Inc.
+# -     51 Franklin Street, Fifth Floor, Boston, MA  02110-1301  USA
+# +      31 Milk Street, # 960789, Boston, MA 02196, USA
+#   Everyone is permitted to copy and distribute verbatim copies
+#   of this license document, but changing it is not allowed.
+#  
+# 
+#
+
 require libcap-ng.inc
 
 EXTRA_OECONF += "--without-python3"
-- 
2.47.1


--===============8204556473054400213==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libcap-ng-changelog.txt"

1.0
- fix IPv6 procfs address decoding in netcap
- fix UTF8 text wrapping
- Correct capng_apply_caps_fd behavior
- Fix cap-audit command lookup when PATH is empty or unset
- Preserve the effective flag when writing V1 file capabilities
- Fix capng_get_caps_process reporting success after a bounding-set read failure
- Report retained permitted capabilities consistently in pscap and netcap
- Fix netcap skipping processes with short names
- Fix user namespace detection in cap-audit capability checks
- Preserve cap-audit tracing when the main thread exits or a worker calls exec
- Fix cap-audit task cleanup on newer kernels
- Honor supplementary group DROP precedence in capng_change_id
- Escape terminal controls in filecap pathnames and utility output
- Prevent false capset evidence from corrupting cap-audit recommendations
- Detect compat-ABI capset calls and phase transitions in cap-audit
- Fix malformed UTF-8 handling and preserve Unicode metadata in netcap JSON
- Fail if another thread's bounding or ambient capabilities cannot be read
- Invalidate the previous capability snapshot when capget fails
- Fix cap-audit JSON output for executable names containing invalid UTF-8
- Add on-demand tests to verify kernel interaction. tests/privileged/README.md
- Fix Python capng_updatev calls that fill every optional argument
- Prevent filecap from writing partial capability sets after a staging error
- Preserve configured ambient capabilities in cap-audit service recommendations
- Report incomplete cap-audit traces, return status 2, and withhold advice
- Separate cap-audit JSON/YAML output from workload and diagnostic messages
- Add namespace scope and recommendation eligibility to cap-audit JSON/YAML
- Report unknown privilege state and incomplete inspections in netcap advanced
- Use effective UID for netcap's non-root status and report both UIDs
- Fix cap-audit YAML output for executable names with control characters
- Mark cap-audit traces incomplete for capabilities newer than its build
- Reject systemd specifiers and ${NAME} in cap-audit --service ExecStart
- Keep DynamicUser in cap-audit service advice instead of naming nobody
- Report the actual error when cap-audit aborts a target launch
- Enforce NoNewPrivileges for DynamicUser services in cap-audit --service
- Add capng_last_cap to report the running kernel's highest capability
- Add capng_update_list for counted updates in C and Python
- Add CAPNG_SET_NO_NEW_PRIVS to capng_change_id
- Remove temporary staged capabilities when capng_change_id fails
- Keep staged settings and apply other sets if capng_apply probing fails
- Add cap-audit --follow-descendants to trace children after parent exit
- Honor repeated AmbientCapabilities= directives in cap-audit --service
- Add L2CAP and SCO socket inventory to netcap --advanced
- Show packet sockets receiving on all interfaces as wildcards in netcap
- List capabilities newer than the build headers in netcap --advanced
- Distinguish absent protocols from failed socket reads in netcap --advanced
- Fix netcap --advanced builds with Linux 3.8 kernel headers
- Report unsupported ambient sets as empty with older kernel headers
- Keep filecap reporting after a file with malformed capability data
- Fix netcap --advanced attributing reuseport to the wrong socket
- Accept cap_N capability names in capng_name_to_capability and filecap
- Reject unrecognized flags in capng_change_id
- Add CAPNG_SUPPORTS_NO_NEW_PRIVS to detect CAPNG_SET_NO_NEW_PRIVS
- Fix capability names in cap-audit's Python code recommendation
- Check capng_updatev results in cap-audit's code recommendations
- Escape backslashes in untrusted text shown by the utilities

--===============8204556473054400213==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libcap-ng-python: SRC_URI changed from "git://github.com/stevegrubb/libcap-ng.git;protocol=https;branch=master;tag=v0.9.6" to "git://github.com/stevegrubb/libcap-ng.git;protocol=https;branch=master;tag=v1.0"
packages/x86-64-v3-poky-linux/libcap-ng-python: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng-python: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-bash-completion: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-bash-completion: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-bin: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-bin: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-dbg: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-dbg: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-dbg: PKGSIZE changed from 235600 to 241320 (+2%)
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-dev: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-dev: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-doc: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-doc: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-locale: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-locale: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-src: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-src: FILELIST: directory renamed /usr/src/debug/libcap-ng-python/0.9.6/bindings/python3 -> /usr/src/debug/libcap-ng-python/1.0/bindings/python3
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-src: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-src: PKGSIZE changed from 182345 to 186933 (+3%)
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-staticdev: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python-staticdev: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng-python/libcap-ng-python: PKGSIZE changed from 113016 to 114889 (+2%)
packages/x86-64-v3-poky-linux/libcap-ng: SRC_URI changed from "git://github.com/stevegrubb/libcap-ng.git;protocol=https;branch=master;tag=v0.9.6" to "git://github.com/stevegrubb/libcap-ng.git;protocol=https;branch=master;tag=v1.0"
packages/x86-64-v3-poky-linux/libcap-ng: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-bash-completion: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-bash-completion: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-bin: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-bin: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-bin: PKGSIZE changed from 104648 to 108744 (+4%)
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-dbg: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-dbg: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-dbg: PKGSIZE changed from 367344 to 409904 (+12%)
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-dev: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-dev: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-dev: PKGSIZE changed from 5296 to 6648 (+26%)
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-doc: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-doc: FILELIST: added "/usr/share/man/man3/capng_last_cap.3 /usr/share/man/man3/capng_update_list.3"
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-doc: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-doc: PKGSIZE changed from 43133 to 49065 (+14%)
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-locale: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-locale: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-src: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-src: FILELIST: directory renamed /usr/src/debug/libcap-ng/0.9.6/src -> /usr/src/debug/libcap-ng/1.0/src, directory renamed /usr/src/debug/libcap-ng/0.9.6/utils -> /usr/src/debug/libcap-ng/1.0/utils
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-src: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-src: PKGSIZE changed from 215373 to 232923 (+8%)
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-staticdev: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-staticdev: PKGV changed from 0.9.6 [default] to 1.0 [default]
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng: PV changed from "0.9.6" to "1.0"
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng: PKGV changed from 0.9.6 [default] to 1.0 [default]

--===============8204556473054400213==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libcap-ng-libcap-ng-python-upgrade-0.9.6-1.0.patch"

RnJvbSA4NDY0MzQ1ZWM3ZDI1NTAyYWI3YmNmODY5MGQ1MmM0NTBjMTdmMzFhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMiBEZWMgMjAyNiAwNToyNjoyNyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxp
YmNhcC1uZyxsaWJjYXAtbmctcHl0aG9uOiB1cGdyYWRlIDAuOS42IC0+IDEuMAoKMS4wCi0gZml4
IElQdjYgcHJvY2ZzIGFkZHJlc3MgZGVjb2RpbmcgaW4gbmV0Y2FwCi0gZml4IFVURjggdGV4dCB3
cmFwcGluZwotIENvcnJlY3QgY2FwbmdfYXBwbHlfY2Fwc19mZCBiZWhhdmlvcgotIEZpeCBjYXAt
YXVkaXQgY29tbWFuZCBsb29rdXAgd2hlbiBQQVRIIGlzIGVtcHR5IG9yIHVuc2V0Ci0gUHJlc2Vy
dmUgdGhlIGVmZmVjdGl2ZSBmbGFnIHdoZW4gd3JpdGluZyBWMSBmaWxlIGNhcGFiaWxpdGllcwot
IEZpeCBjYXBuZ19nZXRfY2Fwc19wcm9jZXNzIHJlcG9ydGluZyBzdWNjZXNzIGFmdGVyIGEgYm91
bmRpbmctc2V0IHJlYWQgZmFpbHVyZQotIFJlcG9ydCByZXRhaW5lZCBwZXJtaXR0ZWQgY2FwYWJp
bGl0aWVzIGNvbnNpc3RlbnRseSBpbiBwc2NhcCBhbmQgbmV0Y2FwCi0gRml4IG5ldGNhcCBza2lw
cGluZyBwcm9jZXNzZXMgd2l0aCBzaG9ydCBuYW1lcwotIEZpeCB1c2VyIG5hbWVzcGFjZSBkZXRl
Y3Rpb24gaW4gY2FwLWF1ZGl0IGNhcGFiaWxpdHkgY2hlY2tzCi0gUHJlc2VydmUgY2FwLWF1ZGl0
IHRyYWNpbmcgd2hlbiB0aGUgbWFpbiB0aHJlYWQgZXhpdHMgb3IgYSB3b3JrZXIgY2FsbHMgZXhl
YwotIEZpeCBjYXAtYXVkaXQgdGFzayBjbGVhbnVwIG9uIG5ld2VyIGtlcm5lbHMKLSBIb25vciBz
dXBwbGVtZW50YXJ5IGdyb3VwIERST1AgcHJlY2VkZW5jZSBpbiBjYXBuZ19jaGFuZ2VfaWQKLSBF
c2NhcGUgdGVybWluYWwgY29udHJvbHMgaW4gZmlsZWNhcCBwYXRobmFtZXMgYW5kIHV0aWxpdHkg
b3V0cHV0Ci0gUHJldmVudCBmYWxzZSBjYXBzZXQgZXZpZGVuY2UgZnJvbSBjb3JydXB0aW5nIGNh
cC1hdWRpdCByZWNvbW1lbmRhdGlvbnMKLSBEZXRlY3QgY29tcGF0LUFCSSBjYXBzZXQgY2FsbHMg
YW5kIHBoYXNlIHRyYW5zaXRpb25zIGluIGNhcC1hdWRpdAotIEZpeCBtYWxmb3JtZWQgVVRGLTgg
aGFuZGxpbmcgYW5kIHByZXNlcnZlIFVuaWNvZGUgbWV0YWRhdGEgaW4gbmV0Y2FwIEpTT04KLSBG
YWlsIGlmIGFub3RoZXIgdGhyZWFkJ3MgYm91bmRpbmcgb3IgYW1iaWVudCBjYXBhYmlsaXRpZXMg
Y2Fubm90IGJlIHJlYWQKLSBJbnZhbGlkYXRlIHRoZSBwcmV2aW91cyBjYXBhYmlsaXR5IHNuYXBz
aG90IHdoZW4gY2FwZ2V0IGZhaWxzCi0gRml4IGNhcC1hdWRpdCBKU09OIG91dHB1dCBmb3IgZXhl
Y3V0YWJsZSBuYW1lcyBjb250YWluaW5nIGludmFsaWQgVVRGLTgKLSBBZGQgb24tZGVtYW5kIHRl
c3RzIHRvIHZlcmlmeSBrZXJuZWwgaW50ZXJhY3Rpb24uIHRlc3RzL3ByaXZpbGVnZWQvUkVBRE1F
Lm1kCi0gRml4IFB5dGhvbiBjYXBuZ191cGRhdGV2IGNhbGxzIHRoYXQgZmlsbCBldmVyeSBvcHRp
b25hbCBhcmd1bWVudAotIFByZXZlbnQgZmlsZWNhcCBmcm9tIHdyaXRpbmcgcGFydGlhbCBjYXBh
YmlsaXR5IHNldHMgYWZ0ZXIgYSBzdGFnaW5nIGVycm9yCi0gUHJlc2VydmUgY29uZmlndXJlZCBh
bWJpZW50IGNhcGFiaWxpdGllcyBpbiBjYXAtYXVkaXQgc2VydmljZSByZWNvbW1lbmRhdGlvbnMK
LSBSZXBvcnQgaW5jb21wbGV0ZSBjYXAtYXVkaXQgdHJhY2VzLCByZXR1cm4gc3RhdHVzIDIsIGFu
ZCB3aXRoaG9sZCBhZHZpY2UKLSBTZXBhcmF0ZSBjYXAtYXVkaXQgSlNPTi9ZQU1MIG91dHB1dCBm
cm9tIHdvcmtsb2FkIGFuZCBkaWFnbm9zdGljIG1lc3NhZ2VzCi0gQWRkIG5hbWVzcGFjZSBzY29w
ZSBhbmQgcmVjb21tZW5kYXRpb24gZWxpZ2liaWxpdHkgdG8gY2FwLWF1ZGl0IEpTT04vWUFNTAot
IFJlcG9ydCB1bmtub3duIHByaXZpbGVnZSBzdGF0ZSBhbmQgaW5jb21wbGV0ZSBpbnNwZWN0aW9u
cyBpbiBuZXRjYXAgYWR2YW5jZWQKLSBVc2UgZWZmZWN0aXZlIFVJRCBmb3IgbmV0Y2FwJ3Mgbm9u
LXJvb3Qgc3RhdHVzIGFuZCByZXBvcnQgYm90aCBVSURzCi0gRml4IGNhcC1hdWRpdCBZQU1MIG91
dHB1dCBmb3IgZXhlY3V0YWJsZSBuYW1lcyB3aXRoIGNvbnRyb2wgY2hhcmFjdGVycwotIE1hcmsg
Y2FwLWF1ZGl0IHRyYWNlcyBpbmNvbXBsZXRlIGZvciBjYXBhYmlsaXRpZXMgbmV3ZXIgdGhhbiBp
dHMgYnVpbGQKLSBSZWplY3Qgc3lzdGVtZCBzcGVjaWZpZXJzIGFuZCAke05BTUV9IGluIGNhcC1h
dWRpdCAtLXNlcnZpY2UgRXhlY1N0YXJ0Ci0gS2VlcCBEeW5hbWljVXNlciBpbiBjYXAtYXVkaXQg
c2VydmljZSBhZHZpY2UgaW5zdGVhZCBvZiBuYW1pbmcgbm9ib2R5Ci0gUmVwb3J0IHRoZSBhY3R1
YWwgZXJyb3Igd2hlbiBjYXAtYXVkaXQgYWJvcnRzIGEgdGFyZ2V0IGxhdW5jaAotIEVuZm9yY2Ug
Tm9OZXdQcml2aWxlZ2VzIGZvciBEeW5hbWljVXNlciBzZXJ2aWNlcyBpbiBjYXAtYXVkaXQgLS1z
ZXJ2aWNlCi0gQWRkIGNhcG5nX2xhc3RfY2FwIHRvIHJlcG9ydCB0aGUgcnVubmluZyBrZXJuZWwn
cyBoaWdoZXN0IGNhcGFiaWxpdHkKLSBBZGQgY2FwbmdfdXBkYXRlX2xpc3QgZm9yIGNvdW50ZWQg
dXBkYXRlcyBpbiBDIGFuZCBQeXRob24KLSBBZGQgQ0FQTkdfU0VUX05PX05FV19QUklWUyB0byBj
YXBuZ19jaGFuZ2VfaWQKLSBSZW1vdmUgdGVtcG9yYXJ5IHN0YWdlZCBjYXBhYmlsaXRpZXMgd2hl
biBjYXBuZ19jaGFuZ2VfaWQgZmFpbHMKLSBLZWVwIHN0YWdlZCBzZXR0aW5ncyBhbmQgYXBwbHkg
b3RoZXIgc2V0cyBpZiBjYXBuZ19hcHBseSBwcm9iaW5nIGZhaWxzCi0gQWRkIGNhcC1hdWRpdCAt
LWZvbGxvdy1kZXNjZW5kYW50cyB0byB0cmFjZSBjaGlsZHJlbiBhZnRlciBwYXJlbnQgZXhpdAot
IEhvbm9yIHJlcGVhdGVkIEFtYmllbnRDYXBhYmlsaXRpZXM9IGRpcmVjdGl2ZXMgaW4gY2FwLWF1
ZGl0IC0tc2VydmljZQotIEFkZCBMMkNBUCBhbmQgU0NPIHNvY2tldCBpbnZlbnRvcnkgdG8gbmV0
Y2FwIC0tYWR2YW5jZWQKLSBTaG93IHBhY2tldCBzb2NrZXRzIHJlY2VpdmluZyBvbiBhbGwgaW50
ZXJmYWNlcyBhcyB3aWxkY2FyZHMgaW4gbmV0Y2FwCi0gTGlzdCBjYXBhYmlsaXRpZXMgbmV3ZXIg
dGhhbiB0aGUgYnVpbGQgaGVhZGVycyBpbiBuZXRjYXAgLS1hZHZhbmNlZAotIERpc3Rpbmd1aXNo
IGFic2VudCBwcm90b2NvbHMgZnJvbSBmYWlsZWQgc29ja2V0IHJlYWRzIGluIG5ldGNhcCAtLWFk
dmFuY2VkCi0gRml4IG5ldGNhcCAtLWFkdmFuY2VkIGJ1aWxkcyB3aXRoIExpbnV4IDMuOCBrZXJu
ZWwgaGVhZGVycwotIFJlcG9ydCB1bnN1cHBvcnRlZCBhbWJpZW50IHNldHMgYXMgZW1wdHkgd2l0
aCBvbGRlciBrZXJuZWwgaGVhZGVycwotIEtlZXAgZmlsZWNhcCByZXBvcnRpbmcgYWZ0ZXIgYSBm
aWxlIHdpdGggbWFsZm9ybWVkIGNhcGFiaWxpdHkgZGF0YQotIEZpeCBuZXRjYXAgLS1hZHZhbmNl
ZCBhdHRyaWJ1dGluZyByZXVzZXBvcnQgdG8gdGhlIHdyb25nIHNvY2tldAotIEFjY2VwdCBjYXBf
TiBjYXBhYmlsaXR5IG5hbWVzIGluIGNhcG5nX25hbWVfdG9fY2FwYWJpbGl0eSBhbmQgZmlsZWNh
cAotIFJlamVjdCB1bnJlY29nbml6ZWQgZmxhZ3MgaW4gY2FwbmdfY2hhbmdlX2lkCi0gQWRkIENB
UE5HX1NVUFBPUlRTX05PX05FV19QUklWUyB0byBkZXRlY3QgQ0FQTkdfU0VUX05PX05FV19QUklW
UwotIEZpeCBjYXBhYmlsaXR5IG5hbWVzIGluIGNhcC1hdWRpdCdzIFB5dGhvbiBjb2RlIHJlY29t
bWVuZGF0aW9uCi0gQ2hlY2sgY2FwbmdfdXBkYXRldiByZXN1bHRzIGluIGNhcC1hdWRpdCdzIGNv
ZGUgcmVjb21tZW5kYXRpb25zCi0gRXNjYXBlIGJhY2tzbGFzaGVzIGluIHVudHJ1c3RlZCB0ZXh0
IHNob3duIGJ5IHRoZSB1dGlsaXRpZXMKLS0tCiAuLi55dGhvbl8wLjkuNi5iYiA9PiBsaWJjYXAt
bmctcHl0aG9uXzEuMC5iYn0gfCAzMyArKysrKysrKysrKysrKysrKysrCiBtZXRhL3JlY2lwZXMt
c3VwcG9ydC9saWJjYXAtbmcvbGliY2FwLW5nLmluYyAgfCAgNyArKy0tCiAuLi4ve2xpYmNhcC1u
Z18wLjkuNi5iYiA9PiBsaWJjYXAtbmdfMS4wLmJifSAgfCAzMyArKysrKysrKysrKysrKysrKysr
CiAzIGZpbGVzIGNoYW5nZWQsIDcwIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCiByZW5h
bWUgbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliY2FwLW5nL3tsaWJjYXAtbmctcHl0aG9uXzAuOS42
LmJiID0+IGxpYmNhcC1uZy1weXRob25fMS4wLmJifSAoMjIlKQogcmVuYW1lIG1ldGEvcmVjaXBl
cy1zdXBwb3J0L2xpYmNhcC1uZy97bGliY2FwLW5nXzAuOS42LmJiID0+IGxpYmNhcC1uZ18xLjAu
YmJ9ICgyNiUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliY2FwLW5nL2xp
YmNhcC1uZy1weXRob25fMC45LjYuYmIgYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJjYXAtbmcv
bGliY2FwLW5nLXB5dGhvbl8xLjAuYmIKc2ltaWxhcml0eSBpbmRleCAyMiUKcmVuYW1lIGZyb20g
bWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliY2FwLW5nL2xpYmNhcC1uZy1weXRob25fMC45LjYuYmIK
cmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmNhcC1uZy9saWJjYXAtbmctcHl0aG9u
XzEuMC5iYgppbmRleCBmNzAyMDU2ZjAyLi45OTEyYzVhMmMwIDEwMDY0NAotLS0gYS9tZXRhL3Jl
Y2lwZXMtc3VwcG9ydC9saWJjYXAtbmcvbGliY2FwLW5nLXB5dGhvbl8wLjkuNi5iYgorKysgYi9t
ZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJjYXAtbmcvbGliY2FwLW5nLXB5dGhvbl8xLjAuYmIKQEAg
LTEsMyArMSwzNiBAQAorIyBGSVhNRTogdGhlIExJQ19GSUxFU19DSEtTVU0gdmFsdWVzIGhhdmUg
YmVlbiB1cGRhdGVkIGJ5ICdkZXZ0b29sIHVwZ3JhZGUnLgorIyBUaGUgZm9sbG93aW5nIGlzIHRo
ZSBkaWZmZXJlbmNlIGJldHdlZW4gdGhlIG9sZCBhbmQgdGhlIG5ldyBsaWNlbnNlIHRleHQuCisj
IFBsZWFzZSB1cGRhdGUgdGhlIExJQ0VOU0UgdmFsdWUgaWYgbmVlZGVkLCBhbmQgc3VtbWFyaXpl
IHRoZSBjaGFuZ2VzIGluCisjIHRoZSBjb21taXQgbWVzc2FnZSB2aWEgJ0xpY2Vuc2UtVXBkYXRl
OicgdGFnLgorIyAoZXhhbXBsZTogJ0xpY2Vuc2UtVXBkYXRlOiBjb3B5cmlnaHQgeWVhcnMgdXBk
YXRlZC4nKQorIworIyBUaGUgY2hhbmdlczoKKyMKKyMgLS0tIENPUFlJTkcKKyMgKysrIENPUFlJ
TkcKKyMgQEAgLTIsNyArMiw3IEBACisjICAJCSAgICAgICBWZXJzaW9uIDIsIEp1bmUgMTk5MQor
IyAgCisjICAgQ29weXJpZ2h0IChDKSAxOTg5LCAxOTkxIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgSW5jLgorIyAtICAgICA1OSBUZW1wbGUgUGxhY2UsIFN1aXRlIDMzMCwgQm9zdG9uLCBNQSAg
MDIxMTEtMTMwNyAgVVNBCisjICsgICAgIDMxIE1pbGsgU3RyZWV0LCAjIDk2MDc4OSwgQm9zdG9u
LCBNQSAwMjE5NiwgVVNBCisjICAgRXZlcnlvbmUgaXMgcGVybWl0dGVkIHRvIGNvcHkgYW5kIGRp
c3RyaWJ1dGUgdmVyYmF0aW0gY29waWVzCisjICAgb2YgdGhpcyBsaWNlbnNlIGRvY3VtZW50LCBi
dXQgY2hhbmdpbmcgaXQgaXMgbm90IGFsbG93ZWQuCisjICAKKyMgLS0tIENPUFlJTkcuTElCCisj
ICsrKyBDT1BZSU5HLkxJQgorIyBAQCAtMyw3ICszLDcgQEAKKyMgICAgICAgICAgICAgICAgICAg
ICAgICAgVmVyc2lvbiAyLjEsIEZlYnJ1YXJ5IDE5OTkKKyMgIAorIyAgIENvcHlyaWdodCAoQykg
MTk5MSwgMTk5OSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyMgLSAgICAgNTEgRnJh
bmtsaW4gU3RyZWV0LCBGaWZ0aCBGbG9vciwgQm9zdG9uLCBNQSAgMDIxMTAtMTMwMSAgVVNBCisj
ICsgICAgICAzMSBNaWxrIFN0cmVldCwgIyA5NjA3ODksIEJvc3RvbiwgTUEgMDIxOTYsIFVTQQor
IyAgIEV2ZXJ5b25lIGlzIHBlcm1pdHRlZCB0byBjb3B5IGFuZCBkaXN0cmlidXRlIHZlcmJhdGlt
IGNvcGllcworIyAgIG9mIHRoaXMgbGljZW5zZSBkb2N1bWVudCwgYnV0IGNoYW5naW5nIGl0IGlz
IG5vdCBhbGxvd2VkLgorIyAgCisjIAorIworCiByZXF1aXJlIGxpYmNhcC1uZy5pbmMKIAogRklM
RVNFWFRSQVBBVEhTOnByZXBlbmQgOj0gIiR7VEhJU0RJUn0vbGliY2FwLW5nOiIKZGlmZiAtLWdp
dCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmNhcC1uZy9saWJjYXAtbmcuaW5jIGIvbWV0YS9y
ZWNpcGVzLXN1cHBvcnQvbGliY2FwLW5nL2xpYmNhcC1uZy5pbmMKaW5kZXggMGYzMTc5ZjU5Zi4u
NjVkZTA2ZTcxYyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliY2FwLW5nL2xp
YmNhcC1uZy5pbmMKKysrIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliY2FwLW5nL2xpYmNhcC1u
Zy5pbmMKQEAgLTQsMTEgKzQsMTIgQEAgd2l0aCBQT1NJWCBjYXBhYmlsaXRpZXMgbXVjaCBlYXNp
ZXIgdGhhbiB0aGUgdHJhZGl0aW9uYWwgbGliY2FwIGxpYnJhcnkuIgogSE9NRVBBR0UgPSAiaHR0
cHM6Ly9naXRodWIuY29tL3N0ZXZlZ3J1YmIvbGliY2FwLW5nIgogU0VDVElPTiA9ICJiYXNlIgog
TElDRU5TRSA9ICJHUEwtMi4wLW9yLWxhdGVyIEFORCBMR1BMLTIuMS1vci1sYXRlciIKLUxJQ19G
SUxFU19DSEtTVU0gPSAiZmlsZTovL0NPUFlJTkc7bWQ1PTk0ZDU1ZDUxMmE5YmEzNmNhYTliN2Rm
MDc5YmFlMTlmIFwKLQkJICAgIGZpbGU6Ly9DT1BZSU5HLkxJQjttZDU9ZTNlZGEwMWQ5ODE1Zjhk
MjRhYWUyZGJkODliNjhiMDYiCitMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9DT1BZSU5HO21k
NT0yMjFmZTMyYjM5ZGRmZTQxODFkNGFkMzM5YzM5OWQwNSBcCisgICAgICAgICAgICAgICAgICAg
IGZpbGU6Ly9DT1BZSU5HLkxJQjttZDU9NDk2NjFiZjZkMjdlNDE3MTgyYWVjNzgwMzQyZjQxZWYg
XAorICAgICAgICAgICAgICAgICAgICAiCiAKIFNSQ19VUkkgPSAiZ2l0Oi8vZ2l0aHViLmNvbS9z
dGV2ZWdydWJiL2xpYmNhcC1uZy5naXQ7cHJvdG9jb2w9aHR0cHM7YnJhbmNoPW1hc3Rlcjt0YWc9
diR7UFZ9IgotU1JDUkVWID0gImMzODJjNjQxY2E1NzMwNDQyMjg5YzA5ZDNjM2QzMGNjMmM4NjM1
YTkiCitTUkNSRVYgPSAiNDQyYmU4MGQ2NDNiYTBjYjVmOGQ0M2I0NTg4NjIxNDQwY2MyNDhjZCIK
IAogaW5oZXJpdCBsaWJfcGFja2FnZSBhdXRvdG9vbHMgcGtnY29uZmlnIGJhc2gtY29tcGxldGlv
bgogCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJjYXAtbmcvbGliY2FwLW5n
XzAuOS42LmJiIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliY2FwLW5nL2xpYmNhcC1uZ18xLjAu
YmIKc2ltaWxhcml0eSBpbmRleCAyNiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLXN1cHBvcnQv
bGliY2FwLW5nL2xpYmNhcC1uZ18wLjkuNi5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLXN1cHBv
cnQvbGliY2FwLW5nL2xpYmNhcC1uZ18xLjAuYmIKaW5kZXggYjQ4MjM2OGE0MS4uMjg0OWZlYTEz
MSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliY2FwLW5nL2xpYmNhcC1uZ18w
LjkuNi5iYgorKysgYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJjYXAtbmcvbGliY2FwLW5nXzEu
MC5iYgpAQCAtMSwzICsxLDM2IEBACisjIEZJWE1FOiB0aGUgTElDX0ZJTEVTX0NIS1NVTSB2YWx1
ZXMgaGF2ZSBiZWVuIHVwZGF0ZWQgYnkgJ2RldnRvb2wgdXBncmFkZScuCisjIFRoZSBmb2xsb3dp
bmcgaXMgdGhlIGRpZmZlcmVuY2UgYmV0d2VlbiB0aGUgb2xkIGFuZCB0aGUgbmV3IGxpY2Vuc2Ug
dGV4dC4KKyMgUGxlYXNlIHVwZGF0ZSB0aGUgTElDRU5TRSB2YWx1ZSBpZiBuZWVkZWQsIGFuZCBz
dW1tYXJpemUgdGhlIGNoYW5nZXMgaW4KKyMgdGhlIGNvbW1pdCBtZXNzYWdlIHZpYSAnTGljZW5z
ZS1VcGRhdGU6JyB0YWcuCisjIChleGFtcGxlOiAnTGljZW5zZS1VcGRhdGU6IGNvcHlyaWdodCB5
ZWFycyB1cGRhdGVkLicpCisjCisjIFRoZSBjaGFuZ2VzOgorIworIyAtLS0gQ09QWUlORworIyAr
KysgQ09QWUlORworIyBAQCAtMiw3ICsyLDcgQEAKKyMgIAkJICAgICAgIFZlcnNpb24gMiwgSnVu
ZSAxOTkxCisjICAKKyMgICBDb3B5cmlnaHQgKEMpIDE5ODksIDE5OTEgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCisjIC0gICAgIDU5IFRlbXBsZSBQbGFjZSwgU3VpdGUgMzMwLCBCb3N0
b24sIE1BICAwMjExMS0xMzA3ICBVU0EKKyMgKyAgICAgMzEgTWlsayBTdHJlZXQsICMgOTYwNzg5
LCBCb3N0b24sIE1BIDAyMTk2LCBVU0EKKyMgICBFdmVyeW9uZSBpcyBwZXJtaXR0ZWQgdG8gY29w
eSBhbmQgZGlzdHJpYnV0ZSB2ZXJiYXRpbSBjb3BpZXMKKyMgICBvZiB0aGlzIGxpY2Vuc2UgZG9j
dW1lbnQsIGJ1dCBjaGFuZ2luZyBpdCBpcyBub3QgYWxsb3dlZC4KKyMgIAorIyAtLS0gQ09QWUlO
Ry5MSUIKKyMgKysrIENPUFlJTkcuTElCCisjIEBAIC0zLDcgKzMsNyBAQAorIyAgICAgICAgICAg
ICAgICAgICAgICAgICBWZXJzaW9uIDIuMSwgRmVicnVhcnkgMTk5OQorIyAgCisjICAgQ29weXJp
Z2h0IChDKSAxOTkxLCAxOTk5IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorIyAtICAg
ICA1MSBGcmFua2xpbiBTdHJlZXQsIEZpZnRoIEZsb29yLCBCb3N0b24sIE1BICAwMjExMC0xMzAx
ICBVU0EKKyMgKyAgICAgIDMxIE1pbGsgU3RyZWV0LCAjIDk2MDc4OSwgQm9zdG9uLCBNQSAwMjE5
NiwgVVNBCisjICAgRXZlcnlvbmUgaXMgcGVybWl0dGVkIHRvIGNvcHkgYW5kIGRpc3RyaWJ1dGUg
dmVyYmF0aW0gY29waWVzCisjICAgb2YgdGhpcyBsaWNlbnNlIGRvY3VtZW50LCBidXQgY2hhbmdp
bmcgaXQgaXMgbm90IGFsbG93ZWQuCisjICAKKyMgCisjCisKIHJlcXVpcmUgbGliY2FwLW5nLmlu
YwogCiBFWFRSQV9PRUNPTkYgKz0gIi0td2l0aG91dC1weXRob24zIgotLSAKMi40Ny4xCgo=

--===============8204556473054400213==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libcap-ng-python-changelog.txt"

1.0
- fix IPv6 procfs address decoding in netcap
- fix UTF8 text wrapping
- Correct capng_apply_caps_fd behavior
- Fix cap-audit command lookup when PATH is empty or unset
- Preserve the effective flag when writing V1 file capabilities
- Fix capng_get_caps_process reporting success after a bounding-set read failure
- Report retained permitted capabilities consistently in pscap and netcap
- Fix netcap skipping processes with short names
- Fix user namespace detection in cap-audit capability checks
- Preserve cap-audit tracing when the main thread exits or a worker calls exec
- Fix cap-audit task cleanup on newer kernels
- Honor supplementary group DROP precedence in capng_change_id
- Escape terminal controls in filecap pathnames and utility output
- Prevent false capset evidence from corrupting cap-audit recommendations
- Detect compat-ABI capset calls and phase transitions in cap-audit
- Fix malformed UTF-8 handling and preserve Unicode metadata in netcap JSON
- Fail if another thread's bounding or ambient capabilities cannot be read
- Invalidate the previous capability snapshot when capget fails
- Fix cap-audit JSON output for executable names containing invalid UTF-8
- Add on-demand tests to verify kernel interaction. tests/privileged/README.md
- Fix Python capng_updatev calls that fill every optional argument
- Prevent filecap from writing partial capability sets after a staging error
- Preserve configured ambient capabilities in cap-audit service recommendations
- Report incomplete cap-audit traces, return status 2, and withhold advice
- Separate cap-audit JSON/YAML output from workload and diagnostic messages
- Add namespace scope and recommendation eligibility to cap-audit JSON/YAML
- Report unknown privilege state and incomplete inspections in netcap advanced
- Use effective UID for netcap's non-root status and report both UIDs
- Fix cap-audit YAML output for executable names with control characters
- Mark cap-audit traces incomplete for capabilities newer than its build
- Reject systemd specifiers and ${NAME} in cap-audit --service ExecStart
- Keep DynamicUser in cap-audit service advice instead of naming nobody
- Report the actual error when cap-audit aborts a target launch
- Enforce NoNewPrivileges for DynamicUser services in cap-audit --service
- Add capng_last_cap to report the running kernel's highest capability
- Add capng_update_list for counted updates in C and Python
- Add CAPNG_SET_NO_NEW_PRIVS to capng_change_id
- Remove temporary staged capabilities when capng_change_id fails
- Keep staged settings and apply other sets if capng_apply probing fails
- Add cap-audit --follow-descendants to trace children after parent exit
- Honor repeated AmbientCapabilities= directives in cap-audit --service
- Add L2CAP and SCO socket inventory to netcap --advanced
- Show packet sockets receiving on all interfaces as wildcards in netcap
- List capabilities newer than the build headers in netcap --advanced
- Distinguish absent protocols from failed socket reads in netcap --advanced
- Fix netcap --advanced builds with Linux 3.8 kernel headers
- Report unsupported ambient sets as empty with older kernel headers
- Keep filecap reporting after a file with malformed capability data
- Fix netcap --advanced attributing reuseport to the wrong socket
- Accept cap_N capability names in capng_name_to_capability and filecap
- Reject unrecognized flags in capng_change_id
- Add CAPNG_SUPPORTS_NO_NEW_PRIVS to detect CAPNG_SET_NO_NEW_PRIVS
- Fix capability names in cap-audit's Python code recommendation
- Check capng_updatev results in cap-audit's code recommendations
- Escape backslashes in untrusted text shown by the utilities

--===============8204556473054400213==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-dbg: PKGSIZE changed from 367344 to 409904 (+12%)
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-dev: PKGSIZE changed from 5296 to 6648 (+26%)
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-doc: FILELIST: added "/usr/share/man/man3/capng_update_list.3 /usr/share/man/man3/capng_last_cap.3"
packages/x86-64-v3-poky-linux/libcap-ng/libcap-ng-doc: PKGSIZE changed from 43133 to 49065 (+14%)

--===============8204556473054400213==--
