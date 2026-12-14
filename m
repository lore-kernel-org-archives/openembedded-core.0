Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.73314.1797248597897876780
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 03:43:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@schnwalter.eu header.s=fm2 header.b=iI2NDYKa;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=dPtdvkzV;
 spf=pass (domain: schnwalter.eu, ip: 103.168.172.148, mailfrom: contact@schnwalter.eu)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 1D87EEC022D
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 06:43:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 06:43:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schnwalter.eu;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm2; t=1797248597; x=
	1797334997; bh=8pQpO1fwGNSytfyEOHtG5jvBwn2p+9pE0zHQI9KLL0U=; b=i
	I2NDYKa/cbSpkQNubWRNM6C9uRq7mmLhO8NZezblf4iaUs9XzWE9zHqd/Hc/eJlU
	iIu/7xzU2fT0M/AQcZKgY33CXWIr4hPo077yKRPzdjpY4v4niaCT5GcICwwwydtB
	yDkSSoMuTuP1VvXtFl0P4X24zWvRAM4AwqURpxbUAbPDBOwlTcTLe3SyIPB0TEea
	b2aHYWCihwcOR0+hq884fkfx5REeZ3NHpEJl/eLIWr45N4Z/Sak4PjQh8gDeZVP9
	xw1fDD3bkkULBMJ601AYZR1RQoNi3z5t6Kl7W0m/BsKo/rlfBF/OsgDu4l+mnKpl
	ZA0NQYt6CLPPD/q67OwDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797248597; x=1797334997; bh=8pQpO1fwGNSytfyEOHtG5jvBwn2p
	+9pE0zHQI9KLL0U=; b=dPtdvkzVGTNCNJkBj6JwCdjqbCA+FLqXkt/ZzVkn0Xzt
	Db5rKorEQtZUT+vYjIAMExzHvu4+SW9oliKgOqaby0Ufj97GGByfQH69QoE1eDlz
	paVXk6E97ajeQP29+481c8hjpt5sF8nzTKm7LK12lze/Ft1PnDp+mZdN7cg7dhBS
	8tcIrT8gp2l3MVSI0QTLreIhcxd+5Xb8JtiYRYBD58MKGiWvmXfySFxPTQMCHF04
	EpgvojOk5tkY4hk1PBNr+TkEhunca9d5tg/zHwE1KgTFcvu2zNQF7oDj65xWzbAK
	WZtOGwodI7TEILU3qHWKOwldnRbMXr+59Gspn9HlCg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=schnwalter.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797248597; d=schnwalter.eu;
	mf=PGNvbnRhY3RAc2NobndhbHRlci5ldT4=;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:dF84rsRp0qlYLaeJtvMDSNAQB/2m7Or1r1imwbu7yWhSsOK
	mq+0g0KYHUvNThlJqwyRoNWclCwPhNpFoUsKmkiAQ6yRh86WUV3Kq+rmhBNX0/lF
	hvyuYs4mywO5VKe1ZRdki8UE0oHat20hT4N1n6SEansXSirfl8QJA+Y+HXNL0fv+
	Zp/0ApydH4CVweWk7nOncpxvYrve3QsGopijTua9qD9uX+g6RCdWUuFvEpXa7V6U
	szizqAp3zOlb7fCTpfiE/vlJgMzGNX0w+PtuDSxSEeRWbKsHAOke0Tuc4Q0i2gps
	iehM2i5/dIG7wTSuedfavXQwk1ZqrqBguNzVpAQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:YkW4dH7m2+nNIVygXOWAibafn7J/Tbl5Gnx7B66y8Fk=:LnxTQf/KXsnzCVoclfu8XPH1b4dKRDAtx09xY8Tzcfk=;
X-ME-Sender: <xms:VNYfa8Qwu93tVfMeHMf9OHhGlS7jSDJlhgTa8D12lyMAA5mgCcpEVw>
    <xme:VNYfa_x6x1vGI0ZNzqq_VCMwyeRZmJFc_rPp7mXRY06as-vGoEzhklqhVTpaka42b
    FXmGo33L3uUdLzi6cEV-w8m3B2P6u_BKveMmVVruC9HzLFEE5flBI8>
