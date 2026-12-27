Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10760.1798366208242189829
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 02:10:09 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=F5NFG0bP;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798366202; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=GrXxfO/Oh8UdvlfwzuhAeRxS1u1XUz5NZ4hdul+XAyUzqBzNtirlf4PHj21b9ymyuK0K7ILnzS+c6tvdWW9KYpGiQR3RZ9it4dSkF6Ob702K/BXm1t7tz9EVqRp2tM7+bfWZhjwomRQd15Qq+2pICJuvs/62EMHU+bsVF/y568M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798366202; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=DQkBjuffSuRrx0oLFNpemzhTwSqlW3xYBy/Fv/ODQoc=; 
	b=Q9sECbemNNwsOvd6bDyBvtFg3FsYWpHxhJTZy2UomWDQkc4gAscyXAaEeTUL6ZM+BB+xxROKz1RkscOfIaw+68RZLj7yhrZivBtWObaKI+yZEvj5sGPs6R7vb6Hf1j8NAlj9YYxO4ia/Mo7dCzHkWGj/1ZOHuRtsiMNv5+OJP3A=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=F5NFG0bP0g0FHM0TLstCxPFH6I+gJrN6nk73BsbiciNvtL+Q1tGnbCdAeIo0PrQG+7+wO2SrbY5hpXxhakWRXtVBB+krZuiz3LR9Shp9+8qcfEXy+rUvtyJV0MDFH8H48V2xy/7YN1neOLYThGe1VbvP2P99dGQqN50+9KRS5iQ=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=DQkBjuffSuRrx0oLFNpemzhTwSqlW3xYBy/Fv/ODQoc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798366200551404.5997403134454;
	Sun, 27 Dec 2026 15:40:00 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH v2 0/9] uprage vulkan recipes to 1.4.370.0
Date: Sun, 27 Dec 2026 15:39:38 +0530
Message-ID: <20261227100954.22351-1-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 10:10:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253716
Content-Type: text/plain; charset="utf-8"

v2: fix commit messages

Naveen Saini (9):
  vulkan-headers: upgrade 1.4.363.0 -> 1.4.370.0
  vulkan-loader: upgrade 1.4.363.0 -> 1.4.370.0
  vulkan-volk: upgrade 1.4.363.0 -> 1.4.370.0
  vulkan-tools: upgrade 1.4.363.0 -> 1.4.370.0
  vulkan-utility-libraries: upgrade 1.4.363.0 -> 1.4.370.0
  spirv-headers: upgrade 1.4.363.0 -> 1.4.370.0
  spirv-tools: upgrade 1.4.363.0 -> 1.4.370.0
  vulkan-validation-layers: upgrade 1.4.363.1 -> 1.4.370.0
  glslang: upgrade 1.4.363.0 -> 1.4.370.0

 .../{glslang_1.4.363.0.bb => glslang_1.4.370.0.bb}        | 2 +-
 ...rv-headers_1.4.363.0.bb => spirv-headers_1.4.370.0.bb} | 2 +-
 ...{spirv-tools_1.4.363.0.bb => spirv-tools_1.4.370.0.bb} | 8 ++++----
 ...n-headers_1.4.363.0.bb => vulkan-headers_1.4.370.0.bb} | 2 +-
 ...kan-loader_1.4.363.0.bb => vulkan-loader_1.4.370.0.bb} | 2 +-
 ...ulkan-tools_1.4.363.0.bb => vulkan-tools_1.4.370.0.bb} | 2 +-
 ...1.4.363.0.bb => vulkan-utility-libraries_1.4.370.0.bb} | 5 ++++-
 ...1.4.363.1.bb => vulkan-validation-layers_1.4.370.0.bb} | 6 +++---
 ...{vulkan-volk_1.4.363.0.bb => vulkan-volk_1.4.370.0.bb} | 2 +-
 9 files changed, 17 insertions(+), 14 deletions(-)
 rename meta/recipes-graphics/glslang/{glslang_1.4.363.0.bb => glslang_1.4.370.0.bb} (96%)
 rename meta/recipes-graphics/spir/{spirv-headers_1.4.363.0.bb => spirv-headers_1.4.370.0.bb} (93%)
 rename meta/recipes-graphics/spir/{spirv-tools_1.4.363.0.bb => spirv-tools_1.4.370.0.bb} (87%)
 rename meta/recipes-graphics/vulkan/{vulkan-headers_1.4.363.0.bb => vulkan-headers_1.4.370.0.bb} (95%)
 rename meta/recipes-graphics/vulkan/{vulkan-loader_1.4.363.0.bb => vulkan-loader_1.4.370.0.bb} (97%)
 rename meta/recipes-graphics/vulkan/{vulkan-tools_1.4.363.0.bb => vulkan-tools_1.4.370.0.bb} (96%)
 rename meta/recipes-graphics/vulkan/{vulkan-utility-libraries_1.4.363.0.bb => vulkan-utility-libraries_1.4.370.0.bb} (89%)
 rename meta/recipes-graphics/vulkan/{vulkan-validation-layers_1.4.363.1.bb => vulkan-validation-layers_1.4.370.0.bb} (91%)
 rename meta/recipes-graphics/vulkan/{vulkan-volk_1.4.363.0.bb => vulkan-volk_1.4.370.0.bb} (95%)

-- 
2.43.0

