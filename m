Received: from relay-p13-hz12.hornetsecurity.com (relay-p13-hz12.hornetsecurity.com [94.100.139.213])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19633.1796659641350972142
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 08:07:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@witekio.com header.s=selector1 header.b=ScVqXpPl;
 spf=permerror, err=parse error for token &{10 18 spf.hornetsecurity.com}: limit exceeded (domain: witekio.com, ip: 94.100.139.213, mailfrom: hsimeliere@witekio.com)
ARC-Authentication-Results: i=2; mx-gate64-hz12.hornetsecurity.com 1;
 spf=pass reason=mailfrom (ip=52.101.84.99, headerfrom=witekio.com)
 smtp.mailfrom=witekio.com
 smtp.helo=db3pr0202cu003.outbound.protection.outlook.com; dkim=pass
 header.d=witekio.com header.s=selector1 header.a=rsa-sha256; dmarc=pass
 header.from=witekio.com orig.disposition=pass
ARC-Message-Signature: a=rsa-sha256;
 bh=3Pq/MlWeZ9w91+35ou72a0xpW1kHEQ0+gFF06g9UHpU=; c=relaxed/relaxed;
 d=hornetsecurity.com; h=from:to:date:subject:mime-version; i=2; s=hse1;
 t=1796659637;
 b=Rcon8x1NM5pyLPqB7oQHzq76HSBmmKr8sUgiZdEf9/5CAmFmXvaGqdb85jFWIm+h5+ZyPJQN
 VBxCQsOBzA3Z5dNmk6xXP+8FtwclJG3OXVWthu0hZOnySVjuOGf1BDEqR5Y2RdnfaPrIjmaxXR8
 w7C1QpbhgO7l1TzgFKc1rLgWUXMklXsLfIGq/T15jnD82eYx1Wa9Woli7u2xQTxpO4+jDZw7L/N
 vW+SfkIEiWJkYLJZD6L3rzWEW8YS/0vXFhDLOHHs/+7qsleHqvoRBGdgpfmeNQT2k5QffSZqG1A
 G2icr1x6qd14KDnTR1vgJX3LA4wjgHazXVk9vj6pJ5Pmw==
ARC-Seal: a=rsa-sha256; cv=pass; d=hornetsecurity.com; i=2; s=hse1;
 t=1796659637;
 b=st+aHMkJXDisn1gs+vVEbW9dPieAQcgC+o1cC0PZm18A2H3Z8OeXNVOQlhjxDd10tLikYOHU
 jIie4XT68xiimiNolb+hvb1TphEdNlj8vGfzpRWajiSSEeNjwA00AVpmrECC8LZCrMyBIuFRMYZ
 Aj1G1jlVYSdllSMlPrsE1wwxx8G7b8XGdqJ6UDEz8a9FQzXxwwVcsTM07b13uRMVsQ66AWmB5Cd
 tuLSp+d+Jz0ufW0sB8NkvY6ZFO8G8IrmLsKpCNlx6jjI0chFbt1z2JyvMwRqaF33Z1WCNwpaBpv
 n3scfVa4HshGOE/qM0IhW6yaEGh5FlKa2uPxMJY2CoN2w==