X-ME-Received: <xmr:VNYfa3e7BmnyANUPWRHWn6Fqng2nQ_mRp3-IZQyBZ6NYgd63nqPGrXydTmYqwbMpHYQ>
X-ME-Proxy-Cause: dmFkZTENlbZExeEtNMKKo/nmgE4/rgjiOYwfDRKlGdUMHwFmdNnGrmOsA6VhVkI7/s0+z8
    ve35Kobd5MGVa10sf4tU7WujtRg40FNy+r/nXXwR1WPLx8orrVHVZRDxfg9S+FEMiwVGaK
    p46rxDpcvp6x8JUH1aY5/pwUwNxTskZ14ursKZoCRSOsiKOw+7p7FmiGD38oPnib+QB/+L
    Qv1XkJuH5EylXh/2JmoEQ3CIgEDZliGBmsKBJSCmUlNJp5+KHbsq9LCD6cxRzK8yRaqE4S
    OT0G49Ebe6PX1My8DbXjppEgUZD5U3xzXqBfq7rmZVLUlpQNaU+oBNu6tdLPs8s/gl/XIz
    9kZJ1y6AoE2Gra7TykHw/JTv8BK/E9DJ/zsn5R7gbcPVZdCyJSx9RSwZaJffbOoFxGfZv4
    iBcF6Q0quBDqvqmk6FzSO1prP2tI6HHBsm3lLV1/b2FNKT/sbEueiJvSPBs/UfcnMt0tRR
    9BfQHyuLD5SLkoE4fLJGTJfYJRIN7RGT9KOnG8C/wcup8aqPxOaf7zEap+i0Cb2hlBed45
    X/VC9rzk6ZW3jK2/JVzNDrfrppOs109ZjMKXvTQh247r+Pk/C/S8Pct4lsZoTmqkiKZ3zB
    a32RHhwJjDPqvUIxAqfQaRZE9YdFXi8u/0SVIMROo4Kn4P7OFTO246mcJ3Rg
X-ME-Proxy: <xmx:VNYfa7IE2e_5k7RdnzkoM5doeQdgHZB8-mZQQ3PBsalpFQkE9fQe8w>
    <xmx:VNYfa4FpfbP9cbI--M3SwAipVPJVAWACgIx3MBxgd8NsZ6dVFlCm5Q>
    <xmx:VNYfa1q9s9eYr3yJFsXdu7qv5gkyZu87BvIoZ7t00k5WMde45-00jQ>
    <xmx:VNYfaxQuM8qHPBx6zHlzXDq2100_D4TbafpcicemPST4elbuZ1ZRnw>
    <xmx:VdYfa02G89WX3ZWBMAb4AJbYiMS8xYdvQ5C88CRP7U0drjlckKP_zFhS>
Feedback-ID: i455149b6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 06:43:16 -0500 (EST)
From: Walter Werner Schneider <contact@schnwalter.eu>
Subject: [PATCH RFC 0/2] List of GPT GUIDs for partitioning images
Date: Mon, 14 Dec 2026 13:43:01 +0200
Message-Id: <20261214-gpt-part-guid-list-v1-0-1bb4c1380434@schnwalter.eu>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6W8swturKV6FfwAr+Khptu4IjVkU
 xFK/92oxxmYmWGSVAz7akaSl5o+xwK8quBv3RiEtC8Mt3YNO95QiJlilzKFSXt6qGVqh5ob5nr
 Xbj1KGJMM+v5NzzgdD7j8pU3Xu/j83WFZPgoLMOt7AAAA
X-Change-ID: 20261213-gpt-part-guid-list-8f416114985c
To: openembedded-core@lists.openembedded.org
Cc: Walter Werner Schneider <contact@schnwalter.eu>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248596; l=3984;
 i=contact@schnwalter.eu; s=20251106; h=from:subject:message-id;
 bh=LnxTQf/KXsnzCVoclfu8XPH1b4dKRDAtx09xY8Tzcfk=;
 b=wwGMiqeuJnpiODgp4Vay+43Foea5RqM/IKB1AF8VNMclX3vRyF1blyjM8/xwy/hcU/YUuQI6a
 hwtCvutkxhbA2pj0/Wg4/VutQXbvv/MdzuMbMeH6X1OSfCdvWXcxxHF
