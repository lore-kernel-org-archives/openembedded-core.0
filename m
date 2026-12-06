Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5570.1796600047503189719
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:34:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=g9we5sKi;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=17kXIAHO;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.148, mailfrom: paul@pbarker.dev)
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id E82891D00112
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:34:06 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Sun, 06 Dec 2026 18:34:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600046;
	 x=1796686446; bh=F4bFZ8RguiRk4Sxx4hcs7ChVROHgtFl51cOuvSiLsKg=; b=
	g9we5sKiDXck20YkK8HTevHooisl9Q6bdfyGSQFpJMd1Mrgy42h9o/2EuCa3S7vw
	TJwOQcW/FNDFF3uOP6oZaSYwJX2+Nu0FGqVlsMHhR0oIir+4kbnO5bGAjEm5G20A
	UzEUS2X9yNwI9miDo21d5GhnNkz5n2PWp0btUU1mX8sWUp7Cnv024/wTbTmSF7Pt
	ghVv2XAdHpHhGT1zDv2nozDZtjbhLJEG5zAtBpNnBjr9dcA6L8j4H5JF0CW11+Ku
	spdLipRctTqLdYaYNsKmJynxf7UuOuINR6VyoV0KpNnfSwOvy6fTUD35VaYu3/J6
	wpp7VKlK4z1bqucZyNax6g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600046; x=
	1796686446; bh=F4bFZ8RguiRk4Sxx4hcs7ChVROHgtFl51cOuvSiLsKg=; b=1
	7kXIAHOmt82JxO40vhvpBEAHuBynKFreclFH0Zw9sphvWArdR8vG2N8wScGRr9Ii
	lOGSF+S7pbcYGsIteqe+RhC4cXobCOdzBCsvwnS/rZjL4Tn9rLU5p8tlzt9me5vt
	bIaxt2vXrpWn3UQ+zsamDzc/ja9jgKCVDkI8JK8lKokzvA+DonFEzPphsrQQKvOG
	0Kl/9us89TJd+Fz5nLXVTNKo+yUzOgCHT42+FHAY5ncxm6w0ykz6NXv/EqAZZrt3
	rbIg6SCvHa1m6oUhuSHb4thdcInnbPH8CfAfQk0xvzvDp2OhmxtwqCVcQvONFjOs
	gFBBXS+xgd9HbCvfgziXw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600046; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:Q7Eo0tXQL3LhD3yoUKz6SMZMQuVZLyrZTYaESuZv/uzYb8/
	6yAdbf6OAHEqbWVcYMkNBDQxA1g6tnhDAN1szUcIG5x7g5wx7okhNwwbGvXKSToS
	Zze1fvLvv9sLVg3EpdXTVzYvnPudRpw0Q/BCybB4TW+MycqIINJ2jsp5ljMev94J
	ZI7BoldVgQ4G5KXFCt5//QJcGRKk99fk+Eja1gTB/2REwqCohAFjJR99lQlGzYSd
	O7BT5u5DfQR1owT/UNkZJmbMU/rxCNa45UkdWe859IDEATqiOlgUIisyvwHBB3M5
	/xca0X1JNL8O2jLNA1he3nD8djxUEc/4arcCVBQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:udig5KGEGGMgYt8qoa2REDSIwOQa2FkdzVfIbWkM18Q=:wPhVx3iWl88/obWAYxJtrAxy27bpeVH7sraTeo89rBg=;
X-ME-Sender: <xms:7vAVa8n2j3-njRQu5U9s2oXdobzHGYSCi0ZVn-R81EJaJrfXv5tkOA>
    <xme:7vAVax1J5E_LW00l4_Jg6ZOoQp8D-EOL7lSZjAnQ1Clx0qulz2wSZDXWi5e42qiCf
    9vwE8knl2wxOOMsCGHDPrghz9r_itGrRw_R_3bHTax1jimiF0x9iOZhfg>
