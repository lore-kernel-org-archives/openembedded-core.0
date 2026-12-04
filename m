Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3066.1796407244603859123
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=L9xPiGqn;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=ZEzQnFu4;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a242374f64-a4d3de5a-dc38-4b7c-9120-a5b574fba78a-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407250;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=z37UeZNIKLJqksoX+sBXrexTXQrpmir1E/eveWkNQHo=;
	b=L9xPiGqnHrRLmja5hm6h6ReFdUxMPr/fnLVAyP3pKE/jbXWDj4yu1uQdbBGY/OSW
	nHGIAT6cpvtdf5qZYXZpyFG/XinUzF3SvMQnWBeSbUAgFG3pVYsEruSpCskzy1E2Svv
	d7RKU/2tstdqmY5hsM0+M3FKaHxbnoPYHPCbDkH0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407250;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=z37UeZNIKLJqksoX+sBXrexTXQrpmir1E/eveWkNQHo=;
	b=ZEzQnFu4ulV4FPh3nRY8sq/rVvnC0MpsjojXvwFr6n/wBYVWiQUHIsD9fouyOnx3
	JpRE6Ylf4ipinJoeDEiGNxIFX0+2MRtsXsJGfQW8gzFPiXEqR33EaseNLRMEtunNN86
	XkyZzmG58Xk24Kypat/Awh/Ar12bjhXc+c4Iuxxo=
Content-Type: multipart/mixed; boundary="===============5783023497027064367=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] tcf-agent: upgrading to 1.11.2 SUCCEEDED
Message-ID: <010101a242374f64-a4d3de5a-dc38-4b7c-9120-a5b574fba78a-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:50 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:01:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252065

--===============5783023497027064367==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *tcf-agent* to *1.11.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-tcf-agent-upgrade-1.11.1-1.11.2.patch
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
From b72ad72c33f34eff0ac7fa3e58b5def9bc9d3930 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 15:13:05 +0000
Subject: [PATCH] tcf-agent: upgrade 1.11.1 -> 1.11.2

---
 .../tcf-agent/{tcf-agent_1.11.1.bb => tcf-agent_1.11.2.bb}        | 0
 1 file changed, 0 insertions(+), 0 deletions(-)
 rename meta/recipes-devtools/tcf-agent/{tcf-agent_1.11.1.bb => tcf-agent_1.11.2.bb} (100%)

diff --git a/meta/recipes-devtools/tcf-agent/tcf-agent_1.11.1.bb b/meta/recipes-devtools/tcf-agent/tcf-agent_1.11.2.bb
similarity index 100%
rename from meta/recipes-devtools/tcf-agent/tcf-agent_1.11.1.bb
rename to meta/recipes-devtools/tcf-agent/tcf-agent_1.11.2.bb
-- 
2.47.1


--===============5783023497027064367==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-tcf-agent-upgrade-1.11.1-1.11.2.patch"

RnJvbSBiNzJhZDcyYzMzZjM0ZWZmMGFjN2ZhM2U1OGI1ZGVmOWJjOWQzOTMwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNToxMzowNSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHRj
Zi1hZ2VudDogdXBncmFkZSAxLjExLjEgLT4gMS4xMS4yCgotLS0KIC4uLi90Y2YtYWdlbnQve3Rj
Zi1hZ2VudF8xLjExLjEuYmIgPT4gdGNmLWFnZW50XzEuMTEuMi5iYn0gICAgICAgIHwgMAogMSBm
aWxlIGNoYW5nZWQsIDAgaW5zZXJ0aW9ucygrKSwgMCBkZWxldGlvbnMoLSkKIHJlbmFtZSBtZXRh
L3JlY2lwZXMtZGV2dG9vbHMvdGNmLWFnZW50L3t0Y2YtYWdlbnRfMS4xMS4xLmJiID0+IHRjZi1h
Z2VudF8xLjExLjIuYmJ9ICgxMDAlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29s
cy90Y2YtYWdlbnQvdGNmLWFnZW50XzEuMTEuMS5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy90
Y2YtYWdlbnQvdGNmLWFnZW50XzEuMTEuMi5iYgpzaW1pbGFyaXR5IGluZGV4IDEwMCUKcmVuYW1l
IGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3RjZi1hZ2VudC90Y2YtYWdlbnRfMS4xMS4xLmJi
CnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvdGNmLWFnZW50L3RjZi1hZ2VudF8xLjEx
LjIuYmIKLS0gCjIuNDcuMQoK

