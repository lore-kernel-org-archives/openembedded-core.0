Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.73315.1797248599853270610
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 03:43:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@schnwalter.eu header.s=fm2 header.b=O+yGdaoV;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=a2f+mrmu;
 spf=pass (domain: schnwalter.eu, ip: 103.168.172.156, mailfrom: contact@schnwalter.eu)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id F22E914001BD
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 06:43:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 06:43:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schnwalter.eu;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm2;
	 t=1797248598; x=1797334998; bh=QguztB740XbIkKm3iHsudMBWgQMYTFBS
	83uEF7Z21Ew=; b=O+yGdaoVXqCtmt71Tu7MsFBN9ruWNTvC0/tpFloZ60gP2CiZ
	BOEAL+G01b/DFvQmk6OOrpUdfBKp+H5Gu0AzHe+Z6s9uhxaA7isYas6xoTUKwcUY
	Q3MmBBXCrs3/W2s3i6oqjSSsn7mWk1LyWxkFBSjTbDD6dZUx2HET3woq3a2Vdy/x
	S4N2fbcEiruDRL+TwpMMsNfeLzpv1kS8GMFOsVig1xEDV6n9YEQ2L+evpr0V00tr
	kyntEUjFseNhPCS1bJLHva8YvQLKFomFyUWtpQf/HNU2OQJFfnutcnb/CqF6Pi5z
	l/OkzLFAomwknPxUJLgx52tSTJpOPrzu+A4PTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797248598; x=
	1797334998; bh=QguztB740XbIkKm3iHsudMBWgQMYTFBS83uEF7Z21Ew=; b=a
	2f+mrmuUbz9dxs8j+73RSekTGB7cnwuihgISYbceeyOMkIDF8yCv51iLoRVWavSm
	gDt1SYja7m/YPOMrW69dVt1OQH7rzZ5jjJgF8qPt3qXOuAhcbs1sMjKW3Wk0eg9b
	9++6eMhazpOcNtK9aVCjRuPDGE2xUIoO1PvewlYlO3JOKzJP1Z0lfx/o4dhOAlvE
	zZTKbj9pt5oQnxfR64I2jRjBjnrYr/acnyIcldD0GnBKaJKfKj/erkgFoiI9Qlv4
	5/xsfy1RPAmjvdm38hwKE2FLKSxPKZWFzf2nkWvcbMG0IEzpGRRzMdgglL3hwLZ3
	W6iyMaMoZp9tdWXBofocw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=schnwalter.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797248598; d=schnwalter.eu;
	mf=PGNvbnRhY3RAc2NobndhbHRlci5ldT4=;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:oDESwEYpuV+4Nk5LcjMdacwNKr6kcir2w72p0NnTtrZz86P
	bhJn7dQL2c09mYykFiFZTnK1LRE0EPTP6I2ELjvGnPubeQ9mU9kS4ud/cvio3lxO
	TeKkCb/2FAUvz32GzOeubfyaqUNJ8GxMeDFkGKxrNqwHdhfmzdYAQAJ++pYH6Vd8
	OBf2W4X4wtBxZM5+jPI1/AR6WOTFu9DAsKTjATkkmdzcO239ntPLKXFiuUMKgBZE
	Cguft6xVwF3Am+IouswH9bY6Lk5EfTGdILyq6h8sSGiv6UBUf429uzc2G7kJOt9b
	OFkF6s1/lz4UM4S+HT+OQuNN1TscvRZqq2PmN8A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2HSlCNA9HhcrLbf8Jv+XM1X6KnZi1t7TqcSyYxwHQAY=:47GyW1Ls/BRiSaM2xIWH4b9dn9GVJhE20/Zid+6VdIM=;
X-ME-Sender: <xms:VtYfawCjPTmuRgz0Y0-6ax0Ewy3O44a92jfEYMcDthUU0eE9vo8QlQ>
    <xme:VtYfa4gGRNxAO_UW51lfD1FKNN6vJUbZE_sKmLoTuXVuGCkkztj6RYVdl74tJkXrc
    F5QVhTYrOTSYoetoAhhQDS6DVFZRH0dBd5JEusJdBw7s_am771nU44>
X-ME-Received: <xmr:VtYfaxPufRAuDR0s7gZmodhvuvtVHaxN8vr95j5zaf6o5fE1BY-95uNKACas94-8D-0>
X-ME-Proxy-Cause: dmFkZTFfwFDLGLfGTrxIRwGZWTrVyjEL46og4u9dXAd8OlGP52PJIOOFosM+Yko2q74xuZ
    QGoyK8E9KXQHbsTHvPQ+TR5ml9pmLNqiDHg96g50XFLT1jJCq5f7Vu0qJQdj/nr52Auq/X
    tQs2ekrjXQswrv25ZWDpspHHNwio50YvoKBJFLUzrhZ9GYATxCUiPV4KEqGwaR0pfqOtLm
    pL8cOQJc4rQ1p8nt76DzX9eL5dii7NIKvgHvbq8adC8AFsVefp55JHuen58SMnDp4ZWZg/
    ZwBS5/h/dO4vnHLDKiXr9HQULHItvb4Nl+kb5Kg0I46fNBxQObfD5ELbvM0FakeZzEGhQv
    mnSooCrxHNx1X3zf1A6PmmkeUERD7uJafG/BH2JQiR3RIsVRplWKAtW+YiqibV5FNbqXGd
    Il4UM1AsdKoLNKwxbUA/pHCuyieZbeB7MShTzjbAqxHNgzoSBP2Vr5dZEE7Jsnv1Uewi+H
    VDfFrSmpaVZaEzSZQvwgHNdohW4vFOpEKG3yhel5H6nE8Vh7JT3Uq1jknApyNcQ4euE/pU
    kERvFA25s2/N7AkCBeD/jUSaED0snDTPmescyiBziqZsndHkqpN5ZsMOi1VvaZHUT2oCZn
    ptBpB00B/Hv1Cyu3rOs3SYFgxU6kz9SWQ20gpje9DYGqAQDleIyziyZQU8qg