X-ME-Received: <xmr:7vAVa4Ql6N7QBuS5NhEbMfHXWfnaQf4JTF-RhrUkWSrKRyO5GNMOWFsQ7gATQ4n3usDJtS_EGo_fOfI0I-GZ-nTCL-SsPsHqNlwkCocI>
X-ME-Proxy-Cause: dmFkZTE5WMZZyawkqv07ckOROeL6l5FtRQLUudqNCXRrMZlaSRAIsG/p+Jk8jbQC5wYOyr
    Yv0w8Ikx+11ZEExo+gQHk5GeX+/yb2E4a/G5R8tkfXBmxVRPOLl4vhsqPM8iKYhZFcbdk3
    SqoPo3pg0tzIKc+XOARdjNPcc1vZUDO5dduUcPMDbKFJPKhRuD5McxQ2V9duScoaJJfqaJ
    dv56gVlTpcFN81EHypWF1GG5zpZYIbCFnBWRNPQpEVYS+dCcpZlayKJm2k0cD4cXLkWtwC
    GVnPYpDYg3AD/RECTV9qcERA2YsTNZtl6d69t8qB7pUtMeUfn1OpEax1UHCxN3V9uZNxXK
    +vBLwXeLl5rUMUI7t5zidUSF6+Fhck3WbPqsYV3hIX3b4ivwJ7qHl7HWCVMZvC/+/6fcqD
    xke51RMr0tRLAGzqDZe9asamuEVf6Vn9Bv6+UmF6BkQqDM6dWRFiTSmgX7IKfPX5ooS4qP
    rVnNhTCjNjfo/P3XIkwMGP9oItD7S1SFusS3xBHUU9e/LfVg5Y3WFhJhx9WdpO6o097F2c
    uCOgJFd3BpnPFnvBC3v1RIwKjeKW9ccN5kj9b0acmBpZXUlkdr0xK6Z21Lsd5kzA9JPu5W
    7xoIKzPit28ol4MzOL6rS58SbP9e4MQfOU2PxVrK493amONMXMCzfKE1opzQ
X-ME-Proxy: <xmx:7vAVazvaFrC_T6zVLRwRy-dgYBGzq817HLc8IQ--PeJz42vF_bu5Iw>
    <xmx:7vAVa9Zq9sNQg2FNXNnc7gv3R-p7wVRE_cqkD6qY9OdFv8_sxA7rhQ>
    <xmx:7vAVa4usx4KyL9mblLBgOS8wzT8Rz00qov-aqE20W91pDibNERLdAA>
    <xmx:7vAVa_ELwomWF3NmXpJdSlpFr9vDsM8_wfIKN4aQBz4loPjrr_iv8A>
    <xmx:7vAVayLWuORtb5OwhkpWo5L62FjQAor5DwEHs28oxcT-4z3qmB9K__uq>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:34:06 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:47 +0000
Subject: [PATCH 13/15] libssh2: fix Upstream-Status URL in
 CVE-2026-66034.patch
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-patch-fixes-v1-13-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600031; l=1163;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=wPhVx3iWl88/obWAYxJtrAxy27bpeVH7sraTeo89rBg=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAgFQmhPpNm2aD7bTCFf/4rcvz9rLmV5qoj4wQtLWD/SrUAAAAhAJlwB9X5Khu0Xb
 8+ALsgvRnwW6r6M1+Ks0rARM50ZQ+H
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252156

The cited commit hash had one wrong digit, so the link pointed to a
commit that does not exist. Use the hash of the upstream fix,
a13bb6c773f0, as given in the CVE record.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch b/meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch
index 906356baf282..fc218e9296a0 100644
--- a/meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch
+++ b/meta/recipes-support/libssh2/libssh2/CVE-2026-66034.patch
@@ -14,7 +14,7 @@ Backport adaptations:
   1.11.1. Replace with the equivalent _libssh2_error() call.
 
 CVE: CVE-2026-66034
-Upstream-Status: Backport [https://github.com/libssh2/libssh2/commit/a13bb6c773f0d55ad1628cede57e99804cd898d9]
+Upstream-Status: Backport [https://github.com/libssh2/libssh2/commit/a13bb6c773f0d55ad1628cede57e99803cd898d9]
 Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
 ---
  src/publickey.c | 7 +++++++

-- 
2.56.1

