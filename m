Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.52041.1797866413270351655
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 07:20:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kmeURH9l;
 spf=pass (domain: gmail.com, ip: 209.85.221.46, mailfrom: guifecha@gmail.com)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso854414f8f.3
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 07:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797866411; x=1798471211; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EO7eSRciEAjvJc3Dcv5/OsGWl9jO9qdlGnIrYOCYTzM=;
        b=kmeURH9l4Q/011valQPwXsgUnf/DBhjpkrbs4hG2S+pm7uPw9QQteMpgHT5fVVwPbr
         SlpRA42MLp4pyvDs5+ZjmsaWuRpoST5iO4VQDzD4KlH8DXP3ELpUoaPj243B/NhCz6jK
         zNVFsMmjRFCYVA7RsSX3xDU849Nmi/MsCIoj9dOjKqVx43jS3N1EOs4Xnawkwn6ds7Um
         /asB+JHXxVvOBe1r1Ye/vw1saoaldmG5oPRByOTlJpJG5MqfNYY13+MhiIDJAU8gT+3W
         5yY2nK1O15z5E8skishRdeljkrMR8MJXJI8n8KI+jWyZ7Ix8h2Ch0m5P4DOsyT2vo+ft
         fUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866412; x=1798471212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EO7eSRciEAjvJc3Dcv5/OsGWl9jO9qdlGnIrYOCYTzM=;
        b=B0o4Qh82S1hwFFwJO58Huni6qMaB1eNbYpEAPsxoFbADU6Y/8nfeiLOEPaDZ9a9Geq
         hVcop51Gv6ORyRqGCksgkjAKpLIw4JU/KQ23XGZWQmlSPYibFFt6dQhCZIJlMWU6N4hS
         Mj0HVFL/qWlD8IPpdlpMEshrYhjNp5FDE23tOnsAdvxZ8TeT9hzHMH80pZVLCkzSxDTs
         CzyLeBZADAiHbYbtWI/UwWD6BSCwQty4ZYcF9ZIbyduYUt0UuBoYIoCUyPE4Ci2FgfPg
         JA7uGrckCZvriiHkaVHIQcB9a9NXFmURCithu9DszWreZR7kOG3+ApZsGODSaI0IGiex
         F77A==
X-Gm-Message-State: AB4q+uFhrHCsKDsLhvzHPuSy1U2mr7/S2u7BKe0WvKnSO/Wir7TxAEKV
	EhROkJ+OoDKnmNPsycwEGgxACaYivEIocCYmCb8T5wbsfV82cG/8b6eNWw9dGQ==
X-Gm-Gg: AZFdTZcnVtzNl9BkXRDI5mnUst1HdPeAB0/BEfKcPC7KN8g9HVS+vcOyKmPfW8AqqgM
	Fkm1i/Tbmh1nM4xWnK6W6cOOPi9pBhnoMy8nSiKzybn3k/kr2RfCgLpAanuAVx1AILf5sV0gnrz
	lmrO/aGqOBpc841404K6h/8F6Ih06p1MRHuTj+MnIYst1tANASMcc2WeTS0B0rUmx2dagMTtnA6
	3aZ9DG3+vGpdpD8FikIcr50fBsKraJQOOIko+7dEP1CLBW3bOyv766WIUk6HhRYimCzh/q3VJ2I
	IyIXQFt56Zm69s3OaAh7nZCMpNWKRKbn50+ScLC5NgYRVYsiN65VdOhR0BFwtiKV61gR8BOrEc6
	fCzf7CvTujLnxICLc7BXBWcjr9/90P4MiDiWvCJ2E9dAUIKM9RCShM0qbGIVIw027IUoDrYs95n
	yVnjnvcCpuuSuwdUx3c/ZUXAF8CNncfsvWVamiNVvTjaKmwYPfogqFgrokNYMsyq0rNGN/3wYC6
	Ok0I9F3HWAXHeZogSE15diH4uBcQ5jAR1ILFBhK8uP4l+F8eT81xBxZJGvy11KXKstcaphfGy5a
	96aiTh+bRy9Z+H7blM5PVydN96czhYG2HgPc0W8FpYYbgUg5EmstLSVnSnUyCjStVmVRmBqzwOm
	sggMWOniwSbiJhT3j4b1Xopx/iV8ShAA=
X-Received: by 2002:a05:6000:2482:b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4eef7b76ee7mr9859228f8f.55.1797866410628;
        Mon, 21 Dec 2026 07:20:10 -0800 (PST)
Return-Path: <guifecha@gmail.com>
Received: from ctw-bre-004.bmw.criticaltechworks.com ([213.205.68.220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm12324201f8f.0.2026.12.21.07.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:20:10 -0800 (PST)
From: guilhermegssantos <guifecha@gmail.com>
X-Google-Original-From: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
To: openembedded-core@lists.openembedded.org
Cc: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
Subject: [PATCH 0/2] Report duplicate crates in SRC_URI
Date: Mon, 21 Dec 2026 15:20:03 +0000
Message-ID: <20261221152005.1011666-1-guilherme.gs.santos@ctw.bmwgroup.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 15:20:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253483
Content-Type: text/plain; charset="utf-8"

Patch 1 adds a QA check for a crate (name, version) listed more than
once in SRC_URI. Patch 2 fixes do_update_crates, which generated such
duplicates when a recipe has several Cargo.lock files.

meta-openembedded's uutils-coreutils is affected: its crates.inc needs
regenerating, sent separately to openembedded-devel.

Alexandre Marques (1):
  insane: report crates listed more than once in SRC_URI

guilhermegssantos (1):
  classes/cargo-update-recipe-crates: list each crate only once

 meta/classes-global/insane.bbclass            | 19 ++++++++++++++
 .../cargo-update-recipe-crates.bbclass        | 11 ++++++--
 meta/lib/oeqa/selftest/cases/buildoptions.py  | 26 +++++++++++++++++++
 3 files changed, 54 insertions(+), 2 deletions(-)

-- 
2.43.0

