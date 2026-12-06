Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5718.1796600033376475048
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:33:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=JI56Xktc;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=VNdAT/st;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.157, mailfrom: paul@pbarker.dev)
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C71347A0146
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:33:52 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Sun, 06 Dec 2026 18:33:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm2; t=1796600032; x=1796686432; bh=Mu
	jGbnMJjlxWXQaEIo0W6C8mHoEUoBiNwBXxEd9BLU4=; b=JI56XktcmWtIFpF53J
	ENs+z1kinZG8OJNJlC6YBDRfatKzrQuMCplPKc4t6CUmKFMGepgPfUMKSsVYxX38
	7KHHKqK09bZ8mjEar35Vyn10+O53HR8pjUr91a91u2kUpK3NApnMIgH7ukHP8pEe
	Xh+hn37le9zueJPOkvlGJ1BZYLuxyWIcogssN948SajGWgrVV77bm7seSkVA8aNz
	D+KofpYv69kDHhSl3szj5GAiCEK8+t+uOZB4dM3NOfElRZNK+GwX+Ly3W/uciUeE
	hCaFAOiWUrDXoMNpOasjoFl94yN0ulrNNfGxnelvTQlbPtsmzuENzMpWETgm91EZ
	ueOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796600032; x=1796686432; bh=MujGbnMJjlxWXQaEIo0W6C8mHoEU
	oBiNwBXxEd9BLU4=; b=VNdAT/stnjEBIPNe69WOjPOR5BC9A+8UPNjwckgHNbxX
	2U+AEOe7LVTZyE3e9nj82HJ5hlv6VeFmxCIM+hWJV2jZiXJQ6kAgCn4aqQnOzexO
	PUfiArRSjmFZZ+Iyoz6mN1FE3DyjGK77kB28fZvDEVS+P4Wq7ey4ceNmOgYQFQXF
	7V3lXrcYs0UMS+36TQcVJP0P/fMgpHyGaVMi7gAfOd3Hbyb90kddEHV+FIZHJ3R3
	SZX5M3zv+oiZcnqdUgfu5dUUdGPSbtWbF/sagvSJTwN8xCGMXdxm7UslM/6PvcVm
	hfFhG3yCF8m/E0xQtv3RffUmaeP7EmUFX2UfsddpAA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600032; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:MgDBfLbj1hLG7/cUNDyC4+QviQ9sycyrKORK9t4Uprt3FO/
	TRyC4cPOx5XDURdQDUmLTbtkiOd0QCwrrUrGF7+P1HdPcn88B4rGmpN7KRZcsZSz
	UMwhJPHdDgEc+L69M5pZ9uuWbmz9azUKmipLBJP2Jn8fE7OQ1G4cArnIaSKf6xUK
	w5gHJOP+af1csM/9cAtDNPAJ5SVJw4i4cTeJZ2dU2s4RbnQgJIgo9+6PKD6/zdY4
	JolEAeXZ+ONdx8DY7I8+CywQv9tXG7jC3NCMN7Pm453PduLjrQf8AS5ZZtvuIPSX
	mLoT8NR/j/7AeIdkK1uIP/BjHYnWLmj9PT9u/+w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:0Ah3X78tDqBycvvhtAaU2/l4stvGT1DFrBU/md//zto=:1SKnhVBAZNNzTGOKnGPFVKm0Y5WzyZK6MQybq6Jy2sM=;
X-ME-Sender: <xms:4PAVa6Mds-LT_6jl_B6YlGSedgeYCt6IN6CD1XJx6hoX-kvla1MgzQ>
    <xme:4PAVa--vu_dvzmEevYwYSjd4wY3SUP8Vspg-b9bGJwQWMl_E-FNReeFFKfbLMOvHk
    1fhwdcmWLNpmCco1ed3NzqcuoJ9zs4R122towvK8zrsyqdE1Ik-fD8Z>
