Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.73262.1797248598797028979
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 03:43:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@schnwalter.eu header.s=fm2 header.b=DK7GyS5X;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=ovjx5GjV;
 spf=pass (domain: schnwalter.eu, ip: 103.168.172.148, mailfrom: contact@schnwalter.eu)
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id 15B36EC023C
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 06:43:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Mon, 14 Dec 2026 06:43:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schnwalter.eu;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm2;
	 t=1797248598; x=1797334998; bh=z2YxdyovCV/tdlnCjVGkJ0ZQjeqOaSre
	FnU6LBAW0y4=; b=DK7GyS5XrSVQV8Cfd2S3MNRsw6u9Nn7CX2emXBPjRBRkOjba
	CaATq5AcP7RGNjI/K/Ol4LZyNg3GzbUcNocRMpnfFqdPvwA2ctanLZAm/7ZjuBvA
	+uH7KXdLHS8JUySmPvCJ3StWrXgLTsa0ZAVpVKhDQRdrx1+9hIkDfdgmSdWombUa
	O8YjwKMtDtFl8T5YLsn1U1WU1XUwTnLvsM/swNCsW3zuKnx/IunY1lscHt+cTKWQ
	t3itxw0qeiuczRnYW6n/bS9ikNubNgbAEzxwgIF+F/EZ+KoLul44NEOX16gJtCWB
	KwvelqIPD9wRtEvVBIid26yj/UswtbOFXDhMPA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797248598; x=
	1797334998; bh=z2YxdyovCV/tdlnCjVGkJ0ZQjeqOaSreFnU6LBAW0y4=; b=o
	vjx5GjV/BrxfnHE0SoPQLFUB9iy/szMsGaZqq/U05Y7v2JdysvmdbjthrasSi3ng
	Ebu8vHB18oWMtZ287MarLlhPEQeZMoEnmvHLCd5FRspdd4OGhjlsbXvdQrT1w8VT
	UA/utCeplORz3A549nXSSVNZoLpEbyfhffGp3IhQ7e4s8ytnnNp/q8nYnWGZZytb
	xNpcglwyn+fD1Yu74bhnQy69VOYWMlRkem8JJNuMKwhUPr2wCsBcEwZxRPzA0fRm
	8Xog+dmISMbgqhz1VZlb3Zz3gtTJ48MEEkhNx4Lu4vTcqs8VIxWhF6LtlzDTjO/9
	pfkdrPyCvobXR7Yeer0hQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=schnwalter.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797248598; d=schnwalter.eu;
	mf=PGNvbnRhY3RAc2NobndhbHRlci5ldT4=;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:adMYhbY2QBmiRUmByoiE4F18L9K5ZRERXP7aRhhhQdapzGh
	tUGqlfgk2vW+BrT10hNUqVqg8TmrUc/A5WtJU8sRjLGdCUJzl/G1G6IXZ5UUXtbm
	seK16R1RY6tJZffewwUoTrH2G+0RSqVouLirz7GRkZdcZnkHQ6hvL0M37hrDKRnr
	v3tPybZ5B7lvfZar+4BwNxJApCFcBt1CnKS0NJ+wKVrBulm4hSN+1sUSlYV3otMw
	gFl9L+S5kMtFMDt2+z64iD2qU2K+96hQWRGc3GaHyjcEYfKsfEpLTWoaJJCb+lj/
	T1IeL+G38fE64YfMif20LelBuwWHNA5TiLl8L4g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4zkTsdbkbbv99zWa1ZbgcOr7zkLwP8XIGUjpoqfCY3M=:sX68tCIcxO3bi+YCDIOslTT93Otiq/jvl3YRT8WXUMo=;
X-ME-Sender: <xms:VdYfa4qvm1UAdzTZUW_xkjyYIaZYjkjpuvpEcbJvTccjftmWoJzn-w>
    <xme:VdYfa0pZy6oefXPX8vdkq8LzrYs6LEm6ut6BBKscL7wG0If27tvGebYx7BxcoJfiy
    Ew0Nz4BbUy6pv9pDYLLg7XbrP5QGFpyb4PVZ0LoZoY8e7YdRaHyFMY>
