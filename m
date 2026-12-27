Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10763.1798366208398250792
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 02:10:08 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=FEMhXYlc;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798366202; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=TnhydFnrRFi66BGHALeTcFEO2T4BJqnwMNQrAKUNQikOgZd/rF9wAAN6dhfoYEfixrq4pvSUN6QsGP9xATHZ16Tk3Gk7AC1it+XWUbrC6Su0OJ+hBJRs3HUrmTXRrTabhscWNpyfHROxoS3TNViXHaMu7bLTnxEPn2NNofjnIbE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798366202; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=VMd4VQgzU7N0/syPKIZ7JqHs77VxJP0jrEUVQiUXzbw=; 
	b=CfrqlXdIjUcDXskbyhNVfE9HzHqZw1Q91jZxMX3ZlLfrHdrKxw5jxxZMqBMekKVTWytaZIqJ/BIRQNebD7h3d0MMymLBTnEQP4lPUxJG4P/lK3w4cnN4NB//Ff0+uAOQhTpsFLTUVN60W1wQ81y0VmNW4Zf34mnAtySXJyc7slA=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=FEMhXYlckCQ3xwMBKQ1h7V2f6uXkmQuJgw3GtWwXXyLZ/fG3uzYl9yztV+GncfbysDNsqQvLFiFf8ng60ckfM+3ScZb7MC8JM7CwWUEVDGVNIhGHzY3RLCD1fEIqxtguYPFaEKNKs2s0TQP6+TzpcJCH5glKmhb9FAP7p2ZySRQ=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=VMd4VQgzU7N0/syPKIZ7JqHs77VxJP0jrEUVQiUXzbw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 17983662016851005.1691092200119;
	Sun, 27 Dec 2026 15:40:01 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH v2 2/9] vulkan-loader: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 15:39:40 +0530
Message-ID: <20261227100954.22351-3-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100954.22351-1-saini.naveen@zohomail.in>
References: <20261227100954.22351-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 10:10:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253714
Content-Type: text/plain; charset="utf-8"

