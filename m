Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5472.1796105131268211724
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:05:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=eKycOxFf;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=R+x6TOqY;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a230355152-942cc36d-9c09-4bcb-ad82-f9542f231e4b-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796105130;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=GqrQYJ6Qk0xT4OJg8/mIams0e/L3mClT9t1rmr4FH+8=;
	b=eKycOxFfw0uqTx2E/SrzCjT9yThNukMG8uPpRdhvd83z7DDphd32Y+I6zJtq855K
	YE9dY0Yej0LPePPTcHgDItd0Qlp0UpZc62El/N36sKvyMvyus9nqB/eH48ByWiXxY97
	B5AEwPSyxP0ip6dviCJ5scrj4VBYPK8X8dVJ6Q6Y=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796105130;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=GqrQYJ6Qk0xT4OJg8/mIams0e/L3mClT9t1rmr4FH+8=;
	b=R+x6TOqYfFJUIRIjJgPMyknThiEi8WnBfcNcKU/PGqjNNpSwojaAhihDQQ0ozjZS
	X7uh7zYt+06U0JM4CSFofA1RI61eANJyvrGSnyWJSyra5AWKH+tdQbPlo40icJA91yV
	M+5WcxPaX1o2CJXBDLgRK3SEbxjkDkLcyXkBoCIg=
Content-Type: multipart/mixed; boundary="===============8646936058785169825=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Richard Purdie <richard.purdie@linuxfoundation.org>, 
	Richard Purdie <richard.purdie@linuxfoundation.org>, 
	Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] qemu-system-native,qemu-native,qemu: upgrading to 11.1.4 FAILED
Message-ID: <010101a230355152-942cc36d-9c09-4bcb-ad82-f9542f231e4b-000000@us-west-2.amazonses.com>
Date: Tue, 1 Dec 2026 06:05:30 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.01-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 06:05:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251676

--===============8646936058785169825==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *qemu-system-native,qemu-native,qemu* to *11.1.4* has Failed(get_env).

Detailed error information:

Empty environment returned
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 2014 entries from dependency cache.

Summary: There was 1 ERROR message, returning a non-zero exit code.



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============8646936058785169825==--
