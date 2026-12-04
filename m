Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3179.1796407240729767982
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=heZ8Vef5;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=hGXgRqkf;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a242375ba4-30598d25-3ceb-4710-9c20-0ca7a08b51f3-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407254;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=/L/NgJ67z76qMZI17fDms3uMGIOlIrw5LR6wQWOVnxk=;
	b=heZ8Vef5TeEJXmeWGZkOBrAmWRaho2aTKzEw8fX/LYTutzQErLWtSAw2onlIHY/y
	BzHpWx1LzAs0K8GK4VjxWZHusqrWVZLysg8G7PX680dnO1i37zVew6Kl3nod7cIO1QR
	dFjFtAPdmwrPe/U6cD4o1UzwRiy7+1Z53n1LPdUM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407254;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=/L/NgJ67z76qMZI17fDms3uMGIOlIrw5LR6wQWOVnxk=;
	b=hGXgRqkf1FCeJYzqSzUz9gku9ugqAQTQViJg7mJzscF1iKR9nTaWXZZjnIj8lWIe
	tdi9Aoi4IviNzzPtMZBEnn9p8MjBVM2gMfr4znU1tVWTLcL4YuE4xt4t6eNqTXgBoko
	WedWXIjIR9GPi63HN6a63i4dI5YeEVHwNKGdi8x0=
Content-Type: multipart/mixed; boundary="===============4047474604884059163=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] vulkan-samples: upgrading to
 65d2ec562c5d34ab025e208b4588be102b9f86b7 FAILED
Message-ID: <010101a242375ba4-30598d25-3ceb-4710-9c20-0ca7a08b51f3-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:53 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252077

--===============4047474604884059163==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *vulkan-samples* to *65d2ec562c5d34ab025e208b4588be102b9f86b7* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-vulkan-samples-upgrade-to-latest-revision.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 722a12d0b7761d99d535c83268676c260e19f748 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 16:21:41 +0000
Subject: [PATCH] vulkan-samples: upgrade to latest revision

Fix resize handling in the dynamic fragment shading rate sample
Limit line length in framework/core to 120.
Clean up project solution structure
Merge pull request #1606 from gpx1000/ci/clang-format-suggestions
Make clang-format create a formatting patch and upload it as a suggested fix in
a comment that the contributor can simply click a button to accept edits.
Fix two broken links in the extension sample docs
Reduce build times: break framework/apps dependency cycle and add shared PCH
Fix tensor and data graph documentation links
Add descriptive alt text to the mipmap generation sample images
Update framework sample template
Merge pull request #1596 from ARM-software/fix/antora-node-version
Pin Node.js version for Antora documentation CI
Add a check for full screen exclusive support to the GPU selection
Load spirv in ShaderModule from data or file, instead of just file.
Fix TOSA RESCALE operands in tensor image aliasing sample
Resolve VVL error about wrong image layout in extensions sample
dynamic_rendering_local_read.
Unify vkb::VulkanException and vkb::common::HPPVulkanException into
vkb::common::VulkanException<bindingType>
Use textureLod instead of the texture
Fix broken links in Tensor and Data Graph examples.
Support Vulkan Loader and VVL on iOS Simulator for SDKs >= 1.4.357
Remove unused PostProcessingComputePass
upgrade clang-tools for CI
Fix disabled FIFO latest ready mode in swapchain recreation
Limit clang-tidy CI check to C/C++ source files
Align all general DebugUtilsMessengerCallbacks as in hpp_hello_triangle.
Fix acquire semaphore handling for suboptimal swapchains
Fix usage of
vkCreateDebugUtilsMessengerEXT/vk::Instance::createDebugUtilsMessengerEXT.
Unify vkb::ShaderModule and vkb::core::HPPShaderModule into
vkb::core::ShaderModule<bindingType>
Use correct compile define
Remove C++20 requirement
Use correct regionCount Fixes #1581
Fix GUI buffer update with deferred allocation
Update assets submodule to include upstream additions
Cleanup on debug callback.
Refactor device extension handling
Add a Gaussian Splat and octomap rendering sample
Add sample demonstrating VK_EXT_layer_settings usage
Change framework.lib from object to static lib.
Adjust wording
Add simple API sample for VK_EXT_present_timing.
Add new sample for VK_EXT_descriptor_heap
Limit number of columns in framework to 120
Add a new sample for VK_EXT_device_fault
add shader quad control sample demonstrating VK_KHR_shader_quad_control
features.
Move call to ApiVulkanSample::submit_frame to after submitting both graphics
command buffers
Unify vkb::PipelineState and vkb::rendering::HPPPipelineState into
vkb::rendering::PipelineState<bindingType>
Add VK_KHR_pipeline_binary sample
Merge pull request #1551 from KhronosGroup/contributing/add-ai-block
chore: Fix dates and reintroduce old style copyright
chore: Updates to CONTRIBUTING.adoc - Remove old style Apache 2.0 headers in
favour of SPDX headers - Update example headers to use new SPDX headers - Add
Khronos copyright for 2026
chore: Add AI-Assisted Contributions and fix CLA pre-disclosure
---
 meta/recipes-graphics/vulkan/vulkan-samples_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-graphics/vulkan/vulkan-samples_git.bb b/meta/recipes-graphics/vulkan/vulkan-samples_git.bb