X-ME-Received: <xmr:VdYfa612ThvKc3tjHuJETjMfHIR9lZiW7vHwJ4Y_mTx7nLX9tJxGgn8epBHek_vxvBA>
X-ME-Proxy-Cause: dmFkZTEFwdPgjKmC1lo92CgpXBi8+o3L4v0h9itaF5EHcFshTIdOhtjBuJu/bnLT5K59be
    Bv0OGlFf0x/+3JVaH57FLmV3tTiNCyAiRyFDDLlSyGr76RCZQMYs1P05e/qm5IQxc4D9Vu
    F1sXgqqsG4KpmOqGLaAFS/SD+9BhPfg1OnBE7w1tZPuLSRfDaT8V8rGuLwOvv9O1v38ZRN
    rhQNH9EcJ38h51hMgK1sk2hZPFvFheq9qE1/Rr0EBYs5DSQcAvnxGsOSfKPjelRwlkXIUO
    Mm2n89mL5KIFNCfxxfeeKYMJOAOeCfsW080MgIf4DSnNg/0hRNojvobOGCQqbxDHHInsUW
    iCVLZJ/T9nKY6GUTwwOSTxqNPNaAzHKWVe/dRhvTjl4U6VPc00beYMdK5P+Y+ipQ4v80wY
    Lecl3XxDE+Hm2sb4D4XFDoOs9MUZw8k3LbnbnVxeI3mj6bRHoUYlh1u2BtzQHPcX1LXClr
    FH85uq4XzdNKXH6IWvjnxiFCE/QKBCtPfCPbeK5KqvICrVw+3+vXxhajcb6H76n+PSc2KT
    3tPxsn/V8LdXt7iEPcB0LLIvyyANOt+cUSGt2eQpDE4IENrmqGnT3thBbuvQFtS3lkm9uf
    b3YA9rGnwH9jJ1+lSW/KZ03atEpOAvzTNYtmBMrO8pUarjVO01GmBgju9Bjw
X-ME-Proxy: <xmx:VdYfa7A-XrRfbujeJfbPprFInFtpzZtHY-OBT_KWzOAxhjLjRJK-Lg>
    <xmx:VdYfa6dOecwhOTK4CvcDfcFLsFvOG1X8aKTfUNfce2C4PSiOJG0aiw>
    <xmx:VdYfa4hy3P2DlAHCZDCWlOhIa4yQjLEmcuHDw9yqBXKCyG4zMu69DA>
    <xmx:VdYfa6qmt4a2cUzYMDR-QeDKKyE5juSUKtTmgqTjzQdzKJ6ZrcVYsw>
    <xmx:VtYfa3P29jqfl1TRsGJ9_t02sDTtXBbQiAdJeeat3o1IGQEP8Qe4ovXg>
Feedback-ID: i455149b6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 06:43:17 -0500 (EST)
From: Walter Werner Schneider <contact@schnwalter.eu>
Date: Mon, 14 Dec 2026 13:43:02 +0200
Subject: [PATCH RFC 1/2] gpt-guid.conf: Add GPT GUIDs defined by vendors
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-gpt-part-guid-list-v1-1-1bb4c1380434@schnwalter.eu>
References: <20261214-gpt-part-guid-list-v1-0-1bb4c1380434@schnwalter.eu>
In-Reply-To: <20261214-gpt-part-guid-list-v1-0-1bb4c1380434@schnwalter.eu>
To: openembedded-core@lists.openembedded.org
Cc: Walter Werner Schneider <contact@schnwalter.eu>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248596; l=9547;
 i=contact@schnwalter.eu; s=20251106; h=from:subject:message-id;
 bh=sX68tCIcxO3bi+YCDIOslTT93Otiq/jvl3YRT8WXUMo=;
 b=SE0O7JHmGf2tIEXuk3rdpk383+wSyBoGFgqaF4+UCeBm6ydTSkMPRmYaD6qUrW1O2OReq1dT8
 mRLIisJMWeFBzt6dBgjGB+kjsDDQ/JWsakYct+cen3kphHZnrc6ry4C
X-Developer-Key: i=contact@schnwalter.eu; a=ed25519;
 pk=OoafUGtB7zQJLYhKA7ALCjqddXAaem/uP/eb3GGNkTI=
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 11:43:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252764

Added a list of GPT partition type GUIDs defined by the GPT
specification or by vendors.

Disk-management tools use these to discover and configure
partitions or to suggest or limit available actions that can
be performed on them.

Signed-off-by: Walter Werner Schneider <contact@schnwalter.eu>
---
 meta/classes-recipe/image_types_wic.bbclass |   3 +
 meta/conf/gpt-guid.conf                     | 149 ++++++++++++++++++++++++++++
 2 files changed, 152 insertions(+)

diff --git a/meta/classes-recipe/image_types_wic.bbclass b/meta/classes-recipe/image_types_wic.bbclass
index cc7cf69edb..8c15175032 100644
--- a/meta/classes-recipe/image_types_wic.bbclass
+++ b/meta/classes-recipe/image_types_wic.bbclass
@@ -4,6 +4,8 @@
 # SPDX-License-Identifier: MIT
 #
 
