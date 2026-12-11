Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15125.1797004850422912671
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:00:50 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=S2FtHsN9;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2700A143D
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:47 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 77EEB3F7B4
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797004849; bh=1ohd0acTf4JTx9go1MqI5BEUx/qwYMicvwAGzdZuqLg=;
	h=From:To:Subject:Date:From;
	b=S2FtHsN9rmufIdcJSaCvZE1sa9A5s6kTk18K4pJ+eygxm6YCU8F2Cs2MTVW2hboJB
	 pIsPcg1A2d51K4CkSRZgUZLVW/FoStCy2tjskaTZXREyixuhhnAuBDKCZChCkIY8KS
	 vm0azc/bOkU9wL/zZ6Mln9NTnw3Uosa0t8euaUWg=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/8] More python module merging
Date: Fri, 11 Dec 2026 16:00:36 +0000
Message-ID: <20261211160044.1841909-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:00:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252655
Content-Type: text/plain; charset="utf-8"

Hi,

Another block of python3 module merging. This merges a number of very com=
mon
packages into core, and also a number of tiny packages.  For people wonde=
ring
if this is going to make the core package huge, the size of -core goes fr=
om
~14MB to ~15MB.

Cheers,
Ross

Ross Burton (8):
  python3: fix sorting order in the manifest
  python3: merge datetime into core
  python3: merge -terminal into -core
  python3: merge -unixadmin into -core
  python3: merge -shell into -core
  python3: merge -pickle into -core
  python3: merge -image into -core
  python3: merge -audio into -core

 .../python/python3/python3-manifest.json      | 136 +++++-------------
 1 file changed, 33 insertions(+), 103 deletions(-)

--=20
2.43.0