index 3d965ff22e..296d3d7527 100644
--- a/meta/recipes-graphics/vulkan/vulkan-samples_git.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-samples_git.bb
@@ -9,7 +9,7 @@ SRC_URI = "gitsm://github.com/KhronosGroup/Vulkan-Samples.git;branch=main;protoc
            "
 
 UPSTREAM_CHECK_COMMITS = "1"
-SRCREV = "383471195757abdd43339c464db60449619d4f84"
+SRCREV = "65d2ec562c5d34ab025e208b4588be102b9f86b7"
 
 UPSTREAM_CHECK_GITTAGREGEX = "These are not the releases you're looking for"
 
-- 
2.47.1


--===============4047474604884059163==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemux86-64.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-d6618779e99a443fe04cdd9977d05ec52646e4c0"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:d6618779e99a443fe04cdd9977d05ec52646e4c0"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 58 Local 47 Mirrors 0 Missed 11 Current 314 (81% match, 97% complete)
done.
Removing 8 stale sstate objects for arch x86-64-v3...done.
Removing 1 stale sstate objects for arch qemux86_64...done.
NOTE: Executing Tasks
NOTE: Setscene tasks completed
NOTE: Running task 890 of 1009 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-samples_git.bb:do_fetch)
NOTE: recipe vulkan-samples-git-r0: task do_fetch: Started
WARNING: vulkan-samples-git-r0 do_fetch: Failed to fetch URL gitsm://github.com/KhronosGroup/Vulkan-Samples-Assets;protocol=https;name=assets;subpath=assets;nobranch=1;lfs=0;bareclone=1;nobranch=1, attempting MIRRORS if available
WARNING: vulkan-samples-git-r0 do_fetch: Failed to fetch URL gitsm://github.com/KhronosGroup/Vulkan-Samples.git;branch=main;protocol=https;lfs=0, attempting MIRRORS if available
NOTE: recipe vulkan-samples-git-r0: task do_fetch: Failed
NOTE: Tasks Summary: Attempted 990 tasks of which 989 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204162118.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204162118.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-samples_git.bb:do_fetch
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-samples/git/temp/log.do_fetch.452472
Summary: There were 2 WARNING messages.
Summary: There were 4 ERROR messages, returning a non-zero exit code.
ERROR: vulkan-samples-git-r0 do_fetch: Fetcher failure: Unable to find revision 2e79ef91d398fc2c50f1802cf94a842a01e9f964 in branch  even from upstream
ERROR: vulkan-samples-git-r0 do_fetch: gitsm: submodule download failed: FetchError Fetcher failure for URL: 'gitsm://github.com/KhronosGroup/Vulkan-Samples-Assets;protocol=https;name=assets;subpath=assets;nobranch=1;lfs=0;bareclone=1;nobranch=1'. Unable to fetch URL from any source.
ERROR: vulkan-samples-git-r0 do_fetch: Fetcher failure for URL: 'gitsm://github.com/KhronosGroup/Vulkan-Samples-Assets;protocol=https;name=assets;subpath=assets;nobranch=1;lfs=0;bareclone=1;nobranch=1'. Unable to fetch URL from any source.
ERROR: vulkan-samples-git-r0 do_fetch: Bitbake Fetcher Error: FetchError('Unable to fetch URL from any source.', 'gitsm://github.com/KhronosGroup/Vulkan-Samples.git;branch=main;protocol=https;lfs=0')
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vulkan-samples/git/temp/log.do_fetch.452472
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-samples_git.bb:do_fetch) failed with exit code '1'