+include conf/gpt-guid.conf
+
 # The WICVARS variable is used to define list of bitbake variables used in wic code
 # variables from this list is written to <image>.env file
 WICVARS ?= "\
@@ -40,6 +42,7 @@ WICVARS ?= "\
 	STAGING_DIR_HOST \
 	STAGING_LIBDIR \
 	TARGET_SYS \
+	${GPT_PART_GUID_LIST} \
 "
 
 inherit_defer ${@bb.utils.contains('INITRAMFS_IMAGE_BUNDLE', '1', 'kernel-artifact-names', '', d)}
diff --git a/meta/conf/gpt-guid.conf b/meta/conf/gpt-guid.conf
new file mode 100644
index 0000000000..f6b07b31c1
--- /dev/null
+++ b/meta/conf/gpt-guid.conf
@@ -0,0 +1,149 @@
+# List of GUIDs for the GUID Partition Table (GPT) disk layout.
+#
+# NOTE: GPT_PART_GUID_LIST needs to be updated when making changes.
+
+################################################################
+# UEFI Specification
+################################################################
+
+# UEFI GPT Disk Layout Specification defined partition GUIDs:
+# See: https://uefi.org/specs/UEFI/2.11/05_GUID_Partition_Table_Format.html
+# Unused Entry, reserved for emtpy slots in the partition table.
+GPT_PART_GUID_UNUSED = "00000000-0000-0000-0000-000000000000"
+# EFI System Partition
+GPT_PART_GUID_ESP = "c12a7328-f81f-11d2-ba4b-00a0c93ec93b"
+# MBR partition scheme
+GPT_PART_GUID_LEGACY_MBR = "024dee41-33e7-11d3-9d69-0008c781f39f"
+
+################################################################
+# The Linux Userspace API (UAPI) Group
+################################################################
+
+# Linux UAPI.1 The Boot Loader Specification defined partition GUIDs:
+# See: https://uapi-group.org/specifications/specs/boot_loader_specification/
+# Extended Boot Loader Partition
+GPT_PART_GUID_XBOOTLDR = "bc13c2ff-59e6-4262-a352-b275fd6f7172"
+
+# Linux UAPI.2 The Discoverable Partitions Specification defined partition GUIDs:
+# See: https://uapi-group.org/specifications/specs/discoverable_partitions_specification/
+GPT_PART_GUID_LINUX_GENERIC = "0fc63daf-8483-4772-8e79-3d69d8477de4"
+GPT_PART_GUID_LINUX_HOME = "933ac7e1-2eb4-4f13-b844-0e14e2aef915"
+GPT_PART_GUID_LINUX_SRV = "3b8f8425-20e0-4f3b-907f-1a25a76f98e8"
+GPT_PART_GUID_LINUX_SWAP = "0657fd6d-a4ab-43c4-84e5-0933c84b4f4f"
+GPT_PART_GUID_LINUX_TMP = "7ec6f557-3bc5-4aca-b293-16ef5df639d1"
+GPT_PART_GUID_LINUX_VAR = "4d21b016-b534-45c2-a9fb-5c16e091fd2d"
+
+# Partition containing the per-user home file system.
+GPT_PART_GUID_LINUX_USER_HOME = "773f91ef-66d4-49b5-bd83-d683bf40ad16"
+
+# Partition containing the root file system.
+GPT_PART_GUID_LINUX_ROOT = "${GPT_PART_GUID_LINUX_GENERIC}"
+GPT_PART_GUID_LINUX_ROOT:arm = "69dad710-2ce4-4e3c-b16c-21a1d49abed3"
+GPT_PART_GUID_LINUX_ROOT:aarch64 = "b921b045-1df0-41c3-af44-4c6f280d3fae"
+GPT_PART_GUID_LINUX_ROOT:loongarch64 = "77055800-792c-4f94-b39a-98c91b762bb6"
+GPT_PART_GUID_LINUX_ROOT:riscv32 = "60d5a7fe-8e7d-435c-b714-3dd8162144e1"
+GPT_PART_GUID_LINUX_ROOT:riscv64 = "72ec70a6-cf74-40e6-bd49-4bda08e8f224"
+GPT_PART_GUID_LINUX_ROOT:x86 = "44479540-f297-41b2-9af7-d131d5f0458a"
+GPT_PART_GUID_LINUX_ROOT:x86-64 = "4f68bce3-e8cd-4db1-96e7-fbcaf984b709"
+# Partition containing the root verity data.
+GPT_PART_GUID_LINUX_ROOT_VERITY = "${GPT_PART_GUID_LINUX_GENERIC}"
+GPT_PART_GUID_LINUX_ROOT_VERITY:arm = "7386cdf2-203c-47a9-a498-f2ecce45a2d6"
+GPT_PART_GUID_LINUX_ROOT_VERITY:aarch64 = "df3300ce-d69f-4c92-978c-9bfb0f38d820"
+GPT_PART_GUID_LINUX_ROOT_VERITY:loongarch64 = "f3393b22-e9af-4613-a948-9d3bfbd0c535"
+GPT_PART_GUID_LINUX_ROOT_VERITY:riscv32 = "ae0253be-1167-4007-ac68-43926c14c5de"
+GPT_PART_GUID_LINUX_ROOT_VERITY:riscv64 = "b6ed5582-440b-4209-b8da-5ff7c419ea3d"
+GPT_PART_GUID_LINUX_ROOT_VERITY:x86 = "d13c5d3b-b5d1-422a-b29f-9454fdc89d76"
+GPT_PART_GUID_LINUX_ROOT_VERITY:x86-64 = "2c7357ed-ebd2-46d9-aec1-23d437ec2bf5"
+# Partition containing the root verity signature.
+GPT_PART_GUID_LINUX_ROOT_VERITY_SIG = "${GPT_PART_GUID_LINUX_GENERIC}"
+GPT_PART_GUID_LINUX_ROOT_VERITY_SIG:arm = "42b0455f-eb11-491d-98d3-56145ba9d037"
+GPT_PART_GUID_LINUX_ROOT_VERITY_SIG:aarch64 = "6db69de6-29f4-4758-a7a5-962190f00ce3"
+GPT_PART_GUID_LINUX_ROOT_VERITY_SIG:loongarch64 = "5afb67eb-ecc8-4f85-ae8e-ac1e7c50e7d0"
+GPT_PART_GUID_LINUX_ROOT_VERITY_SIG:riscv32 = "3a112a75-8729-4380-b4cf-764d79934448"
+GPT_PART_GUID_LINUX_ROOT_VERITY_SIG:riscv64 = "efe0f087-ea8d-4469-821a-4c2a96a8386a"
+GPT_PART_GUID_LINUX_ROOT_VERITY_SIG:x86 = "5996fc05-109c-48de-808b-23fa0830b676"
+GPT_PART_GUID_LINUX_ROOT_VERITY_SIG:x86-64 = "41092b05-9fc8-4523-994f-2def0408b176"
+
+# Partition containing the /usr file system.
+GPT_PART_GUID_LINUX_USR = "${GPT_PART_GUID_LINUX_GENERIC}"
+GPT_PART_GUID_LINUX_USR:arm = "7d0359a3-02b3-4f0a-865c-654403e70625"
+GPT_PART_GUID_LINUX_USR:aarch64 = "b0e01050-ee5f-4390-949a-9101b17104e9"
+GPT_PART_GUID_LINUX_USR:loongarch64 = "e611c702-575c-4cbe-9a46-434fa0bf7e3f"
+GPT_PART_GUID_LINUX_USR:riscv32 = "b933fb22-5c3f-4f91-af90-e2bb0fa50702"
+GPT_PART_GUID_LINUX_USR:riscv64 = "beaec34b-8442-439b-a40b-984381ed097d"
+GPT_PART_GUID_LINUX_USR:x86 = "75250d76-8cc6-458e-bd66-bd47cc81a812"
+GPT_PART_GUID_LINUX_USR:x86-64 = "8484680c-9521-48c6-9c11-b0720656f69e"
+# Partition containing the /usr verity data.
+GPT_PART_GUID_LINUX_USR_VERITY = "${GPT_PART_GUID_LINUX_GENERIC}"
+GPT_PART_GUID_LINUX_USR_VERITY:arm = "c215d751-7bcd-4649-be90-6627490a4c05"
+GPT_PART_GUID_LINUX_USR_VERITY:aarch64 = "6e11a4e7-fbca-4ded-b9e9-e1a512bb664e"
+GPT_PART_GUID_LINUX_USR_VERITY:loongarch64 = "f46b2c26-59ae-48f0-9106-c50ed47f673d"
+GPT_PART_GUID_LINUX_USR_VERITY:riscv32 = "cb1ee4e3-8cd0-4136-a0a4-aa61a32e8730"
+GPT_PART_GUID_LINUX_USR_VERITY:riscv64 = "8f1056be-9b05-47c4-81d6-be53128e5b54"
+GPT_PART_GUID_LINUX_USR_VERITY:x86 = "8f461b0d-14ee-4e81-9aa9-049b6fb97abd"
+GPT_PART_GUID_LINUX_USR_VERITY:x86-64 = "77ff5f63-e7b6-4633-acf4-1565b864c0e6"
+# Partition containing the /usr verity signature.
+GPT_PART_GUID_LINUX_USR_VERITY_SIG = "${GPT_PART_GUID_LINUX_GENERIC}"
+GPT_PART_GUID_LINUX_USR_VERITY_SIG:arm = "d7ff812f-37d1-4902-a810-d76ba57b975a"
+GPT_PART_GUID_LINUX_USR_VERITY_SIG:aarch64 = "c23ce4ff-44bd-4b00-b2d4-b41b3419e02a"
+GPT_PART_GUID_LINUX_USR_VERITY_SIG:loongarch64 = "b024f315-d330-444c-8461-44bbde524e99"
+GPT_PART_GUID_LINUX_USR_VERITY_SIG:riscv32 = "c3836a13-3137-45ba-b583-b16c50fe5eb4"
+GPT_PART_GUID_LINUX_USR_VERITY_SIG:riscv64 = "d2f9000a-7a18-453f-b5cd-4d32f77a7b32"
+GPT_PART_GUID_LINUX_USR_VERITY_SIG:x86 = "974a71c0-de41-43c3-be5d-5c5ccd1ad2c0"
+GPT_PART_GUID_LINUX_USR_VERITY_SIG:x86-64 = "e7bb33fb-06cf-4e81-8273-e543b413e2e2"
+
+################################################################
+# Other projects
+################################################################
+
+# Partition containing LVM data.
+# See: man pvcreate
+GPT_PART_GUID_LVM = "e6d6d379-f507-44c2-a23c-238f2a3df928"
+
+# Partition containing LUKS encrypted data.
+# See: dm-crypt mailing list archives
+GPT_PART_GUID_DM_CRYPT = "7ffec5c9-2d00-49b7-8941-3ea10a5586b7"
+GPT_PART_GUID_DM_CRYPT_LUKS = "ca7d7ccb-63ed-4c53-861c-1742536059cc"
+
+# U-Boot defined GUIDs:
+# See: u-boot/include/part_efi.h
+# NOTE: u-boot, u-boot SPL and u-boot TPL are not stored on GPT defined partitions.
+# Partition containing u-boot environment data.
+GPT_PART_GUID_UBOOT_ENV = "3de21764-95bd-54bd-a5c3-4abe786f38a8"
+
+# Microsoft defined GUIDs:
+# See: PARTITION_INFORMATION_GPT struct from the Win32 API
+# Microsoft reserved partition.
+GPT_PART_GUID_MS_RESERVED = "e3c9e316-0b5c-4db8-817d-f92df00215ae"
+# Microsoft data partition, only partitions of this type can be assigned drive letters in Windows.
+GPT_PART_GUID_MS_BASIC_DATA = "ebd0a0a2-b9e5-4433-87c0-68b6b72699c7"
+
+################################################################
+# List of GPT_PART_GUID_* variable names for WICVARS
+################################################################
+
+GPT_PART_GUID_LIST = " \
+    GPT_PART_GUID_UNUSED \
+    GPT_PART_GUID_ESP \
+    GPT_PART_GUID_LEGACY_MBR \
+    GPT_PART_GUID_XBOOTLDR \
+    GPT_PART_GUID_LINUX_GENERIC \
+    GPT_PART_GUID_LINUX_HOME \
+    GPT_PART_GUID_LINUX_SRV \
+    GPT_PART_GUID_LINUX_SWAP \
+    GPT_PART_GUID_LINUX_TMP \
+    GPT_PART_GUID_LINUX_VAR \
+    GPT_PART_GUID_LINUX_USER_HOME \
+    GPT_PART_GUID_LINUX_ROOT \
+    GPT_PART_GUID_LINUX_ROOT_VERITY \
+    GPT_PART_GUID_LINUX_ROOT_VERITY_SIG \
+    GPT_PART_GUID_LINUX_USR \
+    GPT_PART_GUID_LINUX_USR_VERITY \
+    GPT_PART_GUID_LINUX_USR_VERITY_SIG \
+    GPT_PART_GUID_LVM \
+    GPT_PART_GUID_DM_CRYPT \
+    GPT_PART_GUID_DM_CRYPT_LUKS \
+    GPT_PART_GUID_UBOOT_ENV \
+    GPT_PART_GUID_MS_RESERVED \
+    GPT_PART_GUID_MS_BASIC_DATA \
+"

-- 
2.56.1

