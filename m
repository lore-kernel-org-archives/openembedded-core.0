Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3976.1796795595151279971
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:53:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=rX6cQDSz;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=OcOrBczT;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a2595cf67b-d50fb50b-e31c-452a-a282-aeabc75fcfa6-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796795594;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=fhptjSNOjzwxIZLz88e5YpQ51Ax/RlrssP8h6mo9puk=;
	b=rX6cQDSzgHGAriZg1/9UC/hbxxJmVLsGlu/QMFvsm15sxUs40+0K0ibA+Pfwx9qO
	6YzOCNe0l8DBOD1Fclwl8Fq88oCE9VQy4GeS4i+DdeoLBwbv0Wz9aD4tF49AV1n3B5e
	3FlZPEeHNJz04GdAQIcpPE0wn7iafIVdxK6VStCc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796795594;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=fhptjSNOjzwxIZLz88e5YpQ51Ax/RlrssP8h6mo9puk=;
	b=OcOrBczTnPeifrUWy+8xkorV+51IFJYloU76N8ExJc31jlCEwPPlqQSbukf8X966
	4ZhMG8DeHdJ5vofMKdSPnzjElO4LeTQD626FpX2jzRNtm5WGEaYwW9oDExGKWut+9Z0
	jFYXlUEIKjW6ZQ+KcBi9HsLwHjYUCTK9FsFq5Ce4=
Content-Type: multipart/mixed; boundary="===============8838591579682097453=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Khem Raj <raj.khem@gmail.com>, Khem Raj <raj.khem@gmail.com>, 
	Khem Raj <raj.khem@gmail.com>, Khem Raj <raj.khem@gmail.com>, 
	Khem Raj <raj.khem@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH]
 go,go-cross-x86-64-v3,go-cross-canadian-x86-64,go-crosssdk-x86_64-pokysdk-linux,go-runtime:
 upgrading to 1.27.5 FAILED
Message-ID: <010101a2595cf67b-d50fb50b-e31c-452a-a282-aeabc75fcfa6-000000@us-west-2.amazonses.com>
Date: Wed, 9 Dec 2026 05:53:14 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:53:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252326

--===============8838591579682097453==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *go,go-cross-x86-64-v3,go-cross-canadian-x86-64,go-crosssdk-x86_64-pokysdk-linux,go-runtime* to *1.27.5* has Failed(get_env).

Detailed error information:

Empty environment returned
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 2020 entries from dependency cache.

Summary: There was 1 ERROR message, returning a non-zero exit code.



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============8838591579682097453==--