X-Developer-Key: i=contact@schnwalter.eu; a=ed25519;
 pk=OoafUGtB7zQJLYhKA7ALCjqddXAaem/uP/eb3GGNkTI=
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 11:43:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252763

While working on fixing the boot for my SBC in meta-riscv, I've noticed
that there is no GUID for describing a GPT partition that is meant to 
contain binary data as is, without using a file system or a dm-crypt
container and I think OE is the right place to add such a GUID.

The GPT specification encouranges "OS vendors" to define their own GUIDs
for the various partition types they use. 

In this patch set I've gathered a few GUIDs and documented their provenance
and I've also generated a new GUID to solve the issue I've mentioned above.

I'm thinking that I now need to update all qemu wks files to use these new
GUIDs and add some selftest to prevent regressions. Adding GUIDs to partitions
for an exising image, will cause boot problems if the system expects the
old root partition GUID to still be present.

Note that this is the "Partition GUID", not the "Partition unique GUID". Multiple
partitions can have the same 'Partition GUID', see this gdisk output:

==========
Command (? for help): o
This option deletes all partitions and creates a new protective MBR.
Proceed? (Y/N): y

Command (? for help): n
Partition number (1-128, default 1): 1
First sector (34-204766, default = 2048) or {+-}size{KMGTP}: +2M
Last sector (6144-204766, default = 202751) or {+-}size{KMGTP}: +4M
Current type is 8300 (Linux filesystem)
Hex code or GUID (L to show codes, Enter = 8300): 8301
Changed type of partition to 'Linux reserved'

Command (? for help): n
Partition number (2-128, default 2): 
First sector (34-204766, default = 14336) or {+-}size{KMGTP}: 
Last sector (14336-204766, default = 202751) or {+-}size{KMGTP}: 
Current type is 8300 (Linux filesystem)

Command (? for help): i
Partition number (1-2): 1
Partition GUID code: 8DA63339-0007-60C0-C436-083AC8230908 (Linux reserved)
Partition unique GUID: A4EB2A12-A222-48B1-A2C8-D8EF3E50DBF3
First sector: 6144 (at 3.0 MiB)
Last sector: 14335 (at 7.0 MiB)
Partition size: 8192 sectors (4.0 MiB)
Attribute flags: 0000000000000000
Partition name: 'Linux reserved'

Command (? for help): i
Partition number (1-2): 2
Partition GUID code: 0FC63DAF-8483-4772-8E79-3D69D8477DE4 (Linux filesystem)
Partition unique GUID: 0FA7BF8E-4E16-4894-929F-63F29163A810
First sector: 14336 (at 7.0 MiB)
Last sector: 202751 (at 99.0 MiB)
Partition size: 188416 sectors (92.0 MiB)
Attribute flags: 0000000000000000
Partition name: 'Linux filesystem'
==========

And I'm thinking that breaking everybodys builds by updating the other
images is not worth it. Maybe introducing some new ones would be better.
Instead of core-image-minimal, we could have oe-image-minimal, or something.

As mentioned in the comments and commit messages, these GUIDs are used
by various tools that deal with GPT disks (mounting, formatting, etc).

In the patch of GUIDs I skipped several GUIDs that that exist in the
wikipedia GPT page:
- Linux reserved, for this GUID, man gdisk references wikipedia but I
  couldn't find the actual origin of the GUID.
- GUIDs for all platforms that support LE and BE endianess, didn't know
  how to define them in the conf file, see first patch.

Please let me know if this is something appropriate for OE so I know if
I should continue working on this.

P.S. I also plan to define a few GUIDs in maineline u-boot and improve
partition detection in u-boot, but this OE patch is my starting point,
so I can test things out.

Thanks for your time,

---
Walter Werner Schneider (2):
      gpt-guid.conf: Add GPT GUIDs defined by vendors
      gpt-guid.conf: Define an OE specific GPT GUID.

 meta/classes-recipe/image_types_wic.bbclass |   3 +
 meta/conf/gpt-guid.conf                     | 157 ++++++++++++++++++++++++++++
 2 files changed, 160 insertions(+)
---
base-commit: 3c0c9fea37b22807bc31f92ecfbe89e50ceb0428
change-id: 20261213-gpt-part-guid-list-8f416114985c

Best regards,
--  
Walter Werner Schneider <contact@schnwalter.eu>

