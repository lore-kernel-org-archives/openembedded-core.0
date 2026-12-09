Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3977.1796795595397095092
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:53:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=guQnQXz6;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=xHnq6yvL;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a2595cf682-da8efc3c-dcb1-4ae4-b548-84954d0f6d46-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796795594;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=Zga7JbUca5vxCDjrLOA0Igj4WUvj52MPY8RKpCLjD+c=;
	b=guQnQXz6k4cp790K+XE1A4Z5/jZk9K9miCSHXhjRCnQJfaycZxcjz1GJC9Fnga8X
	UZnGh2fI9ClT9baEp3gMw/GCzQsFVEkf48MlgmGN/ekQ+dfh0bi71Z8N1N64SuaS+sr
	LV2SrnHvYIx+nAHi8itP0UqD6lOQoHOPFELh1ppw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796795594;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=Zga7JbUca5vxCDjrLOA0Igj4WUvj52MPY8RKpCLjD+c=;
	b=xHnq6yvLKyWUEy9vEUi23L0+UhVwUPqeCSJ6S8qSJUFEFGPZixDUPybb/h3ttmVt
	deM4y0y1D1bpzVtrxGYbF0r/TvsALA3Mfh2q9g4mz6HUNpH8qamIjzNbhz/RA3mwo3K
	W45OubcgyWG0z7cSbxfLj3ZDgksOgfu9qb0xhobI=
Content-Type: multipart/mixed; boundary="===============5006775931530366775=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] grub,grub-efi: upgrading to 2.18 FAILED
Message-ID: <010101a2595cf682-da8efc3c-dcb1-4ae4-b548-84954d0f6d46-000000@us-west-2.amazonses.com>
Date: Wed, 9 Dec 2026 05:53:14 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:53:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252327

--===============5006775931530366775==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *grub,grub-efi* to *2.18* has Failed(get_env).

Detailed error information:

Empty environment returned
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2020 targets, 60 skipped, 0 masked, 0 errors.
Removing 7 recipes from the cortexa15t2hf-neon sysroot...done.
Removing 6 recipes from the qemuarm sysroot...done.

Summary: There was 1 ERROR message, returning a non-zero exit code.



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============5006775931530366775==--
