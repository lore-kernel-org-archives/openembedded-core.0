Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3063.1796407243329243674
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=HiRJhZX4;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=O3kgvThk;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a242374f16-8d93c54b-ef47-4b2d-961b-88e7a5675eef-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407250;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=y/lI8Oaug2NqXHPvmdemI7U95aMFES920gGXBXh6KqI=;
	b=HiRJhZX4b0dbW/z/WeL3+2dclUrHLRL/o+SfSBD7xbySwSXRnrKruxsyAUB6Oz4J
	WFoKcj4Rsh5VT8VIO/myG42DGY3fVRgV+xpBVj/zHvsruRo34eEvanJLzlqVta/PXIH
	rlhOzfRFwJ0BvEFxRgO5+gKvCMJQoDSNGkZbGi7Q=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407250;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=y/lI8Oaug2NqXHPvmdemI7U95aMFES920gGXBXh6KqI=;
	b=O3kgvThkiWqianT8E92FAIUYhnSdT8Hu+44qrnBY1RWG7WVPpb7tWuiQyk4MZoKA
	DggXpU6GJQY1Dqjhq1cznikE0bOodl4E6RlICva2b3EaS5GTfbUQgiT6wbIcteh60ZO
	mg8HHskF7lJ8c1wp0ujE0P02+rJmvR1I/Qvadwn8=
Content-Type: multipart/mixed; boundary="===============8942021768470051134=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: =?utf-8?b?Wm9sdMOhbiBCw7ZzesO2cm3DqW55aSA8emJvc3pvckBnbWFpbC5jb20+?=@yoctoproject.org
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] rpm-sequoia-crypto-policy: upgrading to
 e8bf08b2eb8b9ad6dddd2090e2aad54fdb6d2103 SUCCEEDED
Message-ID: <010101a242374f16-8d93c54b-ef47-4b2d-961b-88e7a5675eef-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:50 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252064

--===============8942021768470051134==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *rpm-sequoia-crypto-policy* to *e8bf08b2eb8b9ad6dddd2090e2aad54fdb6d2103* has Succeeded.

Next steps:
    - apply the patch: git am 0001-rpm-sequoia-crypto-policy-upgrade-to-latest-revision.patch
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
From 509722588bb9b53981ff69d63ddaece6e823d4e9 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 15:10:24 +0000
Subject: [PATCH] rpm-sequoia-crypto-policy: upgrade to latest revision

openssh: remove @openssh.com off ssh-mldsa44-ed25519
---
 .../rpm-sequoia/rpm-sequoia-crypto-policy_git.bb                | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/rpm-sequoia/rpm-sequoia-crypto-policy_git.bb b/meta/recipes-devtools/rpm-sequoia/rpm-sequoia-crypto-policy_git.bb
index ab6a3755e5..35f849f05c 100644
--- a/meta/recipes-devtools/rpm-sequoia/rpm-sequoia-crypto-policy_git.bb
+++ b/meta/recipes-devtools/rpm-sequoia/rpm-sequoia-crypto-policy_git.bb
@@ -10,7 +10,7 @@ inherit allarch python3native
 
 SRC_URI = "git://gitlab.com/redhat-crypto/fedora-crypto-policies.git;protocol=https;branch=master"
 
-SRCREV = "14a7b30a95489e38e63c61779e2410cbf5884613"
+SRCREV = "e8bf08b2eb8b9ad6dddd2090e2aad54fdb6d2103"
 UPSTREAM_CHECK_COMMITS = "1"
 
 do_compile () {
-- 
2.47.1


--===============8942021768470051134==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="rpm-sequoia-crypto-policy-changelog.txt"

openssh: remove @openssh.com off ssh-mldsa44-ed25519

--===============8942021768470051134==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-rpm-sequoia-crypto-policy-upgrade-to-latest-revision.patch"

RnJvbSA1MDk3MjI1ODhiYjliNTM5ODFmZjY5ZDYzZGRhZWNlNmU4MjNkNGU5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNToxMDoyNCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHJw
bS1zZXF1b2lhLWNyeXB0by1wb2xpY3k6IHVwZ3JhZGUgdG8gbGF0ZXN0IHJldmlzaW9uCgpvcGVu
c3NoOiByZW1vdmUgQG9wZW5zc2guY29tIG9mZiBzc2gtbWxkc2E0NC1lZDI1NTE5Ci0tLQogLi4u
L3JwbS1zZXF1b2lhL3JwbS1zZXF1b2lhLWNyeXB0by1wb2xpY3lfZ2l0LmJiICAgICAgICAgICAg
ICAgIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0p
CgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS1zZXF1b2lhL3JwbS1zZXF1
b2lhLWNyeXB0by1wb2xpY3lfZ2l0LmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS1zZXF1
b2lhL3JwbS1zZXF1b2lhLWNyeXB0by1wb2xpY3lfZ2l0LmJiCmluZGV4IGFiNmEzNzU1ZTUuLjM1
Zjg0OWYwNWMgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0tc2VxdW9pYS9y
cG0tc2VxdW9pYS1jcnlwdG8tcG9saWN5X2dpdC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcnBtLXNlcXVvaWEvcnBtLXNlcXVvaWEtY3J5cHRvLXBvbGljeV9naXQuYmIKQEAgLTEwLDcg
KzEwLDcgQEAgaW5oZXJpdCBhbGxhcmNoIHB5dGhvbjNuYXRpdmUKIAogU1JDX1VSSSA9ICJnaXQ6
Ly9naXRsYWIuY29tL3JlZGhhdC1jcnlwdG8vZmVkb3JhLWNyeXB0by1wb2xpY2llcy5naXQ7cHJv
dG9jb2w9aHR0cHM7YnJhbmNoPW1hc3RlciIKIAotU1JDUkVWID0gIjE0YTdiMzBhOTU0ODllMzhl
NjNjNjE3NzllMjQxMGNiZjU4ODQ2MTMiCitTUkNSRVYgPSAiZThiZjA4YjJlYjhiOWFkNmRkZGQy
MDkwZTJhYWQ1NGZkYjZkMjEwMyIKIFVQU1RSRUFNX0NIRUNLX0NPTU1JVFMgPSAiMSIKIAogZG9f
Y29tcGlsZSAoKSB7Ci0tIAoyLjQ3LjEKCg==

--===============8942021768470051134==--