Return-Path: <hsimeliere@witekio.com>
Received: from mail-northeuropeazon11020099.outbound.protection.outlook.com ([52.101.84.99]) by mx-gate64-hz12;
 Mon, 07 Dec 2026 17:07:17 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GwedLkPmoDtv0kw7D+YnCJHJeCUxHUF5a/9DMSGQWsh6w+R1IMdxhIg2v6db9XqwHNxjXi0TomnhEWlq/XEHANhBveGEgEX/oiqlAJ6QfXNSjyepJdgKfViOazjKZQVn3JAaruFy3r4IwbwLtsC9gJgt7O6/CUffOYd4QzHrs7/8Q7/59ETkJvU/B3Snd8q0NfWq1mMqRdFor0+HgvKcQbpuaU0E2NJyC8WevqqBHlHeR1mvwcyoF1qzNI0FjuaLEeix9c4zU7RqmHIiqBbTebx2O/EsMKUcW4CB1cYJ9waroLnmHKvHm76CFUfAN3tV7pJRyaQYCx2yhRv8MBmxXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3Pq/MlWeZ9w91+35ou72a0xpW1kHEQ0+gFF06g9UHpU=;
 b=W9P8IYA3NHdkmoYHGud9a5ga7fTcbbqzJH/yinesb5pnitWQHkHttYVY1JANVproJTx4Em+CBA3hkmgPA7hO2LbGCXV/mNYnIYlKVhk28xb45rZnt2q+BUmLCdPlwVsrYATPrWsoAsCPlImsGefj0dx/ANXmlKOn01b4C69lStaXhu4pvjrXbM5MelmpNsMaP2Wdm6bqFRKOwYLCHznbojn/2dPHyNv9po8Gp/d6uCCLq4vgRHwWeJiR6J+FtLnWaRc1kivTqJ9QX0ae1bHcnZpMgxhoeNIMIGry72oGAMTLkVjOcY2duZACTnPp6sWzq6aR1S7RA2LLzYYKqox96Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=witekio.com; dmarc=pass action=none header.from=witekio.com;
 dkim=pass header.d=witekio.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=witekio.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3Pq/MlWeZ9w91+35ou72a0xpW1kHEQ0+gFF06g9UHpU=;
 b=ScVqXpPlfi7tgz8JW/vNG0J8qAZgPENZ8TNFeORaL0KHIOYm4NeKvEgWwHAiEdWeUaVdVsziI8gYf+6Ydb+Ef3oPqG9cafag2zSF194+OF+3yTsMnurED0+i7kLl63AFyD55ypLZ503d3CZqegMMG8vuFdh/bIJA9K5xVYotBFPGJQSTxYwNOn9wjeWepUv9zEVr+DYPVl/Wk71eiuRae8GjSWiFBTIGGMra/LUp+f7/AH0VdWk4vRhw6cVjMYmG5FOmkJQzgd6GybOV+7DTIZjdO82XGxCSBDTWSAhOhCrRJufWP2OhF+H3SzeIau+VhzLdiDHZmtQ8F4goo94qmg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=witekio.com;
Received: from MRWP192MB3504.EURP192.PROD.OUTLOOK.COM (2603:10a6:501:87::6) by
 AS4P192MB1837.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 16:07:08 +0000
