Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14089.1796305696392893000
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 05:48:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@est.tech header.s=selector1 header.b=PdlRteuM;
 spf=pass (domain: est.tech, ip: 52.101.70.28, mailfrom: adarsh.jagadish.kamini@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dqF/K4MfVqEZms26519UTf3NzDEMhZoz/slZjK4dMfNgUoOSRXmCDEjJag0IQFXWI7iEmMKlldytq4wPN5g2VLpiavlWK6wXq3fZOF3yGmBK4R5e7liDgGnwEDlGMe58RZu6EbAKII6hkyeSarLC5H6pxVkOnwqPfRKliJ2gCG+56x2t1Ucnc9Y1Hy3EMn5gBnxZQRbuzvYk1Oyqv60QtwL+gAYFA50bZzTG8E4wTAwaGiubh6w8tkNZeoL8SvnSk4o5WBoWPmmUj3Aqdc+XOB70hG2N0ku5SNUBtwnNgrjMU+Dl6+976DkhmpNihz3OmXXb0mrx1R99+f8LzIpypQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ACz45Rv7O9sdJygQ/+IQMymN8kVVk+e2AQsH+Ql4//c=;
 b=JG0JhU1qnE+u7VldWjb7IpPoz5ueCfkS1BEO4EsQauCOzXeafTYhnhN5VlNpglez4O8hibkiav6JuFFBUniVW+KZ9XsziR7WZT5tfKxjQLDcmR6kx6On7wwZPQMS2D0FFv+y891ZFAXK+7y6z8NoicpJRY1a8mGQJ1l71vwzWlgcq6umYBaZDt+SOf4YT+VB21MtOjW6y5zTyI4RigLVCNaaUo4MndbI461BV5289l/ADah/TcfmIl601wCaAnuqRSu9HEq8nw24e+dhjuAvPnCacx3ZuDMpjg5IIqUW9mzjG+eY3G/+91zGft+HsdTvg4/JGVPVwwRnOUfYDdVEmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ACz45Rv7O9sdJygQ/+IQMymN8kVVk+e2AQsH+Ql4//c=;
 b=PdlRteuML/NB0k9h2BeCWHQECAl/oyZWNddz/myMwXt9RYsQMNE8yM/JW2QrFYg7X/zhvGGW8HNGdWSEg5GKEgH3g2Y1gSr+c+MVLHByhvjB62RDTFiURC/OR7e8pXxFOWNRDqcgpW23XbxOucZJL7lbis8+9PUTtKAaysjprYV8XOLbQtm3/ILBI/f30mhUhJwEaQgu3Qqg4vYvmM8AY3a0n6UHU08Nv4gOoeUzV0EVuynZGmRUjqynx8lMVJNGhgBWjc343b7rlM8t25rI1mkI97srA7oksgI1oIxs5X9OseK9qKG9bsqOKx031bPEVl19Hg/FpYm06411Jr4YDA==
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:396::9)
 by VI0P189MB3285.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:2b0::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 13:48:11 +0000
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff]) by AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 13:48:11 +0000
From: Adarsh Jagadish Kamini <adarsh.jagadish.kamini@est.tech>
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	"openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH v2 2/2] oeqa: selftest: signing: test parallel
 signing and GPG_SIGN_SERIALIZE
Thread-Topic: [OE-core] [PATCH v2 2/2] oeqa: selftest: signing: test parallel
 signing and GPG_SIGN_SERIALIZE
Thread-Index: AQHdglwsYyM3eVbTj0yup3YGigt2T7dK3l6AgAB2nIU=
Date: Thu, 3 Dec 2026 13:48:11 +0000
Message-ID: <AS8P189MB16728E9DED7A0A29F2853671B34B2@AS8P189MB1672.EURP189.PROD.OUTLOOK.COM>
References: <20261202125343.310035-1-adarsh.jagadish.kamini@est.tech>
 <20261202125343.310035-3-adarsh.jagadish.kamini@est.tech>
 <DNAW6KGTIXVR.3CQMEGD5S3QN9@bootlin.com>