--===============4047474604884059163==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="vulkan-samples-changelog.txt"

Fix resize handling in the dynamic fragment shading rate sample
Limit line length in framework/core to 120.
Clean up project solution structure
Merge pull request #1606 from gpx1000/ci/clang-format-suggestions
Make clang-format create a formatting patch and upload it as a suggested fix in
a comment that the contributor can simply click a button to accept edits.
Fix two broken links in the extension sample docs
Reduce build times: break framework/apps dependency cycle and add shared PCH
Fix tensor and data graph documentation links
Add descriptive alt text to the mipmap generation sample images
Update framework sample template
Merge pull request #1596 from ARM-software/fix/antora-node-version
Pin Node.js version for Antora documentation CI
Add a check for full screen exclusive support to the GPU selection
Load spirv in ShaderModule from data or file, instead of just file.
Fix TOSA RESCALE operands in tensor image aliasing sample
Resolve VVL error about wrong image layout in extensions sample
dynamic_rendering_local_read.
Unify vkb::VulkanException and vkb::common::HPPVulkanException into
vkb::common::VulkanException<bindingType>
Use textureLod instead of the texture
Fix broken links in Tensor and Data Graph examples.
Support Vulkan Loader and VVL on iOS Simulator for SDKs >= 1.4.357
Remove unused PostProcessingComputePass
upgrade clang-tools for CI
Fix disabled FIFO latest ready mode in swapchain recreation
Limit clang-tidy CI check to C/C++ source files
Align all general DebugUtilsMessengerCallbacks as in hpp_hello_triangle.
Fix acquire semaphore handling for suboptimal swapchains
Fix usage of
vkCreateDebugUtilsMessengerEXT/vk::Instance::createDebugUtilsMessengerEXT.
Unify vkb::ShaderModule and vkb::core::HPPShaderModule into
vkb::core::ShaderModule<bindingType>
Use correct compile define
Remove C++20 requirement
Use correct regionCount Fixes #1581
Fix GUI buffer update with deferred allocation
Update assets submodule to include upstream additions
Cleanup on debug callback.
Refactor device extension handling
Add a Gaussian Splat and octomap rendering sample
Add sample demonstrating VK_EXT_layer_settings usage
Change framework.lib from object to static lib.
Adjust wording
Add simple API sample for VK_EXT_present_timing.
Add new sample for VK_EXT_descriptor_heap
Limit number of columns in framework to 120
Add a new sample for VK_EXT_device_fault
add shader quad control sample demonstrating VK_KHR_shader_quad_control
features.
Move call to ApiVulkanSample::submit_frame to after submitting both graphics
command buffers
Unify vkb::PipelineState and vkb::rendering::HPPPipelineState into
vkb::rendering::PipelineState<bindingType>
Add VK_KHR_pipeline_binary sample
Merge pull request #1551 from KhronosGroup/contributing/add-ai-block
chore: Fix dates and reintroduce old style copyright
chore: Updates to CONTRIBUTING.adoc - Remove old style Apache 2.0 headers in
favour of SPDX headers - Update example headers to use new SPDX headers - Add
Khronos copyright for 2026
chore: Add AI-Assisted Contributions and fix CLA pre-disclosure

--===============4047474604884059163==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-vulkan-samples-upgrade-to-latest-revision.patch"

