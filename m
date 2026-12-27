Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10816.1798366208237741964
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 02:10:08 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=sRx4t4l6;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798366204; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ZbKMzB5vSrNpsAHJnDnujcSKf0hcWg9Vso1Qkx8eAqSvI/z3+xKL2zF6XfPBoa2ycv1zUrG0MM+qiCfaKOp4fnwnkz/eQLw0sTvxsoqzEHiFIFl/qrkcy/Y2SBnI92I0OBRN5WtiYKY9a/m7lbvlOcQnfc+ZRafcBarX58bmWFM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798366204; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=S6PtzOzeLri6xk1C6NnhV3r+WMoAxEFP7B57Rcm+2Wo=; 
	b=BVK0D70N+Vxf+VlmHw5kumhufiI2bhU4Aeh/wENh6zAjijB6X+kRYLdV8HSGUXhE82qT7K/TSqadjwhPkA224JEdtgAUinko0gQus9qGVGjehe5cXB8wfEsQ75cj+WD9d92urlrCt0ZTplQQOLGfSJDaKiZxG2n1+I6u/zuLRB8=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=sRx4t4l6+vcbOvgasvXnU8z2D/VI0jUTxpZhrJuQnIFIpA7xFuekT2iggKhGtZRF3FIYhRmSbmJZn7PPUkWRqvqaHJ4JNCetpKR0jnWX0Z9PK3VpHVfivpRwinLTlIUyZKg0PGhmUkGEkfb74Z5S2f+fdOFdLj4dvOYWEd/KLvU=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=S6PtzOzeLri6xk1C6NnhV3r+WMoAxEFP7B57Rcm+2Wo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 179836620266071.425608487207;
	Sun, 27 Dec 2026 15:40:02 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH v2 4/9] vulkan-tools: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 15:39:42 +0530
Message-ID: <20261227100954.22351-5-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100954.22351-1-saini.naveen@zohomail.in>
References: <20261227100954.22351-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 10:10:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253715
Content-Type: text/plain; charset="utf-8"

Changelog:
3013c784 vulkaninfo: Remove usage of portability subset & enumeration extensions
ebe47abc build: Update to header 1.4.370
3306a4e1 ci: Ensure cache step can find the deps
efbd1b37 ci: Remove adding ccache to path on macos
c97f4117 build: Reference correct folder in local CI
0396ba99 ci: Remove redundant comments
97b648e8 ci: Add deps caching to mingw
be01713d cube: Bundle prebuilt macOS drivers and update portability handling
a3993147 ci: Windows to use Ninja Multi-Config generator
e442b40f build: Use multi-config generators with update_deps
a702652e ci: Enable caching in github actions
97cf7bb0 ci: Remove workaround for ASAN
5d58eec8 ci: Format cmake commands in tools.yml
31b21648 build: Download MoltenVK instead of building
1b1fe1c9 build: Update update_deps.py with improvements
0b0cd1e6 vulkaninfo: Write empty arrays instead of "NULL" in the JSON outputs
01d98ef3 vulkaninfo: Fix crash in xlib when display isn't set
ee30731f vulkaninfo: Format with clang-format-22
f719da26 Add desktop file and icon for vkcubepp as well
cb8b7bf2 Add .desktop file for vkcube
8162e26e (tag: v1.4.369) build: Update to header 1.4.369
3ef588a7 ci: Run codegen with clang-format-22
c44fb5ad ci: Update to newer ubuntu CI runners
1d3fbab1 (tag: v1.4.368) build: Update to header 1.4.368
bfac990e (tag: v1.4.367) build: Update to header 1.4.367
c38e7c39 (tag: v1.4.366) build: Update to header 1.4.366
a967170a cube: roundtrip to ensure all globals are processed
253565dc vulkaninfo: Host Memory Types enumeration
ff0f9145 vulkaninfo: no-date argument to omit json date field
c213647e cube: Recreate suboptimal swapchains
feb84398 cube: Catch when a surfaces currentExtent is 0,0
f13d435d (tag: v1.4.365) build: Update to header v1.4.365
e66cf3b6 vulkaninfo: Error when multiple output formats are given
69ca4d4b (tag: v1.4.364) build: Update to header v1.4.364

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 .../{vulkan-tools_1.4.363.0.bb => vulkan-tools_1.4.370.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-tools_1.4.363.0.bb => vulkan-tools_1.4.370.0.bb} (96%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-tools_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb
similarity index 96%
rename from meta/recipes-graphics/vulkan/vulkan-tools_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb
index b987c1af7f..b1043fadbd 100644
--- a/meta/recipes-graphics/vulkan/vulkan-tools_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb
@@ -7,7 +7,7 @@ SECTION = "libs"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3b83ef96387f14655fc854ddc3c6bd57"
 SRC_URI = "git://github.com/KhronosGroup/Vulkan-Tools.git;branch=main;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "6fe2055cf2fa921d52a4c6a31528cfc279a6977f"
+SRCREV = "3013c784b9227d953e405510c176fe6145c01da4"
 
 inherit cmake features_check pkgconfig
 ANY_OF_DISTRO_FEATURES = "x11 wayland"
-- 
2.43.0