In-Reply-To: <DNAW6KGTIXVR.3CQMEGD5S3QN9@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS8P189MB1672:EE_|VI0P189MB3285:EE_
x-ms-office365-filtering-correlation-id: 61fe6d89-4af0-478c-e99d-08df51441218
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|10070799003|366016|1800799024|23010399003|4143699003|11063799006|6133799003|261009223027099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|38070700021|22082099003;
x-microsoft-antispam-message-info: zft6DQ4eF/NrqON8k26PyEhEZJdWMulyCVMfRK0sDegAVwS1amEuqRtbOmYJNEJAb3Mu3mAaKpJ229ubH5m1lI3Jr4BA/I2p7UHPYoXoJSCUMDYp1q9CzlQ8F/Qpn5k9v1bHBoP1EuIxYhjG8yr3D2raFwp0VR4nujHbfBUwCMTVYOJF15fgc41Dcvf/ly2wTpBUgyRbVI5NQTQ/B/fie3VsZQccvCwAqfMp+Uawq6XqbP2ec8NNe8XtnSLVLBXZUG7KuZP6Eaw13OoC4CWcXEioL9GdqDItFkdWs8Tu/bWFFa1UWozGuc0jCQhhcXZt7y3nBa6KZ4iWwtfFQN2+n6c5kzLE2wE0R+uxReIOZVi6C+Wbjltaz06kJ/pt0QL0+MGaBdsD4yoQ7yEiWBNyT1YUMJ1LnZ8IYsX0qSVmO1qkxGySzi/USEt5atlcSTZMjSHQxVMJZYRPlZYIngfTB1tmydWvnzlMUEx8Q/vdJ0SOX7e5rUbYV/bFsGiyu5/AnaeWT+ZKEXEV7S4xshr8cu9RLoM2/8lXd6r3o+SMShSIzMFbClqVAPZpS+sDqMRf7pckUqJhk6z+ugp08BX7SOdHd+VLP+jeCkBWY/o4+cMuyqpB4DIFpmj7vs4Th9G5ZZvjyAzsAYVbTau/JsaYigygk+JyVVsmFE6DP1+DCQE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8P189MB1672.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(38070700021)(22082099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?GxDAf1MbkwWglgaIjxkcLkGVqQLZ4xjqvQqnKDjxgMYZYtT3bPQjEWtgAzY6?=
 =?us-ascii?Q?7BfSlaDZqfxKGWeIS0WEaBOKw1twTNu/1tdOL2IQItG+6wQdrQ4PybFqx79I?=
 =?us-ascii?Q?I4RmqYeTqDEUhT/rRkzKqKAZlIbCLtN7wzuQaAjJ9p/eS6KEYgqctJdGudm1?=
 =?us-ascii?Q?+Ms9X1onOiuAwaahFyfRZwzKd0rOrdBgqbBygKjQTZne5rkDMvy9B87nD50F?=
 =?us-ascii?Q?OhGHUPOC4ZUE0c196dVC7iBMNMBYlrbTdNHwF5czkgMeu2SxGkk6jF33M3Oh?=
 =?us-ascii?Q?bfkN7GscoEoSiYT473xUlvG+qQtivoCCkrjOFrfztQJw5WjIjcO4aWX3uw8S?=
 =?us-ascii?Q?F/VkO5WPlgpFNW/G8lB5vrsq7NEZ+/LTFCqatYfdrF6G3ivXsPZF2WcLzQih?=
 =?us-ascii?Q?3c1TuCiLKM97H3vbcuEJm9Tq7gWKRsRBQb2UHy6oJqTMaBlA6Z7A+RUqYyWB?=
 =?us-ascii?Q?cIS4ZrkwkpVnXVfG/O5cpdelYMkCw2Jq+5E2v+qI3DYUrNkxi9M7IRlXZjLZ?=
 =?us-ascii?Q?3UHSjxFJtWRmu6thdwXVgDNcB16ipOMHIrWd9vClJhOW3j4KrTaqnEKaRSbz?=
 =?us-ascii?Q?a4UIyUSR9EOJDeNQ4gOxo4SyN8R53QmgQ7ja33qguu2wXFwX+w+q1VCbtljb?=
 =?us-ascii?Q?WUfsUtdAGBPnvUyoQiJKZieyIwfzvYRj1B9Vb7O3CC+pBVcDD3j0vGJKdNcY?=
 =?us-ascii?Q?5KZH6walr2GHag9ZHuE14xQUrgMNRmZz6Sx7bcB54qs9PWMJNZEZaFMA+ZHQ?=
 =?us-ascii?Q?PMUb6LBJTlnYmqGHTndK119WNWC5i7LIMcIh5jSsjqfEkVKec3Qne9cIpxcd?=
 =?us-ascii?Q?OOoQsKbnsXjNbzKGk4hwc6PD6fhYDuFTs4yzmsRgpJP3R60HdV+nMYGKyaDH?=
 =?us-ascii?Q?eNXDiU65uFVPqTX1FHd1Fdpc2ypNE1JwD+elaL9r6x3DssqWllehFxVUuUOH?=
 =?us-ascii?Q?K0KbN4b0ExIM+t0CoKSA3Gp09HhSprWoNbFK0eG93V1rMSS7HSBPPFlgDnvr?=
 =?us-ascii?Q?spYhla3gBQJHZesbud1UQlJy40fIee7nC4tURSMYWOEUClByTBrGhHKHJkiO?=
 =?us-ascii?Q?PRc3TBLE+6yHyrFy+nOSCV9Chhc6aygnx0jj3LXA13cMK5B6LyFyysgTbaTf?=
 =?us-ascii?Q?RGR6UEyegLON/jo+Qyz7iuOVcvZ2S4mjz8hPNTmn/Yc3Y0CspiQTqHDT6T+s?=
 =?us-ascii?Q?CtIZ98Ls2RdFCFTwwZ6gfRt5+Cu+QBmNhd/dojXbD+F0Vy7QEPeHr3rnqN4n?=
 =?us-ascii?Q?A9Htf9j4N8IXBBVq2Eb2E6LGRPwwwk7TMTGzTprx94Ydti8ljl0OivqQwx0Q?=
 =?us-ascii?Q?xreDxabcQwZvoOy2cvjlfNYXVtbPEgmXhKkLxTLDmJGxdurN0HzKYUteD8ne?=
 =?us-ascii?Q?KhCN5G/XO8FslV3uT7I+YkOiCN7J0P8tWNE3XvkwzbK+ToH5Q26iJbEVFUUo?=
 =?us-ascii?Q?9FMJ0oJ9ptZSjD3jtEti/ml/wCcbhfbStMx7PZ7OaRDA8HOaTfURDtu7zM9C?=
 =?us-ascii?Q?oVfhUQweYTx0FOlaZHrtmD3F1/xTDkm1kBwQa1J9+eMp0HD6vwPt9FA/DsUG?=
 =?us-ascii?Q?J1zsHnhQ5Fx/2aLgIOX0xQDDSmwJVibOc4AN9HQbhLmWlyPkoRQtXZpw2xdl?=
 =?us-ascii?Q?DEMLlAvWU79gVJF5PrDVjyEOA5dadynZ9cvWePAUxUOSAM4p2AKhG5hTj2iB?=
 =?us-ascii?Q?NjS3ePYAtPpptpqBQ9Lw8vz79/1HpiDzx4tZJ+AsTrWBYWNIjl88hlSsyMGc?=
 =?us-ascii?Q?B3d4/L2Q6UDHtyOnBupuKXP0ETXDwYpJIDVylEVqeoG2wp8CgorgrFiDLt0l?=
x-ms-exchange-antispam-messagedata-1: UacS8aPPdBHOT8MSCOu3LZgTI4bb9iK6dJc=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 61fe6d89-4af0-478c-e99d-08df51441218
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 13:48:11.2906
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wLir4wflYJqVFi6s/dMXPFh7DpF2E0jOhrim3QGBKisOnpQedr16rY+DVpOL/YKH6xO1oiHApcg0LMLhV6gSe6jzYiuUNUnemSQFRvGLQPA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3285
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 13:48:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251889

Hi,
I can have a look.

Thanks!

________________________________________
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Sent: Thursday, December 3, 2026 07:43
To: Adarsh Jagadish Kamini; openembedded-core@lists.openembedded.org
Subject: Re: [OE-core] [PATCH v2 2/2] oeqa: selftest: signing: test paralle=
l signing and GPG_SIGN_SERIALIZE

On Wed Dec 2, 2026 at 1:53 PM CET, Adarsh Jagadish Kamini wrote:
> The existing tests enable auto-expand-secmem, so they can't catch
> gpg-agent running out of secure memory. Sign 64 files in parallel
> against an agent started without it; 44 failed before the previous
> commit. Also check that signing waits for a held lock by default but
> not with GPG_SIGN_SERIALIZE =3D "0".
>
> [YOCTO #16480]
>
> AI-Generated: Uses Kiro (claude-opus-5.5)
> Signed-off-by: Adarsh Jagadish Kamini <adarsh.jagadish.kamini@est.tech>
> ---

Hi,

Thanks for the new version. It looks like the two added selftests are
failing here:

2026-12-02 18:26:38,236 - oe-selftest - INFO - signing.Signing.test_signing=
_parallel_existing_agent (subunit.RemotedTestCase)
2026-12-02 18:26:38,250 - oe-selftest - INFO -  ... FAIL

Stderr:
NOTE: Reconnecting to bitbake server...
2026-12-02 18:26:38,230 - oe-selftest - WARNING - tearDown commands have fa=
iled: /srv/pokybuild/yocto-worker/oe-selftest-fedora/build/build-st-1788684=
/tmp/work/x86_64-linux/gnupg-native/2.5.24/recipe-sysroot-native/usr/bin/us=
r/bin/gpgconf --homedir /tmp/oeqa-signing-jmobdi9i --kill gpg-agent
/usr/lib64/python3.12/unittest/case.py:580: RuntimeWarning: TestResult has =
no addDuration method
  warnings.warn("TestResult has no addDuration method",

2026-12-02 18:26:38,250 - oe-selftest - INFO - 5: 43/46 543/842 (9.53s) (1 =
failed) (signing.Signing.test_signing_parallel_existing_agent)
2026-12-02 18:26:38,251 - oe-selftest - INFO - testtools.testresult.real._S=
tringException: Traceback (most recent call last):
  File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/layers/openemb=
edded-core/meta/lib/oeqa/selftest/cases/signing.py", line 214, in test_sign=
ing_parallel_existing_agent
    self.assertRegex(ret.output, r'(?m)^D \d+$', 'No gpg-agent running afte=
r key import')
  File "/usr/lib64/python3.12/unittest/case.py", line 1347, in assertRegex
    raise self.failureException(msg)
AssertionError: Regex didn't match: '(?m)^D \\d+$' not found in 'gpg-connec=
t-agent: no gpg-agent running in this session' : No gpg-agent running after=
 key import

2026-12-02 18:26:49,390 - oe-selftest - INFO - signing.Signing.test_signing=
_serialize_option (subunit.RemotedTestCase)
2026-12-02 18:26:49,392 - oe-selftest - INFO -  ... FAIL

Stderr:
NOTE: Reconnecting to bitbake server...
2026-12-02 18:26:49,382 - oe-selftest - WARNING - tearDown commands have fa=
iled: /srv/pokybuild/yocto-worker/oe-selftest-fedora/build/build-st-1788684=
/tmp/work/x86_64-linux/gnupg-native/2.5.24/recipe-sysroot-native/usr/bin/us=
r/bin/gpgconf --homedir /tmp/oeqa-signing-r5u6wlgn --kill gpg-agent
/usr/lib64/python3.12/unittest/case.py:580: RuntimeWarning: TestResult has =
no addDuration method
  warnings.warn("TestResult has no addDuration method",

2026-12-02 18:26:49,392 - oe-selftest - INFO - 5: 44/46 546/842 (11.16s) (2=
 failed) (signing.Signing.test_signing_serialize_option)
2026-12-02 18:26:49,392 - oe-selftest - INFO - testtools.testresult.real._S=
tringException: Traceback (most recent call last):
  File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/layers/openemb=
edded-core/meta/lib/oeqa/selftest/cases/signing.py", line 265, in test_sign=
ing_serialize_option
    self.assertIsNone(optout.get(), 'Signing with GPG_SIGN_SERIALIZE =3D "0=
" failed')
  File "/usr/lib64/python3.12/unittest/case.py", line 1281, in assertIsNone
    self.fail(self._formatMessage(msg, standardMsg))
  File "/usr/lib64/python3.12/unittest/case.py", line 715, in fail
    raise self.failureException(msg)
AssertionError: "/tmp/oeqa-signing-tmpdir-lkw6gwnx/file-0: FileNotFoundErro=
r(2, 'No such file or directory')" is not None : Signing with GPG_SIGN_SERI=
ALIZE =3D "0" failed

https://autobuilder.yoctoproject.org/valkyrie/#/builders/48/builds/5201
https://autobuilder.yoctoproject.org/valkyrie/#/builders/35/builds/5397
https://autobuilder.yoctoproject.org/valkyrie/#/builders/23/builds/5419

Can you have a look at the issue?

Thanks,
Mathieu

--
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

