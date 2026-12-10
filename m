Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24113.1796918685662398382
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 08:04:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=i/do6fwL;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6804d1e31b=sunilkumar.dora@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5U2qG3878671
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=HYLbdyb0S/WWsSPJo/mFSa62XAFoPwJH5zA+VBjBSk0=; b=
	i/do6fwLrhLCsHenqx9f+V44k2lMkQYt03ANgL/oFHZicTlgkhEOZGGtrzUuDyV8
	HRsKrxkkfF7z3OfGjMy4yAT7aMlu8GQo4t/ws3ZExKJQfCHarRChVkm76aELYxYp
	geAM+N6RZYe/porTgBlYc/BazhL9papNpxQZiqamL4ezNW6wpfNdfHn1Dg2nsraY
	VxW3Fi+lwVBuG6mF/PgEr+CmPmZD8BDPBvsKkJmFAznYXh36YqHAXNS0KM7+Yt9/
	2OMPGcnBXkmYBjoixeaYHt95+laPbe58ypv9GBOjGydZrp6VkE+XXJrsCbG6MQdm
	eF1/vYZqScJqQ7yRIEXUcA==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11022081.outbound.protection.outlook.com [52.101.48.81])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jck0j9663-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ijM+ZI7H9HfjSABOHjm2h44VDnU9IiW8XpqjTxTePJYHV5STNHSgAEodQym6cb7BzClh7tgMSmGoJP7H6nLUoOKWlOXR7uCdr9ssLmtmfANv4CkbJ6l3JufhLC32uWp7INAnbvijQ/DEzZPzDYUnYYxaQFV4/yz4EbTrgrsrx4sDC+tDJaGR5Q+zOU1x/zQIQKkNl1cmbEjDfZzWLgEyRvbMSzAfr42CL9mnc4JP2+Qb+imjxudoSnT6AQQst1rnL8rCDvFP5ei+S6vdRexIcMDtIHP//1EH//HQhbRN2HIq2fZEox04TXLtgJ3IzToXauV1xdaZMNU2iK+e7lf20w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HYLbdyb0S/WWsSPJo/mFSa62XAFoPwJH5zA+VBjBSk0=;
 b=zBzbSVE7Ms+iHLO6arD98phNg8aE0fFb0UxbF6NF20TF7H3pPOB7WNWmXycJV5yhtfFc8166/JNcXoXpz/V8+JWt0i+NvE/h4udAbyQUIsEFB2YKTUn+AUaoRseZhBEj7HbEmC7nWW9GTDSqX65qgSpxf48Na7kumT2S01BeELMFn+Jf6IYX8zXLafc7kVGTuUCMfOf6InvjXE16KKr0Kx2ilpW9EECZGJbA44QtZrCYsDnF8xzOSnDeYmoeVkKFQWjC2Vs4AOkeHVnu9lpEnR8cPk+c9YJEMYn7o9OmKck4X0JyXJSIJYBje0SmMahoHfteqRceQHho61kP7QtPoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from IA0PR11MB7910.namprd11.prod.outlook.com (2603:10b6:208:40d::6)
 by SA1PR11MB8793.namprd11.prod.outlook.com (2603:10b6:806:46b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:04:38 +0000
Received: from IA0PR11MB7910.namprd11.prod.outlook.com
 ([fe80::b63b:e9f8:611f:ea53]) by IA0PR11MB7910.namprd11.prod.outlook.com
 ([fe80::b63b:e9f8:611f:ea53%3]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:04:38 +0000
From: sunilkumar.dora@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: randy.macleod@windriver.com, sundeep.kokkonda@windriver.com
Subject: [PATCH v2 1/3] cargo-c: keep the build host triple out of cargo unit metadata
Date: Thu, 10 Dec 2026 08:04:18 -0800
Message-ID: <20261210160420.2815602-2-sunilkumar.dora@windriver.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261210160420.2815602-1-sunilkumar.dora@windriver.com>
References: <20261210160420.2815602-1-sunilkumar.dora@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY3PR04CA0029.namprd04.prod.outlook.com
 (2603:10b6:a03:217::34) To IA0PR11MB7910.namprd11.prod.outlook.com
 (2603:10b6:208:40d::6)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7910:EE_|SA1PR11MB8793:EE_
X-MS-Office365-Filtering-Correlation-Id: 950dc024-0a5f-42c9-2a2c-08df56d74a96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|52116014|1800799024|376014|38350700014|261022075727099003|261022105027099003|56012099006|260925021311599003|260925021911599003|261026140227099003|261021123027099003|260925022911599003|261021121427099003|261028144727099003|261026121527099003|261102123227099003|261009223027099003|10067099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: mpmgsKAMgWYVpfmL92NOTAXKMI9Mzfe924hQm9g7p9Gw6gQHSzsgssijtyYSX88ZDMoHwAptFVxf+EYQgztbJQ7GZ5os3XQIQxEzZZPLLhjrHFcTWcQRA1+XhFiOFpANJjxsDM66sAP8N7Ijsnb0QN2S8r1ll+yYWR02+FPzjPoBC+ROWgJSxcAF0LE0xqO8XADZH6howrD07zApeRPQT3msJIE3Qwat6qe4nc1LOVxdugG59IHzi1p3YpTRbFA0Fyd3sxNGM/9749ih6S2JRzAdRm60eaLugyaWWvQJVF4oGlztIFJQQAWpeZD94jDwsDRRc54b4lwysGuvlVoQU2R0qVdiua4P5V6vt75Y2BFdTlZoC87QT7C/1IlwO1QR2iw4Cf3p6QwCop6NqiAk0AgI5m1k49EBJeKWbNEIjy80+o6/4/JknXqVU6YVCAtksSdkIem9XOdWOlejEPN8ztn4y/KILCqOVuJ8hMAe8OVkHeI+YdCReeAM1o76f0gyfzj8pJxzAPSdgDB9+AbSynhH2rUYHCcCZlGX43l5fPJ57IpHLfz52736YL1ca5hYek65EzxnRkl7U4nPHFpby0kZ/UsZxtw8Mn+8tS4LruI3byJROcwVIA52Is8msardSpWHvw2XnrK1zq7cC2zTfcqhhNBlKHNZe5leavgUTFNkjVb2lmFeM6mRT8io1B88
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB7910.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(52116014)(1800799024)(376014)(38350700014)(261022075727099003)(261022105027099003)(56012099006)(260925021311599003)(260925021911599003)(261026140227099003)(261021123027099003)(260925022911599003)(261021121427099003)(261028144727099003)(261026121527099003)(261102123227099003)(261009223027099003)(10067099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EKAjc75/KRjegMr3XAhU75+DtY6WqggKbu+mZp8rHqnP0FJKgC1idqDu3A+S?=
 =?us-ascii?Q?KCz78IR8qG/LktygYVDFiqmAFXmicbyUFDik38I0L+nWHzFiydHpfXAYsCNV?=
 =?us-ascii?Q?KLTVwMYnsXvECgkIlDEUZ8K2l8O1fzycGuUgtXjLqjrzPyTp+HhMop4hPEwr?=
 =?us-ascii?Q?kyf1LC1O+vqi0q54Ipw7q+2CIAFLOssc8gCX7YxT9EQVV+pMKm2mn13gGFou?=
 =?us-ascii?Q?KeJQNqAUem8P4ySh4qrDvPxK4kFCP+H0/HFAoeK+ubYqKNLE1M6qQwH7ha1X?=
 =?us-ascii?Q?jxGlTEOa7oNGAvFosAjPj7T45rw/s7dtzUJ9h9TdgvxYqKw0zd5BAmWqFDXS?=
 =?us-ascii?Q?cbgKdaPuFQfKxegj7GkgbALvsHD/xfcNyg+Y2wcQcmowhJ/Ccg6h7tsp4Xoj?=
 =?us-ascii?Q?s2jbeYiqnqqv7q0SJ6mHSgAVIOfnUQiXT21MPCf2/uw5CRCIbb0wzS7BaWaY?=
 =?us-ascii?Q?5ko9x0WNhWNn0Q4BhBRtAsL6AQtOLmKYtoguObT5xW8Et6n1ObeaojwVnacy?=
 =?us-ascii?Q?PUHjHPmphG8Mw7I9iGP4kYeNL6diYfQVlWeb8hYKPxiIW/WdpiOJ+5qX2S21?=
 =?us-ascii?Q?YkE/hmniRlWaBXiFPkV2/xZ1KURtv4ATZT4+EzlCH9eDXyogEMpSsrXM5Cje?=
 =?us-ascii?Q?y0g/4l1uM51aTvuFaFE6SFBgMZIkrAbQMF3vd6IGesYtdoeyGGzfhVCQJoO/?=
 =?us-ascii?Q?FoStxKWBUUR5Ad+9xaTI6NO3NrvaTm86uIJS4X6sQNuIOVdvClfSZ6l9WEqz?=
 =?us-ascii?Q?3jhEaGSjLcQ94KnsVvXJs+8GLTExl39OGEbyzzfW+35E/Mz2Yc+H2yjvgmwU?=
 =?us-ascii?Q?P/sUBymA3Y9jpUc3IRokZ8yrvAhM4SIPB+86IURQTFD2Y8BgfPy9EcvbXImS?=
 =?us-ascii?Q?Wewp+18G4eovgpNxHnk4kC5VXUHU1CLN8JBj5lctuKYsniEneCfYLF8d4Y32?=
 =?us-ascii?Q?w8KXtkUm87mtHkrruN4fDVTyuY5ds48X1i/9Ygh1QJ6bir4WCfemY+cX8Xh7?=
 =?us-ascii?Q?xnsTjNtJZaSyCAXsIpHke6Faeo7u2GfO2pjMYi3G38AFwpUDGsJQJ0HNzEN5?=
 =?us-ascii?Q?7CIDZSxs7Yz9KoOtz4FIqLPYNOSJIOcXkbCvuAt7E5e0MahVXav/3nngS8aM?=
 =?us-ascii?Q?5PesvgzWjMd0emDp/hcvirI4k6D3wRD7Ap+KvBfFKOkWAD+DPMiBhDyFlVuH?=
 =?us-ascii?Q?ecAl+03PT0ee2d296rJdxn3M8vjizqUXkgl7EpLrMjYmILcTWRORMAsa+nFP?=
 =?us-ascii?Q?jjh15yevt3VhPVqx+3jF4a8ZJwlXJy2f72CQpjlzU+7/jX6n2o7ARrV/aKje?=
 =?us-ascii?Q?MkpMYjckIeAxSR2HotFcWdBPOojTN76vG6iNvu/xAu/5brqPLbCZBSV0+yGi?=
 =?us-ascii?Q?xrQFcYNRBi8kHEL6NQmf+Wm1qCMY8clKD02zsLoBv+7U6vKs8rSmodpD3DNi?=
 =?us-ascii?Q?6AZiIzUEmXeY9JgicuuM+4+tmu3UmWDOisQUT0trOP3wYdA3Z42OFbSHVa/h?=
 =?us-ascii?Q?XfTLMMayuHcUL3EzhlPQQsPgtPCPxdPBqJRR6WYoNHLSWsgaadaQRRDruDW7?=
 =?us-ascii?Q?zcQe7XzZUxYCIJvuuV6l8EnUwNSEC+qIqXbKcOJqIQc3DmKH1lR3h4b1w4Gw?=
 =?us-ascii?Q?6PhoWjfVDIt69KsTyAsJfN7q1LQSjpTvL13a4xS5EiVeKJF/XdI/HJKUEIU0?=
 =?us-ascii?Q?r7pvx6z1PwhHnGKp1YydGvGNM+UvfuZDQS8/YKrN/8WBHjUZRmiSmA0C8tZi?=
 =?us-ascii?Q?lP9U3qKaGHk5+vHOkReMHZLpAXQj06w=3D?=
X-Exchange-RoutingPolicyChecked: FDW406pDvNexH8MuvQjkjlrEyBowccfNMZXnYhKRrf5pEzSU8g+vAS61CRp8ZNwjn3tIX6SprVGH+dLa/gMrh59YrbUt3HYCzkynX9iOQ9d1qqknwIwrAMCA7eNsmQizthAEdItk2XwJl8f0xQVkEPI/Mj/9vikMHdsMGCSEMDnL3xOeC0+7egeWEm4rKM6xmxZ8TT4nfMXcmsRIUfO1Q9/4dKdRyh4zCPCnwtXlofNJcDSX4mFpjWut1Y5SOtitkJaf2Jzqyi2Va2TDAHNcKdZwkVmwiieJ/WMWz47M3eyPFYEaEErfBCerw8ZXNi/PFyNhunEP7JUUieYummRloQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 950dc024-0a5f-42c9-2a2c-08df56d74a96
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7910.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:04:38.0348
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hhfM15g/uTmYuzFVS5ZmDIIqnBipUSOQLQPmORGNMkRk3eSOr8o6SgRUPB9S7V6c3a1dzn/TXWpAS5Snqfjr1AvzU2oq7+Wz724uwK8OBAs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8793
X-Proofpoint-ORIG-GUID: HDzRbGa4SE3nOJkcVrtDbHnyMYFAUYyp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX3qyH/UF8JrcG
 wgH5BUxygMKwII/MPVe28FGCaSkHrHUgc8aQjGLV9YFWBe6RLaGtnW/HSYqMzD7r3D8iUoPI1Rt
 k8t4h3NjSaO3EmaPm0K+HCgA4IG/TmEZk+aep3q8J/TpsPg3UBLL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXxg38AoX56jb+
 YxHzJNtuFhv6P/QZApXNyOKgCcOOJSfst6f6O6g3KL4OxyRzDi+ZsSi1zgu3Ph4pKRli9QIPbt+
 hoeNY9OcbUC2Y0X4dd1BQXT2caOcQaqXTgf6hEkE8ZIKVbfC4fVF+atAbPabeQYlRmOgumt+i44
 e56R/3ke11QGewZKkNmgEpEWWR6BNXiLaXpB5Aeo31MkXPfsYOxSckvf2IWV8GdFdcn/BW98/3s
 7SiLrJiEF8GBxbqCGDJx2j0hfEIg8lEn9Zu1RrouBbEfPQklAJ/1z9k2pBK9vEqr/hNj42puYYy
 XSJtmQNB9Epc70VvveOAjavSYxTBF7uyayYqzqyoRxYK2aJcQ57KRkMPCJyYhVm7661NDw0QCy9
 fieO3PMivWHyuV5Kux4DU/7hI5GLo24SeJBvmoJVDS9FzQ6vZDuUDkpti4gB6m/+S0o4uj7ZeAZ
 5cr83xZHwDllQN79nsA==
X-Authority-Analysis: v=2.4 cv=XvZvqlF9 c=1 sm=1 tr=0 ts=6b1acd9c cx=c_pps
 a=OvjpmfG2phmKxcO1Hl3QmQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=NEAV23lmAAAA:8
 a=Q4-j1AaZAAAA:8 a=t7CeM3EgAAAA:8 a=zjtiufAZAAAA:8 a=KDTxaR2oCFmIEBlUjqMA:9
 a=9H3Qd4_ONW2Ztcrla5EB:22 a=FdTzh2GWekK77mhwV6Dw:22 a=2tRhtM0yMehlNRDZlsEQ:22
X-Proofpoint-GUID: HDzRbGa4SE3nOJkcVrtDbHnyMYFAUYyp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 16:04:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252550
Content-Type: text/plain; charset="utf-8"

From: Sunil Dora <sunilkumar.dora@windriver.com>

rust-source.inc carries 0003-cargo-omit-host-triple-from-unit-metadata-hash.patch
so that cargo does not hash the "host:" line of rustc -vV into the unit
metadata of build scripts and proc-macros. That line goes into both
hashes of a host unit, so without the patch every target crate that has
a build script or uses a proc-macro gets a different unit_id, and with
that a different -C extra-filename and OUT_DIR path, on an x86_64 and
on an aarch64 build host.

This patch only handles the file names and OUT_DIR.
The symbol names (-C metadata) are handled by the cargo-c copy of
rust/files/0007-cargo-keep-host-deps-*.patch, which comes later in
this series.

cargo-c does not use that cargo binary. It links its own copy of the
cargo crate (from crates.io), so recipes built with cargo-cbuild still
have the problem. Carry the same patch here for that crate,
only the paths are different.

Since this is a copy of a patch we already carry, it should stay as
long as rust/files/0003-cargo-omit-host-triple-*.patch stays in
rust-source.inc. Whenever that one is updated or dropped, this one
should be updated or dropped along with it.

[YOCTO #16376]

Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
---
 ...-host-triple-from-unit-metadata-hash.patch | 66 +++++++++++++++++++
 .../cargo-c/cargo-c_0.10.28+cargo-0.101.0.bb  |  1 +
 2 files changed, 67 insertions(+)
 create mode 100644 meta/recipes-devtools/cargo-c/cargo-c/0002-cargo-omit-host-triple-from-unit-metadata-hash.patch

diff --git a/meta/recipes-devtools/cargo-c/cargo-c/0002-cargo-omit-host-triple-from-unit-metadata-hash.patch b/meta/recipes-devtools/cargo-c/cargo-c/0002-cargo-omit-host-triple-from-unit-metadata-hash.patch
new file mode 100644
index 0000000000..1710a65098
--- /dev/null
+++ b/meta/recipes-devtools/cargo-c/cargo-c/0002-cargo-omit-host-triple-from-unit-metadata-hash.patch
@@ -0,0 +1,66 @@
+From 5c4fd7d8b85f4de5be387777a782fc3ddd1227d8 Mon Sep 17 00:00:00 2001
+From: Alejandro Enedino Hernandez Samaniego <alejandro@enedino.org>
+Date: Tue, 15 Sep 2026 17:05:36 +0530
+Subject: [PATCH] cargo: keep the build host triple out of unit metadata
+
+cargo hashes the "host:" line of "rustc -vV" into the metadata of host
+units, that is build scripts and proc-macros. Every target crate that
+depends on one picks that up through its own metadata, so the same crate
+gets a different -C metadata and StableCrateId on an x86_64 and an aarch64
+build host. Drop the host from the hash. The same class of problem is
+reported upstream, framed as OS differences, in
+https://github.com/rust-lang/cargo/issues/8140.
+
+Patch by Alejandro Enedino Hernandez Samaniego, from his strict-version-hash
+v5 series for openembedded-core:
+https://lists.openembedded.org/g/openembedded-core/topic/120939810
+
+This is the patch carried in rust-source.inc for the cargo binary, applied
+here to the cargo library crate that cargo-c links against, so that
+recipes built through cargo-cbuild get the same behaviour.
+
+Upstream-Status: Inappropriate [OE-specific]
+
+Signed-off-by: Alejandro Enedino Hernandez Samaniego <alejandro@enedino.org>
+Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
+---
+ src/compiler/build_runner/compilation_files.rs | 10 ++--------
+ 1 file changed, 2 insertions(+), 8 deletions(-)
+
+diff --git a/src/compiler/build_runner/compilation_files.rs b/src/compiler/build_runner/compilation_files.rs
+index ee2b660..23d980f 100644
+--- a/src/compiler/build_runner/compilation_files.rs
++++ b/src/compiler/build_runner/compilation_files.rs
+@@ -904,7 +904,7 @@ fn has_remap_path_prefix(args: &[String]) -> bool {
+ }
+ 
+ /// Hash the version of rustc being used during the build process.
+-fn hash_rustc_version(bcx: &BuildContext<'_, '_>, hasher: &mut StableHasher, unit: &Unit) {
++fn hash_rustc_version(bcx: &BuildContext<'_, '_>, hasher: &mut StableHasher, _unit: &Unit) {
+     let vers = &bcx.rustc().version;
+     if vers.pre.is_empty() || bcx.gctx.cli_unstable().separate_nightlies {
+         // For stable, keep the artifacts separate. This helps if someone is
+@@ -913,7 +913,7 @@ fn hash_rustc_version(bcx: &BuildContext<'_, '_>, hasher: &mut StableHasher, uni
+         // omitted since rustc should produce the same output for each target
+         // regardless of the host.
+         for line in bcx.rustc().verbose_version.lines() {
+-            if unit.kind.is_host() || !line.starts_with("host: ") {
++            if !line.starts_with("host: ") {
+                 line.hash(hasher);
+             }
+         }
+@@ -926,12 +926,6 @@ fn hash_rustc_version(bcx: &BuildContext<'_, '_>, hasher: &mut StableHasher, uni
+     // This assumes that the first segment is the important bit ("nightly",
+     // "beta", "dev", etc.). Skip other parts like the `.3` in `-beta.3`.
+     vers.pre.split('.').next().hash(hasher);
+-    // Keep "host" since some people switch hosts to implicitly change
+-    // targets, (like gnu vs musl or gnu vs msvc). In the future, we may want
+-    // to consider hashing `unit.kind.short_name()` instead.
+-    if unit.kind.is_host() {
+-        bcx.rustc().host.hash(hasher);
+-    }
+     // None of the other lines are important. Currently they are:
+     // binary: rustc  <-- or "rustdoc"
+     // commit-hash: 38114ff16e7856f98b2b4be7ab4cd29b38bed59a
+-- 
+2.43.0
diff --git a/meta/recipes-devtools/cargo-c/cargo-c_0.10.28+cargo-0.101.0.bb b/meta/recipes-devtools/cargo-c/cargo-c_0.10.28+cargo-0.101.0.bb
index a08c674369..cf237a5e26 100644
--- a/meta/recipes-devtools/cargo-c/cargo-c_0.10.28+cargo-0.101.0.bb
+++ b/meta/recipes-devtools/cargo-c/cargo-c_0.10.28+cargo-0.101.0.bb
@@ -7,6 +7,7 @@ LIC_FILES_CHKSUM = " \
 
 SRC_URI = "crate://crates.io/cargo-c/${PV};name=cargo-c \
            file://0001-parking-lot-Use-libc-SYS_futex_time64-on-riscv32.patch;patchdir=../parking_lot_core-0.9.12/ \
+           file://0002-cargo-omit-host-triple-from-unit-metadata-hash.patch;patchdir=../cargo-0.101.0/ \
 "
 SRC_URI[cargo-c.sha256sum] = "489d4becd9fa75bf5b50af47267c88d2dcc6206a2850dc1f4f59d5e37d11e9c1"
 S = "${CARGO_VENDORING_DIRECTORY}/cargo-c-${PV}"
-- 
2.49.0