X-ME-Proxy: <xmx:VtYfax654USLJ-GzuctUOAT5Zdx_zIKjen6lOFNiKcGx8a3YBWzQIA>
    <xmx:VtYfa31D27VN3O240ObeHOA-jnhY96uioEYZ5uwasMo8Pc5UMF9ZyA>
    <xmx:VtYfa6b10afJqZVk5O383nrAund2QMcJt467FiNy_d--hVdgjAkoUQ>
    <xmx:VtYfa3ButVsPWe8RrdIIjwlNhkYuw7aUkevlkGkMP3fccZm8n0kQig>
    <xmx:VtYfa0kOkgKmTPOBFj_90E5Pf-XgBFDncdFzpU0WUDwFtFHJnosgUPti>
Feedback-ID: i455149b6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 06:43:18 -0500 (EST)
From: Walter Werner Schneider <contact@schnwalter.eu>
Date: Mon, 14 Dec 2026 13:43:03 +0200
Subject: [PATCH RFC 2/2] gpt-guid.conf: Define an OE specific GPT GUID.
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-gpt-part-guid-list-v1-2-1bb4c1380434@schnwalter.eu>
References: <20261214-gpt-part-guid-list-v1-0-1bb4c1380434@schnwalter.eu>
In-Reply-To: <20261214-gpt-part-guid-list-v1-0-1bb4c1380434@schnwalter.eu>
To: openembedded-core@lists.openembedded.org
Cc: Walter Werner Schneider <contact@schnwalter.eu>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248596; l=2130;
 i=contact@schnwalter.eu; s=20251106; h=from:subject:message-id;
 bh=47GyW1Ls/BRiSaM2xIWH4b9dn9GVJhE20/Zid+6VdIM=;
 b=O+N4NqToc8L9ox9oX1Qj/8ercP7BNg+cHCGO0zFehHAYcgR1hBTmH/+lFa6mWxY/ijtOgFngQ
 HaGHQ2XOf1rDi8hbFkW7Ea5PIuFuVPiFEbU0pORXnUUzRbdx1YAK2py
X-Developer-Key: i=contact@schnwalter.eu; a=ed25519;
 pk=OoafUGtB7zQJLYhKA7ALCjqddXAaem/uP/eb3GGNkTI=
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 11:43:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252765

The UEFI 2.11 GPT Disk Layout Specification states: "OS vendors need to generate their own Partition Type GUIDs to identify their partition types."

  https://uefi.org/specs/UEFI/2.11/05_GUID_Partition_Table_Format.html

Since no other vendor has defined a GUID for storing generic binary data inside a partition without using a file system, this commit introduces one that is meant to be used for that purpose.

Since GPT partitions have alignment restrictions that depend on the target device and can't always match the intended target address and size of the binary data to be stored, the partition MUST be expanded to include the desired target address and size of the binary data and the extra space MUST be filled with zeros.

If adjacent partitions can't be aligned properly, they should be merged into one partition or a GPT partition entry should not be created; See --no-table option for wic.

OE GUIDs MUST be generated using the uuidgen util-linux tool:
  uuidgen --namespace @dns --name "openembedded.org" --sha1

Signed-off-by: Walter Werner Schneider <contact@schnwalter.eu>
---
 meta/conf/gpt-guid.conf | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/meta/conf/gpt-guid.conf b/meta/conf/gpt-guid.conf
index f6b07b31c1..b45370514c 100644
--- a/meta/conf/gpt-guid.conf
+++ b/meta/conf/gpt-guid.conf
@@ -15,6 +15,14 @@ GPT_PART_GUID_ESP = "c12a7328-f81f-11d2-ba4b-00a0c93ec93b"
 # MBR partition scheme
 GPT_PART_GUID_LEGACY_MBR = "024dee41-33e7-11d3-9d69-0008c781f39f"
 
+################################################################
+# OpenEmbedded
+################################################################
+# Define GUID for storing generic data inside a GPT partition.
+# This partition is to be treated as an immutable binary blob by
+# tools that can't identify or don't understand the contents.
+GPT_PART_GUID_OE_GENERIC = "21ad5637-d1e4-56c4-a5f0-115c30978720"
+
 ################################################################
 # The Linux Userspace API (UAPI) Group
 ################################################################

-- 
2.56.1

