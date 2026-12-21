Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.44735.1797832462923705963
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 21:54:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=TDgMXRiF;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B13024E41A64;
	Mon, 21 Dec 2026 05:54:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 66C5D60360;
	Mon, 21 Dec 2026 05:54:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E7E7D103C1257;
	Mon, 21 Dec 2026 06:54:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797832459; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=eG0LSJk+BMmUY33yi7k/dmhjNXq9IPiV7YrXc3ucdg8=;
	b=TDgMXRiFaLR6pK56L4kv+3dejgC5AET0yXyZE8ougMXNLfwkVca+OQ5fG6g58hAxKu+HOh
	QTH27cRtYTDTDB97QiSCDlDiuc0t50NpRKCm8SzoZu0A+LgTiiC6JLRvLLD1EGHEOnxp9/
	o+8Q/muWuqLZhV5nqTAHkIDcyTWprPoWx3F9KHvg5km2mq6e7cbTNNrovlyEMpRbVXZC6q
	aJigtlUe/NE3H7zvPIXSAHGgoRcZucM/91xdDAgpyj5PYaqPJ3adkQRn53vDWJ4uBVdB1Z
	TQZUEYqxaw7PaBzorYsXiyI/nMp6ge+bWVuk1r6zS4hsB0NIAn88Xf4z1W8sEA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 06:54:15 +0100
Message-Id: <DNQ6F02P5947.1E7NCJT7BQYVL@bootlin.com>
Subject: Re: [OE-core] [PATCH] systemd: upgrade 262.2 -> 263
Cc: <Randy.MacLeod@windriver.com>, <quic_vkraleti@quicinc.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <SaiSireesha.T@windriver.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261218211825.3485636-1-saisireesha.t@windriver.com>
In-Reply-To: <20261218211825.3485636-1-saisireesha.t@windriver.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 05:54:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253441

On Fri Dec 18, 2026 at 10:18 PM CET, Sai Sireesha via openembedded-core T w=
rote:
> Compare: https://github.com/systemd/systemd/compare/v262.2...v263
>
> - Refresh Handle-missing-STATX_MNT_ID patch context (chase.c gained
>   CHASE_MUST_BE_REGULAR_FS between 262.2 and 263)
> - Add FILES entries for new installed paths:
>     - ${sysconfdir}/machine-tags.d, ${nonarch_libdir}/machine-tags.d
>     - udev rules: 60-persistent-usb, 61-block-hwdb, 80-thunderbolt
>
> Signed-off-by: Sai Sireesha T <saisireesha.t@windriver.com>
> ---

Hi,

Thanks for your patch.

It looks like this is breaking the
systemd.SystemdBasicTests.test_systemd_failed test:

Traceback (most recent call last):
  File "/srv/pokybuild/yocto-worker/no-x11/build/layers/openembedded-core/m=
eta/lib/oeqa/runtime/cases/systemd.py", line 100, in test_systemd_failed
    output +=3D self.systemctl('status --full --failed')
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/srv/pokybuild/yocto-worker/no-x11/build/layers/openembedded-core/m=
eta/lib/oeqa/runtime/cases/systemd.py", line 26, in systemctl
    self.assertEqual(status, expected, message)
AssertionError: 3 !=3D 0 : SYSTEMD_BUS_TIMEOUT=3D240s systemctl status --fu=
ll --failed
x seatd.service - Seat management daemon
     Loaded: loaded (/usr/lib/systemd/system/seatd.service; enabled; preset=
: enabled)
     Active: failed (Result: start-limit-hit) since Sun 2026-12-20 19:52:51=
 UTC; 1min 10s ago
   Duration: 37ms
 Invocation: dd47d64180cd48d99d3955a7847c22d0
       Docs: man:seatd(1)
   Main PID: 344 (code=3Dexited, status=3D1/FAILURE)
   Mem peak: 1.9M
        CPU: 36ms
...
RESULTS - systemd.SystemdBasicTests.test_systemd_failed: FAILED (1.77s)

https://autobuilder.yoctoproject.org/valkyrie/#/builders/25/builds/5244

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

