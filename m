Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.24])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10352.1797600612388703563
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 05:30:12 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=knr7nW3U;
 spf=pass (domain: est.tech, ip: 52.101.83.24, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VNf23AGfBZhrHlZsPrchRRyxH4wRnlELoW0jvaoDmbuwJIsOnPxM77e4yD6hzplHMFDhS0m+nsf+/cixfK1kUYOsAtJL/HjjMRWjOtbaWOlJqTF5WNcdhFneLvC7n+LqXAplLeW675F1LCbW9QKG3ALNO/PeO0SO6I3AahZq6AhHmbl0aisXo+oQfBqkxS9jHst2WBN9H9JV64UqarupFYPfYPV9kdXzhcsILnzCezc4S7wbq8eo7Ikw950zqrxA83dOXrywag7DUV/hWPc6qiZsx+ej5LtbulSf1X42SVEe09lq5TNZgmxpCSaansFO8ltUFDWR+DUAyjiA6mfcpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sw5yT2C9JkFuaUfGgG0u4rsdMe5goffpwgsbQN3XVPo=;
 b=Bq1oPkM6Kt7A1jka9qrciXAnpCBM3y44k7y9CwwtZcc+I+hZiABiU8WcShxvffXrBLdrJrpvrAQLC4Ve6m0cU0ofRDR4CZmbO5MmO/CjurVI2XRgaHP1zk3nR/CHesVKBr+RmGWfhdiyDFpbHrn2lM+mLKvwXFFWPIlSjyKXwSAslaAuiE5Xj4fYPPv23Uv25ZxEm9RgIz1bv8NiiqMXzMIr0y++gxqPe2h/4Ys1hj1oPYTM2RdOolb7E1WilSzwQSNI2Bm9k5ajap1ur9HmZXzOaFdff8q4mjVNSMwSTAwhlduzJOjIDyw93hC2sfZ+zfIJYBpLCs64zi0iiBQb1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sw5yT2C9JkFuaUfGgG0u4rsdMe5goffpwgsbQN3XVPo=;
 b=knr7nW3UDvcOd1n+srjKQw2SEt+K+PD/c4F0HTGbG6JPPx/dv9JEixZkt68MxBJu8KMi6HtmLgw70wMungFQPwiWlV/Qb60q/9bJBa/bBIol5Pot05RXD4g9k1YtZojAMfi/elRCW0rnM4CGftAd+tIC/NWtGMh9JSbxymRht+4+Zz/fKKiqQFTCt09VHsJO4MNxAiDyU2OjdJ9avzgS08DLtntyE7qL0QGgmu52ppvy7wIexsErparukASUtXb9Z0pXeky7l/UM0dUx4qrKCdqFAbI+SOrVfBGeSRtHGy2sEs4SqKEk3MJ4IsiibWA+nbGeMB9R2wG/wsnoIUAbGA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM4P189MB3458.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 13:30:08 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 13:30:07 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [wrynose][PATCH 0/2] apr-util: stable upgrade to 1.6.6
Date: Fri, 18 Dec 2026 14:30:04 +0100
Message-ID: <20261218133006.56253-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0663.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:316::10) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM4P189MB3458:EE_
X-MS-PublicTrafficType: Email
client-request-id: e23f4328-3878-4edf-a6fe-b7b3196659a8
request-id: ac9e1a92-f647-42b1-b6e6-08df5d0b0872
X-MS-Office365-Filtering-Correlation-Id: ac9e1a92-f647-42b1-b6e6-08df5d0b0872
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261021121427099003|261021123027099003|261009223027099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: M7kKxLEoAgvB7Ko+QR7SZoU2udfq7/JvpM6xiZIswLZTj++YVk8cjVHXLCKCDvRb+Bl0IWNdDOHcmKxPqecBZBcGl31pWypGc0btxedIU2flyWdd4hnyzv3zASudmAJ1RAWI1klZk0A9vv3fLjTE/5VaWRYZSHH7GSfBrPH02oxcOI+DTRGBFJ+EfbcU/zPw9r7juqiTwoDprb9XvyNXb79Kfg+FfTwYxlMfcVfpVHutKiu+VK6Ml4WpDuCqeGOzSXGGm1W7rlm/D5IOFZW3WbRUoK0XPt6mnj60nr7RzO6c7IfbyNQr6MLU11KBbjmzIwdo0Oy45MzK5Q4gubDo3ajOtqktsSdi7cLo/YDUC0aRXao0ODpSTbVDHr+0Tr5VnHNxy/7uT5bFfC40vP4lsBEaAlHyqNnbEYPAcQYzTxscp6Sbtdn0ha1QnBgbmLPHjMupYTgT1LrBlEcmjO8vE8bAF+b7W/bgo4mG+M8D59Au8m3D99x5j7WnN1BvhtQKle1QgRvhItuvkYuzWL2GdUjMES7G7FN8L/nyN1Al7nEk/6sEq/1KPZ97kU3JUxmFMCjkngP2dx6TsaS8mCKJ6wjDEtyETaeIJHEfJ0SaapsDRdbN+Pc6AwwbAeB+W6TurU3AhZKOwCH6qBdRkPzo6OeQrT54IXPwGRJ3gRuBhyw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:da;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vMr8mLHRk8/6VhEUVHxKggPEYD4pEhxs5NqqIeJph7cghnhc4gPT9yZOpSbo?=
 =?us-ascii?Q?Q1QoT2z33RctTsiUNXBj1yI8R1tDYr3Xj0QiO1TjN33YF5lHq8bQJfhVy07b?=
 =?us-ascii?Q?tJ2t/7rA/7gbt3pnJRQqkf56IjpOdtHBalj6PM45cjZ1XRGlMBkkqLYvSkEG?=
 =?us-ascii?Q?Lwr55HU22+tRDh0s/Z2Q4phUcUR/E9iDwQf0puFafYbPRmp0cqNJ2VPj+hM8?=
 =?us-ascii?Q?qLh+/HpQDUwyPwg+yhaPUtUHdxgqyoOJCm2RJ+AuZAqkFCKL2HCkVHfgXDEP?=
 =?us-ascii?Q?r/JmAVKSG0C+WfjlDSLWtqiyuU4M2WyN8R7JT2YgmsPpdiCk6fbZWJryN4B5?=
 =?us-ascii?Q?Agum5E0YczHMcPVplEDfP74/pT5AC4vI/YYokX4Wv2uv6wwg9kRt6An7+VBx?=
 =?us-ascii?Q?BDaKFKD1xu49oVbkNP1TMs+67TzBw5qYsDcqupyJ5zFKyzBSJwcIVXdqxNj2?=
 =?us-ascii?Q?09XbndtWfedPMbioOQ7kALzGA68nsKNQdE9fqXsnnboVcjgkOaDZNAmW8Yzx?=
 =?us-ascii?Q?AMDY1RuSkHxSMYOI0idaW9BRrTyCQMm9FRLzHAJkvNUdFv6KamkIPvrCs01P?=
 =?us-ascii?Q?rvT6YpnwcDmB7gad6h//L77AWLoGwwAa2gkQZiFEDKGuCXME7dzRv9CBwXq9?=
 =?us-ascii?Q?X7qf/2EyxRzSCngBmYLFJ7sd65gAHr0XYuUT6Iq0lF7FmqkLSw4hy5tVrEXi?=
 =?us-ascii?Q?LmTJ/c++hIfoYGUEarsoJaC2BLQWqGmoe7eMe4n1OyTRH3I6Za1w//ZKEqyJ?=
 =?us-ascii?Q?sM59P2tyAUCp2Qb7jEW0ph0wQjWEW4N9uvCeqVhQYiXPrDH77VXbDldBMwtV?=
 =?us-ascii?Q?MM0cEBzUBJz+gVVQyWKEZGmXN6blhXsec7knQmr3FTFEWP6Fn28cZD8gxoHs?=
 =?us-ascii?Q?gdsGbu//Dq8W+k356uOINh1IwiSWroVSZHwXrSEKdoTLVUoihn2eqQ1yVlyH?=
 =?us-ascii?Q?nbhpzg5Bjb/4Hx31Wv7JHvOqpUZ6WUBZX0tGlMfCnmFfI/gABKAvFLkNMpwc?=
 =?us-ascii?Q?AaeJhBVZtE4HLhT+n/9qypu21rWknMP/oz3CLkZgcPONDRJId+OWZNrBF3yZ?=
 =?us-ascii?Q?xSmQgNFrJBjYaTCsYMbFYsrnNhmoP2ah6Sy79z6rEHvW3ljJ6z/M5ToCv/Mj?=
 =?us-ascii?Q?CAUDPv+MTXM6x31vdwp9KtBZJrqzaqS238tupMH5ok1wjyHEtjn4CcSCaX+w?=
 =?us-ascii?Q?evqKKj5ikepeyU9+OSR1ok87wYcMJRmLWEJmxz30szPIW6uAmMyshUm3BIyA?=
 =?us-ascii?Q?5cxe9rRQFRpV0qHO0c9tQyTiJhD1F7wlhSJbwFaZXUEZJdEpLrZ/YcLfl0gE?=
 =?us-ascii?Q?emIsS+G6YN34/do7AuaoHA8pGQI9QuDtj6rgMNN7ZVybAfQeL2yodm1Ml0nt?=
 =?us-ascii?Q?SCcIwhv4XCeOOKUpvp1N4znCPhCJeiMez3G+fmgxxtDJIEhmplE8ygzzfl6z?=
 =?us-ascii?Q?oR9YAPx3zzHkMy87Swgqw/SJ9Zq/FmD0DbH9bGgZs5EmoDiDzDj7og7vDmp/?=
 =?us-ascii?Q?TmWbHJqdCdzCsA6b1Z8w5nfmT8k/5J3vQPY614kwqoXHgru2y2CQanW1RV7g?=
 =?us-ascii?Q?2ZhhDnU9T7qMOz9RdHodll3Aguw/2XGUg0GMvwDdk2WfQ047wylaXvC9EEqL?=
 =?us-ascii?Q?Xq5vKo+wLisL9O5AJgn71rK2sv9EQ46cf9wU3XDJ6mf0PFMmLEzRX7FISK9U?=
 =?us-ascii?Q?4YM8ygQYWqYpH0CUgDbe+23p4eigUu1A3KOpHpgq1MvxXpl/yWIs0pNwqMlS?=
 =?us-ascii?Q?PeIHwsMkhw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ac9e1a92-f647-42b1-b6e6-08df5d0b0872
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:30:07.8628
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y4nL1gG4L/m0rtm9AXyUWFPSGUGw5vJqFy+OjRIdIlGsnklmwHg3CdO6YqLBTnDHF/JiTLaYcFBobd2v90MkKvPDAI5A7VXnyqsFVkzXSwM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM4P189MB3458
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 13:30:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253303
Content-Type: text/plain; charset="utf-8"

Mark apr-util for stable point release upgrades and upgrade it to
1.6.6.

Jaipaul Cheernam (2):
  apr-util: inherit upstream-stable-release-point
  apr-util: upgrade 1.6.5 -> 1.6.6

 .../apr/{apr-util_1.6.5.bb =3D> apr-util_1.6.6.bb}              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-support/apr/{apr-util_1.6.5.bb =3D> apr-util_1.6.6.bb}=
 (95%)

