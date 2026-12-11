Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12310.1796996820406714057
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 05:47:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=VOHZWwWz;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76F8342A60;
	Fri, 11 Dec 2026 13:46:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796996819;
	b=nnmx78VW6Pr6b+YY9sfX2w8pCRDCWSBiL+KQDjQ2BbpHfFHp4btTV4N70w9DKBItWjnz
	 dQ3vcXbwvbcS9BR98Ril+16WTwWWqSBg0k8We8BtH+Gf+0FCsPrSvs658RH1lPlPmQUxd
	 z5x5jY5+Af/S5Hs8Y8c/1wbfcIZtk5LL3VUCk/XHWFn56ghbsboJ8q3OUFfOSCZHmuL5k
	 fE3g20EmJaB/OZymKYuUUwoSzH0SATgehA2nbtwrxXXqpfNwAz0vgWoVGAG5w5P32pzgU
	 VNQFr/m0+d/+K5ay38uwHvIegqN1fgTTZ/w+7Srj0gvLRAjTYDH75jZTL16RhQ2vKIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996819;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wXxvagzPcPrC66XjYUy9bgb1+7jgzFxVazmv7JHU5RY=;
	b=os58ibf5W2vXLF3MdnA6CF+7wWRWbjf7Cy9r0a57cYtCo/hPWAhMY+MX1dVxXGCwRF2F
	 T6D+wgv+ziTz4CrZ+HjxC02asVlY/hY9wPTFerlhW06krE1r618rKi4adg/bp8mF9QXPa
	 /EFxExt35QaIzgswxzeZIdGqBE2Hq/2keMJZhAvu1MtObE5qGSw5OP3C2tWvsgEjlha/Z
	 r0Q3LNQ+R9PHiPQeqVhinujkuan/AzStGx8f5ch4LDbJTr7Of/V4rntWArO4Q7dIakj/m
	 jhGBT6bgqj2+WFYjizwi2yT08sHg/C8/CYVFneaTAwAJCjIMZZWpCCnbYljxll4nG9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B2D681F0093B;
	Fri, 11 Dec 2026 13:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996819;
	bh=wXxvagzPcPrC66XjYUy9bgb1+7jgzFxVazmv7JHU5RY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VOHZWwWzeD8NfYRiWP0y83ipt+C9uCSffSebk6ti7tL9hkwwfiHa2uHuNU9hHhpNB
	 DSfezshMAEHjPpJKlwDox9qKvdaPbnyM0CgBdhNG+hlkgq+m8FpM8FdnwS3i2U/wKH
	 QlIJ6Vutci8ikg7DD78v4HyoiXKAwRAV3872aLn4sURbmrrg42tvgXI2aPYvfS74O6
	 Yk7F9sapjV4Cj0+SupJJBwWewX6riDrIHY5vGFHdepnSDjgr0geEjLn+McOce0veYk
	 7GWCgvBQXoypY5u2LT8RQUo7br+Sa5qav1TJCKzpT9o7Wb7DWiJzzi8CWIKCXYmk1x
	 XQq/NzwmNyCrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 426BC52846;
	Fri, 11 Dec 2026 13:46:58 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Subject: [PATCH 0/2] spdx30: record the upstream URLs of backported patches
Date: Fri, 11 Dec 2026 13:46:41 +0000
Message-Id: <20261211-spdx-upstream-v1-0-73b9255b3213@ericsson.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAML+G2sC/yXMQQ7CIBBA0auQWUvSmUWxXsW4wDLqNBEJA6YJ6
 d1LdfkW/zdQzsIKF9Mg81dUPrEDTwbml49PthK6gQYakRCtprDamrRk9m+L7Eea3NkNjqA3KfN
 D1t/vevtb633huRwT2LYd1SHNyHEAAAA=
X-Change-ID: 20261211-spdx-upstream-1ea629787072
To: JPEWhacker@gmail.com, openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796996817; l=3024;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=m0N4uJ4W9tP4AyHGEI6j4yM4a+r8VzDWVFNZTbaHlA8=;
 b=BHS9vbXKLIN1gyv63oSq46JpWLDIhFxX4kivJLQLQaLB7utDMRyoQVPM8vJtmP+NIfih3gjCR
 omE769kTxyOBdE9EOE70SU6ARx1STpGTBeyPL0DOXiDLQ1f7pt+BqsY
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 13:47:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252628

The SPDX 3 output marks patches as software_File with the patch purpose,
but drops where a backport comes from. Add it to the patch file.

For each URL in "Upstream-Status: Backport [...]", the software_File gets
a vcs ExternalRef. The locator is only the URL, like the vcs reference of
git downloads. A commit that follows a URL is added to the comment of the
reference, as the URL alone may name only the repository. Only full
40 character commits are taken, to not mistake dates or words for one.
The same URL is not added twice.

The refs are added to the patch files of the build document and of the
static document, where the VEX patchedBy relationship links the CVEs to the
patch files. 

It is always on, and reads the start of each patch once more. Headers that
spread the URLs over several lines (only ruby has one in oe-core), remote
patches and other schemes than http(s) and git are not handled. The
Upstream-Status regex of patchtest could use the new helper in a
follow-up.

Example of output, the externalRef is the new part.

    {
      "type": "software_File",
      "spdxId": "http://spdx.org/spdxdocs/util-linux-native-311487df-a828-5ece-9030-a69e2f32a233/70f7878fd1ad265b3a81627e8332eb41eb256c61c3102cd384eaab3b4e57e393/source/10",
      "software_primaryPurpose": "patch",
      "creationInfo": "_:CreationInfo20",
      "externalRef": [
        {
          "type": "ExternalRef",
          "comment": "Upstream-Status: Backport",
          "externalRefType": "vcs",
          "locator": [
            "https://github.com/util-linux/util-linux/commit/ab519f323c620a32b21a0861285f1a4a5591d3dc"
          ]
        }
      ],
      "name": "0001-tests-flock-increase-wait-for-flock-child-timeout.patch",
      "verifiedUsing": [
    [...]

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
Daniel Turull (2):
      lib/oe/patch: add get_upstream_status()
      spdx30: add upstream backport refs to patch files

 .../spdx/files/0001-backport-cve.patch             |  9 +++++
 .../spdx/files/0002-backport-two-urls.patch        |  8 ++++
 .../spdx/files/0003-backport-bare.patch            |  8 ++++
 .../spdx/files/0004-backport-git.patch             |  8 ++++
 .../spdx/files/0005-backport-punctuation.patch     |  8 ++++
 .../spdx/files/0006-backport-gitweb.patch          |  8 ++++
 .../recipes-test/spdx/spdx-backport-test_1.0.bb    | 19 +++++++++
 meta/lib/oe/patch.py                               | 12 ++++++
 meta/lib/oe/qa.py                                  |  3 +-
 meta/lib/oe/spdx30_tasks.py                        | 45 +++++++++++++++++-----
 meta/lib/oeqa/selftest/cases/oelib/patch.py        | 23 +++++++++++
 meta/lib/oeqa/selftest/cases/spdx.py               | 39 +++++++++++++++++++
 12 files changed, 179 insertions(+), 11 deletions(-)
---
base-commit: 1e67321f4f1cffca310e4dbddaaa2674f4acc62e
change-id: 20261211-spdx-upstream-1ea629787072

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


