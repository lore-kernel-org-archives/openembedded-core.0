Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5729.1796600050304319728
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:34:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=o9vfIddx;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=k3y2y6Q5;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.148, mailfrom: paul@pbarker.dev)
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id B9EB11D00112
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:34:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Sun, 06 Dec 2026 18:34:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600049;
	 x=1796686449; bh=f657Kp4O42Io14BVUW4YekPbPqkLLFtTFbRTPb1YKg0=; b=
	o9vfIddxNF9/bFRvgD+Y44l28nj+T5U7sfeGH5d/GugD/6tHbWJ99KhwCtic+GoX
	dsiD+6sVeoQaciWGjGSKVvZc7zxHDzU5OEZPbkBCclDSld1byZfpeIJEW5DE8Gr1
	FckK2WRDGrykt0aCJA24j8nUWVQjG6Q7OB68C8z4No7AhxL/qP277I0EnB9P5Wiu
	OItsmEPyN4VSd2x6AU/CYdHHEEtBzHBPSunAf6FNH8dvjQNStiby47An83W9WRi1
	KO++8vrYTIUC+wVIcetONKfHR9rZeLVJXat7nO+gPZW6/bZAHmxEG2ZSYMk1UOMQ
	9krhr6dva5ho1VE5Mwcg4g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600049; x=
	1796686449; bh=f657Kp4O42Io14BVUW4YekPbPqkLLFtTFbRTPb1YKg0=; b=k
	3y2y6Q5j/6/KMd7DLAFDqs3Qm3wYI0CM100sBEvRuJE1MOaf6nxUpesu3eWnnSOG
	S/0LMwrqmoCdLlD2+NremtIICYf+v6Hgj5wSq0ejG/AUp6ONbcmFxmFY9mK89dRR
	X3xfi74dPhTt3VmZGMwuqGdD2Opv7wu1AlhXxF6+mVk65nR1PtPCKDefgj3nbcuY
	oLUiRsNVn6PXbKe0Lavyx9PRK665M0o6ced3mVXcycYk/kKKA7pP3jVJCJShypb6
	7ZbI3jxCRx3SmXtQ/I6ZLIwSfqH+cMaQrXD1i8BzCHhv8fl7F7qYwgrZ7I7DOSpB
	ckgUAD6KQvhlncq8ih7DQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600049; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:ieHZk9qltbXupTjwJaKmLX5LZxO/LMLzQFzv+hLrudqddKl
	fGColty8w+6pzcY++lfP9sjlyXpj2U6JVCuGISgVw7bb745pQNhTDDK1QAk7x/dw
	6sXHyLcRNNO6Pyot8sOHZnrHkaoqFOLoDMlzdyswFhYOwTvSGBfey8yjcLRyL5kS
	x9Ol+NA2c87ncXlGja/kyMISVEOkL6RtEASRB1z02z5xyykYswei5jircmdVbXB4
	QSGpWzcW8XZW711JI9FB9RIIAFr+mr23ng3Vb1ViS3E/blOWvUD5ZpJh7neErHFS
	XbT8lBRnJdDTCXyJNi69xVpukVIOeclsG5li9gg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:3TH9HDQue34uRNvm74Ka91hhU27WD3yLSCoyAC45C4s=:pVDYblfUea/X2VVD2+KCoPWgNXbvrk97sVCEDf3mxV0=;
X-ME-Sender: <xms:8fAVazwvZfREMmVWevyCzka-6nBCavi-ez4dhJGVUOg552_kFtXKRQ>
    <xme:8fAVaxSkaGOhCOLNUiv1jqxbv2rndtNk0nVbZ3qnoi1AWn2rsfcqwTKJgNsvVcI9d
    T6l6Y6KMnossNcWPdApa7DIlG9gGq7MAIzYnhdI5SL17RMwkqbLgmU>