X-ME-Received: <xmr:4PAVa-6Yl8FUgcsLaLlBset-ts0nFvUBMQ-980Is499oJLcM7e_zNvkKmBroC91ydvsTw6pH1Z50FhdsZhawJAwwDT4oTtzOYaC_XZGS>
X-ME-Proxy-Cause: dmFkZTFjPc0Zx+kfhtJBf9v41piyL5q0I9lSvsNXZTG+DrZVf6fJssgvjYeMjWZVSGS++E
    JoUyf6RzCded5HPLQ52xEf0pvxPAZibBTLQUd/UTBtGyvfrvsXgFhr7OXp3NjmWJw8dhEh
    JnHcImBYDnqLyWXVQjHl44RxRym5iVz+WN7q019FdKk31dZcMzzclmkpax55foOcmlbEKP
    fxq6fX046jPDGLc+HiCOg/oT3GfoI3+pkehWkyUqtq1D0nMWl8txxmFMIBimnOVPTEBqOr
    GQUYfn+1mn+PsFTPmIH+ES9FxWIIPxnFC9MW7uJ5U4zFV/JNIw1zT1Cb0+ZJbfR+rhEmBT
    f4f71eVTYRnkNZ/JC1BkwkLE8/1jokD0Ul9M5zt1aTeojZASnfDb5PfffYVuKloGNYOsAM
    9BFFQ8T+aSaZ5FWZtG2/0euigcuq25OjQ8drlUjNmiyh/Krj8ZtzPnEA1h1lH76DgIlsuD
    /142VCAU83F/nswSQhyJJgCbsYWOy75Ouh7gIhnbiNoGpstzM+mwjUGLWRFB1Fbtx6OtbQ
    V6qyvM+gTihGDcZsKzft/DuykgyKdN86L9iJxmjyvicdFJxbUPBaBrWQysH19Ffc+7pczG
    vqMbvf6z5A2beGgh52cPeGYGUK2SBhMvsfVyUZCZMXA6QDpqlg20o/+0e9fQ
X-ME-Proxy: <xmx:4PAVa106NCgzeIwD90iHhpVSBS3-BJZJqZBsMYiDWhRcraLmnieuLw>
    <xmx:4PAVa1DlLmh3rtWTy2HLg1M_pPnRFTh_IED8fxpIjnxiVlGHUWiziw>
    <xmx:4PAVa31uVeEJCdhieS31A0F-OP1m4E3Qz0lwP7lR0CAfmZj4zX2APA>
    <xmx:4PAVa_sLdc8WSdOLfDbMx1BNgkFIUDEpie7NNhPtcfMM2lny9qUg_w>
    <xmx:4PAVa5wVsrWL5OWQzmLnP1d6oIeI7fMYyNSNHYQ6PF4HkkmV0dGagwGi>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:33:51 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Subject: [PATCH 00/15] Various fixes for issues found while reviewing CVE
 patches
Date: Sun, 06 Dec 2026 23:32:34 +0000
Message-Id: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJLwFWsC/yXMSw5AQBCE4atIr03CxGtcRSwYhbZAphGJuLvB8
 kvlr4sEjiFUBhc5HCy8zB5xGJAdm3mA4s6bdKSzWEeZWpvNjqrnE6JyGGOLIkk1DPlidfgGH1T
 1b9nbCXZ7L+i+H3B9iyZvAAAA
X-Change-ID: 20261206-patch-fixes-7e99c88452e9
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600028; l=5557;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=1SKnhVBAZNNzTGOKnGPFVKm0Y5WzyZK6MQybq6Jy2sM=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAgBgg2+5Ixt/k9HUZIkUW/MGFsSVgKfG0+pxaStR+Bsc8AAAAhAIRsTSbJBfTq65
 Q+TJ9s3h/8s9d4yqTlM+vzghlcZ7qs
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:33:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252143

I used Claude to review all current CVE patches carried in the OE-Core
master branch, excluding those for zip & unzip as we should be able to
remove those recipes soon. This turned up several issues which this
series addresses:

- libsndfile1: CVE-2026-37555 was not fixed. The patch we carried for it
  fixes an unrelated divide-by-zero in sds.c. Backport the real upstream
  fix for the ima_adpcm.c overflow.

- libsndfile1: CVE-2022-33065 was only partly fixed. Backport the four
  remaining upstream fixes for it.

- cpio and tar: backport upstream follow-ups that fix regressions caused
  by the CVE-2026-66484 and CVE-2026-5704 fixes. cpio was rewriting
  absolute symlink targets. tar failed to extract archives containing a
  hard link with a nonzero size, and silently skipped members following
  a directory with a nonzero size.

- binutils: fix a missing break in the poison system directories patch,
  introduced in the 2.41 refresh, which made --print-map-locals also
  disable the poison system directories check.

- cpio and tar: add missing ptest dependencies, without which the tests
  added by the CVE patches were skipped in ptest images.

- xdg-utils: mark CVE-2020-27748 as fixed by CVE-2022-4055.patch.

- libsndfile1: mark CVE-2022-33064 as disputed.

- libsndfile1: split cve-2022-33065.patch into one patch per upstream
  commit.

- busybox, cpio, libsndfile1, libssh2: fix Upstream-Status and CVE tags.

Testing:

- Patched upstream sources were built natively and their test suites
  run:
  - cpio and tar: the new upstream tests fail without the fixes and
    pass with them.
  - libsndfile1: under UBSan, a crafted IMA ADPCM WAV file triggers the
    CVE-2026-37555 overflow before the fix and is read correctly after
    it.
  - binutils: ld shows the --print-map-locals fall through before the
    fix and the correct behaviour after the fix.