changelog:
664d67531 build: Update to header 1.4.370
726f0837b build: Update to header 1.4.369
850cfffb7 Better document layers creating dispatchable objects
0a55950de Workaround macOS Address Sanitizer regression
ecdc138b8 Codegen trampoline_get_proc_addr
e16c2af03 Update to macos-26 runners in actions CI
41fb81bcf Correct null handle checks in tests for 32 bit builds
a37ca4d6f check for live devices in unload_drivers_without_physical_devices
ecaede32f build(deps): bump github/codeql-action from 4.39.1 to 4.39.3
f61c41f6b (tag: v1.4.368) build: Update to header 1.4.368
385c80c6f Generate core trampolines
c27442db5 Fix gn CI build step
dc0519b95 Refactor dispatch validation into helper functions
667025e7a Move windows codepaths out of loader.c
f82038b31 Use loader_release_object_from_list in more places
acbc4dcfb Use wide character API's on windows
94e7173b4 Add realloc variants of wchar conversion funcs
73a1eef49 Remove internal functions from loader_windows.c
fa97a4c4d Add tests to exercise unicode handling
1058514f1 release reserved surface slot when allocate_icd_surface_struct fails
b419ff3a6 fix double free of reused group in EnumeratePhysicalDeviceGroups
9b9488a54 Update to clang-format-22
4050ca45e reject oversized JSON files in loader_read_entire_file
319f6ab27 skip dangling manifest entries in add_data_files instead of using cwd
aa6dee838 (tag: v1.4.367) Add VK_SEC_ubm_surface support
1e4845aaf Document when meta layers were removed
36e122a63 build: Update to header 1.4.367
15d99425a Fix ninja build on windows
dfe4acf7a Guard against zero size allocations
698de0e73 clear icd_tramp_list on error in EnumerateInstanceExtensionProperties
6766411fe build(deps): bump github/codeql-action from 4.39.0 to 4.39.1
3172c4859 initialise ext_count in linux_sort_physical_device_groups
ddcf945c4 check filters allocation in parse_id_filter_environment_var
3187e1e4d (tag: v1.4.366) build: Update to header 1.4.366
e4c9ccb77 Remove Meta-Layers - add Layer Manifest File Format Version 1.2.2
9f1b34495 clear icd debug list slot after destroying messenger or callback
f577eb309 Replace ilammy/msvc-dev-cmd with TheMrMilchmann/setup-msvc-dev
2e590e50d Update ccache action to fix deprecation notice
9cb1f1005 Remove alloca from codebase
6083462a4 Create vk_loader_platform.c to hold function definitions
470f90ee8 Add initializers and use correct syntax `= {0};`
066fda8c9 allocate debug messenger and report callback handles with pAllocator
6dc4f59df Remove uninitialized allocations & alloc functions
ca594d3ef skip driver manifests with non-string version fields
44b599a5c build(deps): bump github/codeql-action from 4.38.3 to 4.39.0
c8d5f028d skip already selected devices in settings device configuration matching
52fc9f97b skip non-manifest additional_drivers paths in settings file
e71128813 do not skip cleanup if verify_all_meta_layers fails in implicit scan
54eef8f7e Replace alloca in linux sorting logic
3aba6aeb8 Silence spurious clang-tidy warning
2adf5e772 Allow non-path env-vars to run with elevated privileges
4224768e1 Fix mingw CI run
77406fdfc restore device group pNext chain when vkCreateDevice fails
2d3e7b9ba take loader_lock in wsi_unwrap_icd_surface
a3fdec40f keep explicit null terminator checks in segment walk
d77a2a095 fix path list segment parsing in check_if_settings_path_exists
73cf5326e Remove locking in terminator_SubmitDebugUtilsMessageEXT
e38751a7c loader: guard debug messenger chain walk with loader_lock
156f78143 build(deps): bump github/codeql-action from 4.38.2 to 4.38.3
24f17bded Add DYNAMIC_LINK_MSVC_RUNTIME_LIBRARY build option
3bc5d3078 Document optional json manifest fields better
5443cbe64 Update cJSON implementation to latest
6b45d7628 Make device creation/destruction callbacks lock
22a50d795 Make GCC happy by checking dest is not null for snprintf
1fc1e02e8 fix infinite loop in terminator_EnumeratePhysicalDeviceGroups
b79d3f846 parse driverVersion through valuedouble in parse_device_configuration
ece6d2942 Support Guarded Control Stack in Aarch64 assembly
883bdf677 Fix dead documentation link
7a3f9d19c Support Clang 23 by adding missing header in tests
6a5ae1ea5 guard iOS surface early-outs with VK_USE_PLATFORM_IOS_MVK
b82e310e9 Disable threading unknown function tests in no-asm CI builds
8d374c5a2 take loader_lock when adding unknown functions
f866657ff (tag: v1.4.365) build: Update to header v1.4.365
a3f52c7e7 take loader_lock in terminator_DestroySurfaceKHR
c7a53ad3e Codegen function names for GetProcAddr tests
7bc5c1a54 Add more to Allocation.CreateInstanceDeviceIntentionalAllocFail
31b7e39d7 Make allocation failure tests more robust
95b2a0777 Do not skip cleanup if verify_all_meta_layers() fails
3ebab2504 Check for OUT_OF_HOST_MEMORY errors
4df3ba5a7 bound extensionName compare to VK_MAX_EXTENSION_NAME_SIZE
4f7a5ef47 build(deps): bump github/codeql-action from 4.38.1 to 4.38.2
3270cf8a1 (tag: v1.4.364) build: Update to header v1.4.364
d2ef0c162 build(deps): bump github/codeql-action from 4.38.0 to 4.38.1
320c4e0d6 loader: use layer chain handle in get_device_driver_id
bad58e021 Speedup function queries in tests
a021eebd5 Re-enable build parallelism in CI

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 .../{vulkan-loader_1.4.363.0.bb => vulkan-loader_1.4.370.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-loader_1.4.363.0.bb => vulkan-loader_1.4.370.0.bb} (97%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-loader_1.4.370.0.bb
similarity index 97%
rename from meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-loader_1.4.370.0.bb
index 7d976a256b..6a0e561f9a 100644
--- a/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-loader_1.4.370.0.bb
@@ -10,7 +10,7 @@ SECTION = "libs"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=7dbefed23242760aa3475ee42801c5ac"
 SRC_URI = "git://github.com/KhronosGroup/Vulkan-Loader.git;nobranch=1;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "fa218055ff4948b159f31d43f800c808a13d51df"
+SRCREV = "664d675319b3b59671709f9af46563ac65a51e6b"
 
 REQUIRED_DISTRO_FEATURES = "vulkan"
 
-- 
2.43.0