X-ME-Received: <xmr:8fAVa6_KsCVFkvETQ00Yqb0M1s0K4YeFF015D5FWhpM5SrYlObsInsIkIz2Ca_L2QnHE3d7fnQHMuM5ttvGpvC6nUrONepA_Ccz0GCzQ>
X-ME-Proxy-Cause: dmFkZTFRcOrLJnkEm3yzasxy4rO85FncnTFH7228U3Ndh1RRpr6LNUVeFTogyhEuMjjzVp
    IF7UIRyI7NpCd1eH0dZwg+lFR2yFKT3uYSY7+dbYW39XCBG4afAtYAP45R7uAMD/7psOii
    yJFJPOypveF9EYAXf2vlBI6iKwSJq5Y2IeYJfYVVE5bW9xs3ipne6TXq5Q0rlHwDx/fPFK
    EIH5Z4MPsy4R1C3g8WqLvhnFleT1V5KFUuX1Ig82IuNBmbYqspGWvZ/6PKAUMuq7xwYYnJ
    IIMEBDaf5t+Y57CJl42E6EKXn/rl0ki0phEFjmazkLopZZNcPMoEZHfDdYFjeK4pT7/PaG
    vEP4XKOOMD27MV6J44QLPdNdAdSXngyB0Uetj+eVvD+pg8r3ycv7xjMonTYIAVD3WAF549
    jUQBZ8FgzwP59TtVXp+UxUB1CE5hCDrR1F3HrL9gcDANWLujNoR4sUl0BNNMsygNGJQCUV
    ME0bx5AIUi6S02i3BNTd8wndwPajEt/nthVw1pcYfusotlSBCiO3De5eR+ZmLmCgF1WqCA
    DE7pSTb+SU5TWYWpC83YHRDIvySpoiLRTa+QB2u+IVSGTh/nKeD0KT/T1y3VGfxn2g4+63
    eVOyeFm0lHFL09QdtKCFvALle+AoTeMvt+RRl+DNJAfK4mI0R/8q3+v7ojEQ
X-ME-Proxy: <xmx:8fAVa4rPjaV37EjgY6H-C40nLBYKLlb7Fo18CMVdk0GefsUvGaAfkA>
    <xmx:8fAVa3nX1c7cyllcKlt6DkGaLjo18y2Gg9tm6YdO02gPJqzL-7oNLQ>
    <xmx:8fAVa_Jfx18NIUiBxCaTV5Z151It6bSPTx3xaQpMr1r_zWSM3Sa4Qw>
    <xmx:8fAVa8z4wxJv0ftXL_ciqG89mYYucYI-MO7CJXh0T9papSe-XN08kQ>
    <xmx:8fAVa0VQsgQhAjxoYm0oeaAINo61j4CCnBtdSqA6kYN2n6SaF_ZlErzj>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:34:08 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:49 +0000
Subject: [PATCH 15/15] xdg-utils: mark CVE-2020-27748 as fixed by
 CVE-2022-4055.patch
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-patch-fixes-v1-15-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600031; l=1785;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=pVDYblfUea/X2VVD2+KCoPWgNXbvrk97sVCEDf3mxV0=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAhAPZFKdBqjKK5rxKJQuUH53tmmKx1YYcBvu18+5r9JsGXAAAAIEYUwe5nIlqjOh
 rjXZsWWh/sWy/+qJAfBHWm+liBBb1I
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252158

Commit 18ee098dcd8f ("xdg-utils: clean up email/attachment patches")
dropped the patch for CVE-2020-27748. However, CVE-2022-4055.patch
removes the run_thunderbird() function that contained the code
vulnerable to CVE-2020-27748, so it also fixes that CVE.

Upstream have since gone in a different direction - we could backport 6
patches to address both CVEs in the way upstream does, but that's just
churn for little benefit at this point. xdg-utils 1.3.0-rc1 is already
out, so hopefully we'll have a 1.3.0 release we can upgrade to soon
anyway.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/recipes-extended/xdg-utils/xdg-utils/CVE-2022-4055.patch | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-extended/xdg-utils/xdg-utils/CVE-2022-4055.patch b/meta/recipes-extended/xdg-utils/xdg-utils/CVE-2022-4055.patch
index 6adce1fa40b3..104a86c1e351 100644
--- a/meta/recipes-extended/xdg-utils/xdg-utils/CVE-2022-4055.patch
+++ b/meta/recipes-extended/xdg-utils/xdg-utils/CVE-2022-4055.patch
@@ -10,11 +10,14 @@ thunderbird -compose to='test@example.com,',subject=Test,attachment=~/.thunderbi
 
 with working attachment and message. (And, yes, ~ expands to the home directory.)
 
+This also fixes CVE-2020-27748, as the removed run_thunderbird() is what
+turned attach= in a mailto URI into a Thunderbird attachment.
+
 Upstream-Status: Submitted [https://gitlab.freedesktop.org/xdg/xdg-utils/-/issues/205]
 
 Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
 
-CVE: CVE-2022-4055
+CVE: CVE-2022-4055 CVE-2020-27748
 ---
  scripts/xdg-email.in | 89 --------------------------------------------
  1 file changed, 89 deletions(-)

-- 
2.56.1