Received: from MRWP192MB3504.EURP192.PROD.OUTLOOK.COM
 ([fe80::e437:672a:5abc:a0f4]) by MRWP192MB3504.EURP192.PROD.OUTLOOK.COM
 ([fe80::e437:672a:5abc:a0f4%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:07:06 +0000
From: hsimeliere.opensource@witekio.com
To: openembedded-core@lists.openembedded.org
Cc: bastien.jauny@smile.fr,
	Alex Kiernan <alex.kiernan@gmail.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	"Hugo SIMELIERE (Schneider Electric)" <hsimeliere.opensource@witekio.com>
Subject: [wrynose][PATCH v3] image_types: keep the rootfs mtimes in ext2/3/4 images
Date: Mon,  7 Dec 2026 17:05:40 +0100
Message-ID: <20261207160656.196413-1-hsimeliere.opensource@witekio.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PR1P264CA0104.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2cf::15) To MRWP192MB3504.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:501:87::6)
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MRWP192MB3504:EE_|AS4P192MB1837:EE_
X-MS-PublicTrafficType: Email
client-request-id: 12727a3a-1472-4463-8c36-ba28f0a0f992
request-id: 8ccb6968-c029-426f-a466-08df547c23fa
X-MS-Office365-Filtering-Correlation-Id: 8ccb6968-c029-426f-a466-08df547c23fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|18002099003|10067099003|260925022911599003|56012099006|260925021311599003|261021121427099003|260925021911599003|261022075727099003|261026140227099003|261026121527099003|261022115727099003|261022105027099003|261009223027099003|261102130727099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: N+4awsL1Mbmh66ntyjGSeSUc4biWdhaL4nO1z4Q/mHp3GYXQE4RI7eGbest2oqrQEVp0kzDk94GG5IkERHuK9MLenQV2VFIRYs/zJgcAGVxBgZJ36rUKkmuNWPERy6Ri66GjacdTlonAVMjoxVmxV9TbFr4Om371F5P1faw9K4yNDfHJb3dHgmQa76MKG1xPcBDC02Zr6CMkCBVr5eX2ABGD/9cdkoFlGnl64Z6/W1hpxWWmF3K51q9O1iygD8Et0+DoUnkB9pXloBG8vjjA0zjryXaZIXzSuLNqjXTdluIAhYHVAHuPb9scbCxIXFjD25BqCIjaYojT7020H6AFsv7NeP3fxE1Rhibi/JUKeG/vYt4/xPBQsm618H+zLzBdYcNkYR1dz0T6WLnrmtugeO7r9ASlcw1a4XdjNcWGcZvCybTFfz9jKX8YcT2uiAxbDphUqPjCeIblD4BAzmLPRH1Ul/tDiNGjcVD9TT0I9QW4+t0YNpAazQbu3rOJFIcnIVuRYZ1mPUBlFQUHqqKWFlDTO76V+3hHqnRwHnQjPW1nrU/pVTfw7D2D8zExsPGrNWYETy6eikFsEjo+ufT5V/YjE4htH3YjG1iDCE3ReXLtgfT/pTNAzblWFAeU1XUzGcHwqvhEhTUvnFzyN5PR2uZTmXPN7IDBlEt3b6F3sUY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(18002099003)(10067099003)(260925022911599003)(56012099006)(260925021311599003)(261021121427099003)(260925021911599003)(261022075727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022105027099003)(261009223027099003)(261102130727099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AMzULjn7AwXzFI3aVRaWMb6VxzPF0kXkjZAXpZarCjpFSKJ5K5ytVedtp4FI?=
 =?us-ascii?Q?X38dMsiVdEs/YR95aI9A5TVPaWH6QM7dz6VdWioWs1jBEQK6fgKAv+lydlmY?=
 =?us-ascii?Q?bU7M4OU4S2kv2cajwdfv2/+8TTnU1zCpEH2dYoD3E39sIIQr6RvW7xzXcZ77?=
 =?us-ascii?Q?LhHZeej4BIcZf7PuMd0aMh/GxnCp5iPemK8oIgxb5giVlc+6HNJmuSSLc6yG?=
 =?us-ascii?Q?EJa/5igRM92jeXjnSH1QQAPmIOqtFT3Ygp5RuVgxzPLJj+Ls7IENjKKT0pWj?=
 =?us-ascii?Q?kJTrvN79yzY53xBGz5R6Q0e712MixPUQ4ZV2HCNOsS0GD9tnDj61lLy4dcEf?=
 =?us-ascii?Q?Vh9PziAScsP2C2T5xRX2zh+Qt/vSXt4WRUUbWwnOEN70lGkdM3qyN+R0zhHP?=
 =?us-ascii?Q?uAiXGyf7hwiHrK3Yw709uGDnsJ7Hp4oltM4lCMJICq9/n73LsPT5avDzbcra?=
 =?us-ascii?Q?GshyrAQsS/njvFbRUlFWpOufIohUrZXSoE6gEPMgo/dIT8PJ4qRFASZ1dEkw?=
 =?us-ascii?Q?ohwQ/1efk8UbrVkkFWJKIl6wRwXv16iZg9cmFnd7ToNN6I9Ed++3c9aAcx2Q?=
 =?us-ascii?Q?Q3LfhdfOtEAkFp75BvCuKztkBIQ/AQ+GTLFvjaxFEyrLCl+8l1AvM3poFxzo?=
 =?us-ascii?Q?K3JK7ZxXwYuEJ7h1ZauLedoaYxigk12hVh16rOa86nt6lS0Yn07G8OYbv/dB?=
 =?us-ascii?Q?6StIKL4gQjVxPYcQPIsL6uuX+JtKfe8LCbg1c1efIryuVyqFJxacW9AgP2vy?=
 =?us-ascii?Q?Zoj5woPmKRxWMRltjwpBzAlgaepDUJpOPivlUoPJee3SoXiRA0BOpz5oxOqh?=
 =?us-ascii?Q?eFKpLAjPMJ2Lgp2A3SkCHCUFTeFXqoe0OUNb5WUOdX1vVRxpoSBklXoGudLJ?=
 =?us-ascii?Q?ZG8UNE/7Yksxi/X02LcVXVKAf0qcIB/eiv/IvVGI90P2FqVM3csxGlVoUqh0?=
 =?us-ascii?Q?ZjarXNEi41dppwStIjOQK3vGNDm7IvlZJbG2psQ8vzkInIY/xqP/vRhCCacd?=
 =?us-ascii?Q?v9MNa01tg3X5Dqk0dx3c2iOxMpZ8Fo3ms4NxowsbZtLZiRbXxiVDnCaaKc6J?=
 =?us-ascii?Q?wnruvu/gidDOPW2a55BMtqFLQGTINgoUteTdGpvjZzzawmhHcGQJW3RU8AE/?=
 =?us-ascii?Q?G+DKKtNRcZAIJ3UmXdUhZMsms9Y/55nNCOiS4l8bWF5f8rygCqL1opjs8lrL?=
 =?us-ascii?Q?DppSyezt4ljzM9k1vYsK9kvNE8ruZw6TXWHhfPjqsKfJ1tg6UiB1J0AkM/Sa?=
 =?us-ascii?Q?HpZgnFYXbI+qlfTfGU3LHjPJ5dsGFfaT+Ip1rEMqONLvPu89TKM81lvvmshg?=
 =?us-ascii?Q?eGl7DfVtg8GxSrIpCwFKbxcoMlW90TDe9gtEaubUR5A1syImJBaspUBkHWuS?=
 =?us-ascii?Q?Op7SgAd68Q7H5POnNpEokGJq8oKTQNsOcL3l2yD84YHza93PIA53LymTqEu/?=
 =?us-ascii?Q?Hj2oN5bwCUKMVxW5VrnEww6YiDemH1957aqPeolm3NhPE81pvtQncvnRAds4?=
 =?us-ascii?Q?6tBTtBRv93tYsMFr/uz86itoRtOOXjY0BBhIkLiq+tRumjWn7tW9dLElc4cD?=
 =?us-ascii?Q?8SWqrK/zQp7RLwZBNUimHKrwzKPTq8ZCnqzPzXv45ttjIDl3o9RFvdaZBuD0?=
 =?us-ascii?Q?MEMZ5YLLmAQ6iqcdnQ3HbSOBf6uxyY3AQga34SX01LkuXoGS1jU+KR/PaQDf?=
 =?us-ascii?Q?kWMSQKkzrEOWHMJCP2a31euuJExtJXVGfcdrO2LykmYaxu2By7t96CKxmbC2?=
 =?us-ascii?Q?LYvNd1pOmRRuc8IccOu9k77rgyvNzUKGaF3SvB6roMujuIRBxteQC90Z8kvC?=
X-MS-Exchange-AntiSpam-MessageData-1: bhhENcyTeJXe/Q==
X-Exchange-RoutingPolicyChecked: blaoWFldJfjQLtwkmfzKxgnhGag99BX6z7z/2I7w9Ih8MdFQX3o72Wn/ObzZfRgiA+t9BZrwgAOmUtF6v13imIo9R1zKAiffWIcE+M6lghs4Q3X3NfaiHLFVG0qJZJurQjgECsKTKoCpKFsjMDQ1c+UQ2CI/qXIOqWBumMoFV6UbRlw9b2kJYFzPNkdrAORoud0xtzqGm5gRO+T5xIGxkMvpafEFTHzdBQ1/lV+GcprYzHpdqgi4GRXNbO7mZCHNXYoNxoZDTXS3NCPLshd1LLWanNR6dFF6MxTEovjSckQrnsmNe9o5WQMXPk1/4U1A89v34wC1I4zKkwcZjA8KyA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 7GwA63ICk7e7MpeGJLWqZNXAoHSnC4ltrf3UGTeSg54qyNOLQD81Woiu3SFwtePgRAPRaXoS/CsZFFxOdCYkHo4fD9lBIYnfArBe/tAXAEJfWVBShiNB2OZLaYzlnMJo30YtuZYimlsXzNCQviaDL9uwu2RkTulXnUGkbPenZdDRxsIuZh17/Q8yiRB1/aWDRSouXY1YFZUc3Jqo7Nstg5mWdlMWNAg8Yw+/NKMsQ1y504u2dVTwI2Iu6jTozvGBwh06jJ8oP6Ijk5Y1ITeD4YrOQqS/urxU901rEKrz+drOub5Wqit80BKdou603ng0HSnTHasWWLXOWFn4/PcSjxA1xldE894yTNStlOorToKeB7XlZWal/DPoXAe+Azg1ZBfkIvGuUseAt19aVF41RleX2Xzxg82HBVOQA9kP6NVdepJlRfg2Sz8DjLAA4/Hkdn7hFy1BIbTuVvRrG8BcTn8PsspKELWCbIhWGWdDMIFHA3WCFv91/cJCZo3yHzybJa/5Kh8tyD8czjaGsUeBOOd+NimQZtxqAIHadzBfINN4aIwEfMEXL6m7JBKruuFXiNHSzDiUkD2vUEdN6tLZAaqPGLcV4nThLQTR68tuVNPi3w1+YqxlGtD429XkRLa0
X-OriginatorOrg: witekio.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ccb6968-c029-426f-a466-08df547c23fa
X-MS-Exchange-CrossTenant-AuthSource: MRWP192MB3504.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:07:06.7081
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 317e086a-301a-49af-9ea4-48a1c458b903
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DbEgUBpgpnPnvYWYsBGf/fMJDM+SALVtju4YheaMIX6ZUJCfp4idUIIA3ssibKDAcVolf/YzJM8lN8utstbDjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4P192MB1837
X-cloud-security-sender: hsimeliere@witekio.com
X-cloud-security-recipient: openembedded-core@lists.openembedded.org
X-cloud-security-crypt: load encryption module
X-cloud-security-Mailarchiv: E-Mail archived for: hsimeliere.opensource@witekio.com
X-cloud-security-Mailarchivtype: outbound
X-cloud-security-Virusscan: CLEAN
X-cloud-security-disclaimer: This E-Mail was scanned by E-Mailservice on mx-gate64-hz12 with 4jjn6l0S95z7jDwL
X-cloud-security-connect: mail-northeuropeazon11020099.outbound.protection.outlook.com[52.101.84.99], TLS=1, IP=52.101.84.99
X-cloud-security-Digest: a668ebf5399717a104f6cbbba406f19a
X-cloud-security: scantime:1.034
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 16:07:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252215
Content-Type: text/plain; charset="utf-8"

From: Alex Kiernan <alex.kiernan@gmail.com>

mke2fs reads SOURCE_DATE_EPOCH from the environment and clamps the time
of every inode it creates to it. bitbake exports the image's
SOURCE_DATE_EPOCH, which is older than the REPRODUCIBLE_TIMESTAMP_ROOTFS
that reproducible_final_image_task gives every file, so an ext image
carries different mtimes from a tar or squashfs image of the same rootfs,
and anything recorded against the rootfs mtimes, such as the fontconfig
caches, is wrong in it.

Give mke2fs the rootfs mtime instead, as oe_mksquashfs does for
mksquashfs. It is just as fixed, so the image stays reproducible.

This changes the times stamped into an ext image. Every inode's atime,
ctime, mtime and crtime, and the superblock's created, last write and
last checked times, move from the image's SOURCE_DATE_EPOCH to
REPRODUCIBLE_TIMESTAMP_ROOTFS. An image recipe has no source of its own,
so its SOURCE_DATE_EPOCH is SOURCE_DATE_EPOCH_FALLBACK; with the
bitbake.conf defaults for that and REPRODUCIBLE_TIMESTAMP_ROOTFS, the
times move from 1302044400 (2011-04-05) to 1520598896 (2018-03-09).

Where a distro sets REPRODUCIBLE_TIMESTAMP_ROOTFS earlier than
SOURCE_DATE_EPOCH the inode times were not clamped and only the
superblock times change. The directory hash seed is still derived from
SOURCE_DATE_EPOCH and does not change. An ext image therefore differs
from one built before this change.

AI-Generated: Claude Opus 5.5 (Claude Code)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 2096871145c16d3b534a252951b960f1306740c1)
Note for wrynose: 8d1d548e36 ("image_types: make oe_mkext234fs
reproducible") is not in this branch. Only the inode times and the
superblock creation time change here. The last write/last checked times
and the directory hash seed are still set at build time, as before.

Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
---
v3: add a note on the differences with upstream, as requested by Bastien Jauny

 meta/classes-recipe/image_types.bbclass | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta/classes-recipe/image_types.bbclass b/meta/classes-recipe/image_types.bbclass
index 326602d960..79b9ffb9dd 100644
--- a/meta/classes-recipe/image_types.bbclass
+++ b/meta/classes-recipe/image_types.bbclass
@@ -81,6 +81,12 @@ oe_mkext234fs () {
 		extra_imagecmd=$@
 	fi
 
+	# mke2fs reads SOURCE_DATE_EPOCH itself and clamps every inode time to it,
+	# so give it the time the rootfs files carry, as oe_mksquashfs does.
+	if [ -n "$SOURCE_DATE_EPOCH" ]; then
+		export SOURCE_DATE_EPOCH=$(stat -c '%Y' ${IMAGE_ROOTFS})
+	fi
+
 	# If generating an empty image the size of the sparse block should be large
 	# enough to allocate an ext4 filesystem using 4096 bytes per inode, this is
 	# about 60K, so dd needs a minimum count of 60, with bs=1024 (bytes per IO)
-- 
2.56.1