--===============5783023497027064367==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/tcf-agent: PV changed from "1.11.1" to "1.11.2"
packages/x86-64-v3-poky-linux/tcf-agent: SRC_URI changed from "git://gitlab.eclipse.org/eclipse/tcf/tcf.agent.git;protocol=https;branch=1.11;tag=1.11.1 file://tcf-agent.init file://tcf-agent.service" to "git://gitlab.eclipse.org/eclipse/tcf/tcf.agent.git;protocol=https;branch=1.11;tag=1.11.2 file://tcf-agent.init file://tcf-agent.service"
packages/x86-64-v3-poky-linux/tcf-agent: PKGV changed from 1.11.1 [default] to 1.11.2 [default]
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-dbg: PV changed from "1.11.1" to "1.11.2"
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-dbg: PKGV changed from 1.11.1 [default] to 1.11.2 [default]
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-dev: PV changed from "1.11.1" to "1.11.2"
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-dev: PKGV changed from 1.11.1 [default] to 1.11.2 [default]
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-doc: PV changed from "1.11.1" to "1.11.2"
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-doc: PKGV changed from 1.11.1 [default] to 1.11.2 [default]
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-locale: PV changed from "1.11.1" to "1.11.2"
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-locale: PKGV changed from 1.11.1 [default] to 1.11.2 [default]
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-src: PV changed from "1.11.1" to "1.11.2"
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-src: FILELIST: directory renamed /usr/src/debug/tcf-agent/1.11.1/tcf/main -> /usr/src/debug/tcf-agent/1.11.2/tcf/main, directory renamed /usr/src/debug/tcf-agent/1.11.1/tcf/http -> /usr/src/debug/tcf-agent/1.11.2/tcf/http, directory renamed /usr/src/debug/tcf-agent/1.11.1/machine/x86_64/tcf -> /usr/src/debug/tcf-agent/1.11.2/machine/x86_64/tcf, directory renamed /usr/src/debug/tcf-agent/1.11.1/machine/riscv/tcf -> /usr/src/debug/tcf-agent/1.11.2/machine/riscv/tcf, directory renamed /usr/src/debug/tcf-agent/1.11.1/machine/i386/tcf -> /usr/src/debug/tcf-agent/1.11.2/machine/i386/tcf, directory renamed /usr/src/debug/tcf-agent/1.11.1/machine/sparc/tcf -> /usr/src/debug/tcf-agent/1.11.2/machine/sparc/tcf, directory renamed /usr/src/debug/tcf-agent/1.11.1/tcf/services -> /usr/src/debug/tcf-agent/1.11.2/tcf/services, directory renamed /usr/src/debug/tcf-agent/1.11.1/machine/ppc64/tcf -> /usr/src/debug/tcf-agent/1.11.2/machine/ppc64/tcf, dir
 ectory renamed /usr/src/debug/tcf-agent/1.11.1/machine/a64/tcf -> /usr/src/debug/tcf-agent/1.11.2/machine/a64/tcf, directory renamed /usr/src/debug/tcf-agent/1.11.1/machine/riscv64/tcf -> /usr/src/debug/tcf-agent/1.11.2/machine/riscv64/tcf, directory renamed /usr/src/debug/tcf-agent/1.11.1/system/GNU/Linux/tcf -> /usr/src/debug/tcf-agent/1.11.2/system/GNU/Linux/tcf, directory renamed /usr/src/debug/tcf-agent/1.11.1/machine/microblaze/tcf -> /usr/src/debug/tcf-agent/1.11.2/machine/microblaze/tcf, directory renamed /usr/src/debug/tcf-agent/1.11.1/tcf/framework -> /usr/src/debug/tcf-agent/1.11.2/tcf/framework, directory renamed /usr/src/debug/tcf-agent/1.11.1/machine/arm/tcf -> /usr/src/debug/tcf-agent/1.11.2/machine/arm/tcf, directory renamed /usr/src/debug/tcf-agent/1.11.1/machine/microblaze64/tcf -> /usr/src/debug/tcf-agent/1.11.2/machine/microblaze64/tcf, directory renamed /usr/src/debug/tcf-agent/1.11.1/machine/powerpc/tcf -> /usr/src/debug/tcf-agent/1.11.2/machine/powerpc/tcf
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-src: PKGV changed from 1.11.1 [default] to 1.11.2 [default]
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-staticdev: PV changed from "1.11.1" to "1.11.2"
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent-staticdev: PKGV changed from 1.11.1 [default] to 1.11.2 [default]
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent: PV changed from "1.11.1" to "1.11.2"
packages/x86-64-v3-poky-linux/tcf-agent/tcf-agent: PKGV changed from 1.11.1 [default] to 1.11.2 [default]

--===============5783023497027064367==--