RnJvbSA3MjJhMTJkMGI3NzYxZDk5ZDUzNWM4MzI2ODY3NmMyNjBlMTlmNzQ4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNjoyMTo0MSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHZ1
bGthbi1zYW1wbGVzOiB1cGdyYWRlIHRvIGxhdGVzdCByZXZpc2lvbgoKRml4IHJlc2l6ZSBoYW5k
bGluZyBpbiB0aGUgZHluYW1pYyBmcmFnbWVudCBzaGFkaW5nIHJhdGUgc2FtcGxlCkxpbWl0IGxp
bmUgbGVuZ3RoIGluIGZyYW1ld29yay9jb3JlIHRvIDEyMC4KQ2xlYW4gdXAgcHJvamVjdCBzb2x1
dGlvbiBzdHJ1Y3R1cmUKTWVyZ2UgcHVsbCByZXF1ZXN0ICMxNjA2IGZyb20gZ3B4MTAwMC9jaS9j
bGFuZy1mb3JtYXQtc3VnZ2VzdGlvbnMKTWFrZSBjbGFuZy1mb3JtYXQgY3JlYXRlIGEgZm9ybWF0
dGluZyBwYXRjaCBhbmQgdXBsb2FkIGl0IGFzIGEgc3VnZ2VzdGVkIGZpeCBpbgphIGNvbW1lbnQg
dGhhdCB0aGUgY29udHJpYnV0b3IgY2FuIHNpbXBseSBjbGljayBhIGJ1dHRvbiB0byBhY2NlcHQg
ZWRpdHMuCkZpeCB0d28gYnJva2VuIGxpbmtzIGluIHRoZSBleHRlbnNpb24gc2FtcGxlIGRvY3MK
UmVkdWNlIGJ1aWxkIHRpbWVzOiBicmVhayBmcmFtZXdvcmsvYXBwcyBkZXBlbmRlbmN5IGN5Y2xl
IGFuZCBhZGQgc2hhcmVkIFBDSApGaXggdGVuc29yIGFuZCBkYXRhIGdyYXBoIGRvY3VtZW50YXRp
b24gbGlua3MKQWRkIGRlc2NyaXB0aXZlIGFsdCB0ZXh0IHRvIHRoZSBtaXBtYXAgZ2VuZXJhdGlv
biBzYW1wbGUgaW1hZ2VzClVwZGF0ZSBmcmFtZXdvcmsgc2FtcGxlIHRlbXBsYXRlCk1lcmdlIHB1
bGwgcmVxdWVzdCAjMTU5NiBmcm9tIEFSTS1zb2Z0d2FyZS9maXgvYW50b3JhLW5vZGUtdmVyc2lv
bgpQaW4gTm9kZS5qcyB2ZXJzaW9uIGZvciBBbnRvcmEgZG9jdW1lbnRhdGlvbiBDSQpBZGQgYSBj
aGVjayBmb3IgZnVsbCBzY3JlZW4gZXhjbHVzaXZlIHN1cHBvcnQgdG8gdGhlIEdQVSBzZWxlY3Rp
b24KTG9hZCBzcGlydiBpbiBTaGFkZXJNb2R1bGUgZnJvbSBkYXRhIG9yIGZpbGUsIGluc3RlYWQg
b2YganVzdCBmaWxlLgpGaXggVE9TQSBSRVNDQUxFIG9wZXJhbmRzIGluIHRlbnNvciBpbWFnZSBh
bGlhc2luZyBzYW1wbGUKUmVzb2x2ZSBWVkwgZXJyb3IgYWJvdXQgd3JvbmcgaW1hZ2UgbGF5b3V0
IGluIGV4dGVuc2lvbnMgc2FtcGxlCmR5bmFtaWNfcmVuZGVyaW5nX2xvY2FsX3JlYWQuClVuaWZ5
IHZrYjo6VnVsa2FuRXhjZXB0aW9uIGFuZCB2a2I6OmNvbW1vbjo6SFBQVnVsa2FuRXhjZXB0aW9u
IGludG8KdmtiOjpjb21tb246OlZ1bGthbkV4Y2VwdGlvbjxiaW5kaW5nVHlwZT4KVXNlIHRleHR1
cmVMb2QgaW5zdGVhZCBvZiB0aGUgdGV4dHVyZQpGaXggYnJva2VuIGxpbmtzIGluIFRlbnNvciBh
bmQgRGF0YSBHcmFwaCBleGFtcGxlcy4KU3VwcG9ydCBWdWxrYW4gTG9hZGVyIGFuZCBWVkwgb24g
aU9TIFNpbXVsYXRvciBmb3IgU0RLcyA+PSAxLjQuMzU3ClJlbW92ZSB1bnVzZWQgUG9zdFByb2Nl
c3NpbmdDb21wdXRlUGFzcwp1cGdyYWRlIGNsYW5nLXRvb2xzIGZvciBDSQpGaXggZGlzYWJsZWQg
RklGTyBsYXRlc3QgcmVhZHkgbW9kZSBpbiBzd2FwY2hhaW4gcmVjcmVhdGlvbgpMaW1pdCBjbGFu
Zy10aWR5IENJIGNoZWNrIHRvIEMvQysrIHNvdXJjZSBmaWxlcwpBbGlnbiBhbGwgZ2VuZXJhbCBE
ZWJ1Z1V0aWxzTWVzc2VuZ2VyQ2FsbGJhY2tzIGFzIGluIGhwcF9oZWxsb190cmlhbmdsZS4KRml4
IGFjcXVpcmUgc2VtYXBob3JlIGhhbmRsaW5nIGZvciBzdWJvcHRpbWFsIHN3YXBjaGFpbnMKRml4
IHVzYWdlIG9mCnZrQ3JlYXRlRGVidWdVdGlsc01lc3NlbmdlckVYVC92azo6SW5zdGFuY2U6OmNy
ZWF0ZURlYnVnVXRpbHNNZXNzZW5nZXJFWFQuClVuaWZ5IHZrYjo6U2hhZGVyTW9kdWxlIGFuZCB2
a2I6OmNvcmU6OkhQUFNoYWRlck1vZHVsZSBpbnRvCnZrYjo6Y29yZTo6U2hhZGVyTW9kdWxlPGJp
bmRpbmdUeXBlPgpVc2UgY29ycmVjdCBjb21waWxlIGRlZmluZQpSZW1vdmUgQysrMjAgcmVxdWly
ZW1lbnQKVXNlIGNvcnJlY3QgcmVnaW9uQ291bnQgRml4ZXMgIzE1ODEKRml4IEdVSSBidWZmZXIg
dXBkYXRlIHdpdGggZGVmZXJyZWQgYWxsb2NhdGlvbgpVcGRhdGUgYXNzZXRzIHN1Ym1vZHVsZSB0
byBpbmNsdWRlIHVwc3RyZWFtIGFkZGl0aW9ucwpDbGVhbnVwIG9uIGRlYnVnIGNhbGxiYWNrLgpS
ZWZhY3RvciBkZXZpY2UgZXh0ZW5zaW9uIGhhbmRsaW5nCkFkZCBhIEdhdXNzaWFuIFNwbGF0IGFu
ZCBvY3RvbWFwIHJlbmRlcmluZyBzYW1wbGUKQWRkIHNhbXBsZSBkZW1vbnN0cmF0aW5nIFZLX0VY
VF9sYXllcl9zZXR0aW5ncyB1c2FnZQpDaGFuZ2UgZnJhbWV3b3JrLmxpYiBmcm9tIG9iamVjdCB0
byBzdGF0aWMgbGliLgpBZGp1c3Qgd29yZGluZwpBZGQgc2ltcGxlIEFQSSBzYW1wbGUgZm9yIFZL
X0VYVF9wcmVzZW50X3RpbWluZy4KQWRkIG5ldyBzYW1wbGUgZm9yIFZLX0VYVF9kZXNjcmlwdG9y
X2hlYXAKTGltaXQgbnVtYmVyIG9mIGNvbHVtbnMgaW4gZnJhbWV3b3JrIHRvIDEyMApBZGQgYSBu
ZXcgc2FtcGxlIGZvciBWS19FWFRfZGV2aWNlX2ZhdWx0CmFkZCBzaGFkZXIgcXVhZCBjb250cm9s
IHNhbXBsZSBkZW1vbnN0cmF0aW5nIFZLX0tIUl9zaGFkZXJfcXVhZF9jb250cm9sCmZlYXR1cmVz
LgpNb3ZlIGNhbGwgdG8gQXBpVnVsa2FuU2FtcGxlOjpzdWJtaXRfZnJhbWUgdG8gYWZ0ZXIgc3Vi
bWl0dGluZyBib3RoIGdyYXBoaWNzCmNvbW1hbmQgYnVmZmVycwpVbmlmeSB2a2I6OlBpcGVsaW5l
U3RhdGUgYW5kIHZrYjo6cmVuZGVyaW5nOjpIUFBQaXBlbGluZVN0YXRlIGludG8KdmtiOjpyZW5k
ZXJpbmc6OlBpcGVsaW5lU3RhdGU8YmluZGluZ1R5cGU+CkFkZCBWS19LSFJfcGlwZWxpbmVfYmlu
YXJ5IHNhbXBsZQpNZXJnZSBwdWxsIHJlcXVlc3QgIzE1NTEgZnJvbSBLaHJvbm9zR3JvdXAvY29u
dHJpYnV0aW5nL2FkZC1haS1ibG9jawpjaG9yZTogRml4IGRhdGVzIGFuZCByZWludHJvZHVjZSBv
bGQgc3R5bGUgY29weXJpZ2h0CmNob3JlOiBVcGRhdGVzIHRvIENPTlRSSUJVVElORy5hZG9jIC0g
UmVtb3ZlIG9sZCBzdHlsZSBBcGFjaGUgMi4wIGhlYWRlcnMgaW4KZmF2b3VyIG9mIFNQRFggaGVh
ZGVycyAtIFVwZGF0ZSBleGFtcGxlIGhlYWRlcnMgdG8gdXNlIG5ldyBTUERYIGhlYWRlcnMgLSBB
ZGQKS2hyb25vcyBjb3B5cmlnaHQgZm9yIDIwMjYKY2hvcmU6IEFkZCBBSS1Bc3Npc3RlZCBDb250
cmlidXRpb25zIGFuZCBmaXggQ0xBIHByZS1kaXNjbG9zdXJlCi0tLQogbWV0YS9yZWNpcGVzLWdy
YXBoaWNzL3Z1bGthbi92dWxrYW4tc2FtcGxlc19naXQuYmIgfCAyICstCiAxIGZpbGUgY2hhbmdl
ZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lw
ZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGthbi1zYW1wbGVzX2dpdC5iYiBiL21ldGEvcmVjaXBlcy1n
cmFwaGljcy92dWxrYW4vdnVsa2FuLXNhbXBsZXNfZ2l0LmJiCmluZGV4IDNkOTY1ZmYyMmUuLjI5
NmQzZDc1MjcgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy92dWxrYW4vdnVsa2Fu
LXNhbXBsZXNfZ2l0LmJiCisrKyBiL21ldGEvcmVjaXBlcy1ncmFwaGljcy92dWxrYW4vdnVsa2Fu
LXNhbXBsZXNfZ2l0LmJiCkBAIC05LDcgKzksNyBAQCBTUkNfVVJJID0gImdpdHNtOi8vZ2l0aHVi
LmNvbS9LaHJvbm9zR3JvdXAvVnVsa2FuLVNhbXBsZXMuZ2l0O2JyYW5jaD1tYWluO3Byb3RvYwog
ICAgICAgICAgICAiCiAKIFVQU1RSRUFNX0NIRUNLX0NPTU1JVFMgPSAiMSIKLVNSQ1JFViA9ICIz
ODM0NzExOTU3NTdhYmRkNDMzMzljNDY0ZGI2MDQ0OTYxOWQ0Zjg0IgorU1JDUkVWID0gIjY1ZDJl
YzU2MmM1ZDM0YWIwMjVlMjA4YjQ1ODhiZTEwMmI5Zjg2YjciCiAKIFVQU1RSRUFNX0NIRUNLX0dJ
VFRBR1JFR0VYID0gIlRoZXNlIGFyZSBub3QgdGhlIHJlbGVhc2VzIHlvdSdyZSBsb29raW5nIGZv
ciIKIAotLSAKMi40Ny4xCgo=

--===============4047474604884059163==--
