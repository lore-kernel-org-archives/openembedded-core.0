Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71946.1797931829733913961
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=FDhoboId;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5BCFE4E41A6F;
	Tue, 22 Dec 2026 09:30:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 289E6602E5;
	Tue, 22 Dec 2026 09:30:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 31805103C2049;
	Tue, 22 Dec 2026 10:30:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797931826; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CfepVX0hd61Vosps4Sr07k47lWFuxoq5C7lZeG+r/jA=;
	b=FDhoboIddijyWIGIcOGJqkCisibN3Iyk48bhJPFHnHk1c2hltJQ4a2Ki+L6oVat+Iqb//r
	EloNk7ArIdzWuqCHa/9ksccADqvtiO3jLF8iBb7yc2IB+fIKw0dzI0u5HtKBSedoxczIXF
	FTGRhcIHZGqLW20yg5pT9EPg/W8OMrAbFU7M8gk0mOvxInaimLITHwrgiQdJpPqxcxvBvX
	HRsOVe46eF6a6JFoWK0NzAVBxD13ZK/WSKrvo9Z+HoCHdFCcDMwjCT+q+vAP9ntirmDr+Y
	TQAiFaQIyJopE1sKgZ5cL12mPp2y/ti/+1Bh4WNNOUipcn1AQORihubEpT7hiQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 10:30:22 +0100
Message-Id: <DNR5N0QTBEDZ.1WPQOU7I3YWKW@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: "Tirumala Pudi, Sai Sireesha" <SaiSireesha.T@windriver.com>,
 "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] systemd: upgrade 262.2 -> 263
Cc: "MacLeod, Randy" <Randy.MacLeod@windriver.com>,
 "quic_vkraleti@quicinc.com" <quic_vkraleti@quicinc.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261218211825.3485636-1-saisireesha.t@windriver.com>
 <DNQ6F02P5947.1E7NCJT7BQYVL@bootlin.com>
 <SA7PR11MB9594D925EC8EBAC4760DAB13E8592@SA7PR11MB9594.namprd11.prod.outlook.com>
In-Reply-To: <SA7PR11MB9594D925EC8EBAC4760DAB13E8592@SA7PR11MB9594.namprd11.prod.outlook.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253556

Hi Sai Sireesha,

On Mon Dec 21, 2026 at 5:42 PM CET, Sai Sireesha Tirumala Pudi wrote:
> Hi Mathieu,
>
> The Yocto autobuilder test results for the December 20 baseline build (20=
261220-49) - the last build before my patch was submitted:
>  https://valkyrie.yocto.io/pub/non-release/20261220-49/testresults/<https=
://valkyrie.yocto.io/pub/non-release/20261220-49/testresults/>
>
> systemd.SystemdBasicTests.test_systemd_failed already appears in the fail=
ed test cases list for the no-x11 builder (runtime_core-image-weston_qemux8=
6-64_20261220083049) in that baseline. The same failure also appears for me=
ta-arm (runtime_core-image-weston_sbsa-ref_20261220084345).
>

Sorry, I do not get your point here: this test result link does
correspond to the build I referenced in my previous mail. So yes, it
does contain the failure.

Thanks,
Mathieu

> The specific failing unit in the log is seatd.service (start-limit-hit, s=
tatus=3D1/FAILURE). I haven't traced the exact reason for seatd's failure i=
n the QEMU environment but given this same failure appears in the baseline =
build from before my patch, it appears to be pre-existing and not introduce=
d by the 262.2 -> 263 upgrade.
>
> Best,
> Sai Sireesha T
> Linux Engineer - Sys
> OSS Platform Group
> [cid:81103124-8755-4320-8fdd-6aeafa456903]
>
>
>
> ________________________________
> From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
> Sent: Sunday, December 20, 2026 11:54 PM
> To: Tirumala Pudi, Sai Sireesha <SaiSireesha.T@windriver.com>; openembedd=
ed-core@lists.openembedded.org <openembedded-core@lists.openembedded.org>
> Cc: MacLeod, Randy <Randy.MacLeod@windriver.com>; quic_vkraleti@quicinc.c=
om <quic_vkraleti@quicinc.com>
> Subject: Re: [OE-core] [PATCH] systemd: upgrade 262.2 -> 263
>
> CAUTION: This email comes from a non Wind River email account!
> Do not click links or open attachments unless you recognize the sender an=
d know the content is safe.
>
> On Fri Dec 18, 2026 at 10:18 PM CET, Sai Sireesha via openembedded-core T=
 wrote:
>> Compare: https://github.com/systemd/systemd/compare/v262.2...v263
>>
>> - Refresh Handle-missing-STATX_MNT_ID patch context (chase.c gained
>>   CHASE_MUST_BE_REGULAR_FS between 262.2 and 263)
>> - Add FILES entries for new installed paths:
>>     - ${sysconfdir}/machine-tags.d, ${nonarch_libdir}/machine-tags.d
>>     - udev rules: 60-persistent-usb, 61-block-hwdb, 80-thunderbolt
>>
>> Signed-off-by: Sai Sireesha T <saisireesha.t@windriver.com>
>> ---
>
> Hi,
>
> Thanks for your patch.
>
> It looks like this is breaking the
> systemd.SystemdBasicTests.test_systemd_failed test:
>
> Traceback (most recent call last):
>   File "/srv/pokybuild/yocto-worker/no-x11/build/layers/openembedded-core=
/meta/lib/oeqa/runtime/cases/systemd.py", line 100, in test_systemd_failed
>     output +=3D self.systemctl('status --full --failed')
>               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/srv/pokybuild/yocto-worker/no-x11/build/layers/openembedded-core=
/meta/lib/oeqa/runtime/cases/systemd.py", line 26, in systemctl
>     self.assertEqual(status, expected, message)
> AssertionError: 3 !=3D 0 : SYSTEMD_BUS_TIMEOUT=3D240s systemctl status --=
full --failed
> x seatd.service - Seat management daemon
>      Loaded: loaded (/usr/lib/systemd/system/seatd.service; enabled; pres=
et: enabled)
>      Active: failed (Result: start-limit-hit) since Sun 2026-12-20 19:52:=
51 UTC; 1min 10s ago
>    Duration: 37ms
>  Invocation: dd47d64180cd48d99d3955a7847c22d0
>        Docs: man:seatd(1)
>    Main PID: 344 (code=3Dexited, status=3D1/FAILURE)
>    Mem peak: 1.9M
>         CPU: 36ms
> ...
> RESULTS - systemd.SystemdBasicTests.test_systemd_failed: FAILED (1.77s)
>
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/25/builds/5244
>
> Can you have a look at the issue?
>
> Thanks,
> Mathieu
>
> --
> Mathieu Dubois-Briand, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com




--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