- For qemux86-64 with nodistro, all touched recipes build successfully
  with no patch-fuzz or patch-status QA errors.

- generate_vex reports the expected status for every CVE the series
  touches.

- core-image-ptest-cpio and core-image-ptest-tar pass testimage. The
  cpio and tar tests added by the CVE patches run and pass.

- oe-selftest -r cve_check passes.

This is very much a "let's see what I can do by using the AI in anger"
series. The AI has been sternly corrected as needed and commit messages
have been largely re-worded by hand. Some examples of "Claudish"
probably do remain, but I think everything should be understandable by
actual humans now.

---
Paul Barker (15):
      busybox: fix Upstream-Status in CVE-2024-58251.patch
      binutils: fix fall-through in poison system directories patch
      cpio: fix CVE tag in CVE-2026-66486.patch
      cpio: fix symlink regression from CVE-2026-66484 fix
      cpio: add file to ptest RDEPENDS
      tar: fix archive compatibility regressions from CVE-2026-5704 fix
      tar: add coreutils and xz to ptest RDEPENDS
      libsndfile1: split cve-2022-33065.patch into one patch per commit
      libsndfile1: backport remaining fixes for CVE-2022-33065
      libsndfile1: backport the real fix for CVE-2026-37555
      libsndfile1: mark CVE-2022-33064 as disputed
      libsndfile1: add upstream URL to CVE-2024-50612.patch
      libssh2: fix Upstream-Status URL in CVE-2026-66034.patch
      libssh2: add CVE tag to CVE-2025-15661-1.patch
      xdg-utils: mark CVE-2020-27748 as fixed by CVE-2022-4055.patch

 .../busybox/busybox/CVE-2024-58251.patch           |   2 +-
 ...es-of-system-directories-when-cross-linki.patch |   7 +-
 meta/recipes-extended/cpio/cpio_2.15.bb            |   3 +-
 .../cpio/files/CVE-2026-66484-regression.patch     | 183 +++++
 .../cpio/files/CVE-2026-66486.patch                |   2 +-
 .../tar/tar/CVE-2026-5704-regression_p2.patch      | 165 +++++
 .../tar/tar/CVE-2026-5704-regression_p3.patch      |  89 +++
 meta/recipes-extended/tar/tar_1.35.bb              |   4 +-
 .../xdg-utils/xdg-utils/CVE-2022-4055.patch        |   5 +-
 ...vide-by-zero-in-sds_byterate-for-zero-fr.patch} |   1 -
 .../libsndfile/libsndfile1/CVE-2022-33065-01.patch |  42 ++
 .../libsndfile/libsndfile1/CVE-2022-33065-02.patch |  55 ++
 .../libsndfile/libsndfile1/CVE-2022-33065-03.patch |  31 +
 .../libsndfile/libsndfile1/CVE-2022-33065-04.patch |  57 ++
 .../libsndfile/libsndfile1/CVE-2022-33065-05.patch |  36 +
 .../libsndfile/libsndfile1/CVE-2022-33065-06.patch |  79 +++
 .../libsndfile/libsndfile1/CVE-2022-33065-07.patch |  45 ++
 .../libsndfile/libsndfile1/CVE-2022-33065-08.patch | 178 +++++
 .../libsndfile/libsndfile1/CVE-2022-33065-09.patch | 232 +++++++
 .../libsndfile/libsndfile1/CVE-2022-33065-10.patch |  36 +
 .../libsndfile/libsndfile1/CVE-2022-33065-11.patch |  32 +
 .../libsndfile/libsndfile1/CVE-2022-33065-12.patch |  37 ++
 .../libsndfile/libsndfile1/CVE-2022-33065-13.patch |  52 ++
 .../libsndfile/libsndfile1/CVE-2024-50612.patch    |   2 +-
 .../libsndfile/libsndfile1/CVE-2026-37555.patch    |  78 ++-
 .../libsndfile/libsndfile1/cve-2022-33065.patch    | 739 ---------------------
 .../libsndfile/libsndfile1_1.2.2.bb                |  16 +-
 .../libssh2/libssh2/CVE-2025-15661-1.patch         |   1 +
 .../libssh2/libssh2/CVE-2026-66034.patch           |   2 +-
 29 files changed, 1426 insertions(+), 785 deletions(-)
---
base-commit: 752f65ac2a0dace2466feed9e55b919f9addfc46
change-id: 20261206-patch-fixes-7e99c88452e9

Best regards,
--  
Paul Barker

