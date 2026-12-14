Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77565.1797261736732571272
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=P7rZEXpG;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.42, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so35880315e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261735; x=1797866535; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cXd+er4U+7/ycO2SEbKCbgV/9hkgCqu8oFL4xFakobM=;
        b=P7rZEXpGoZkw8xx9KgHLUuYIB+fSz3T5E0kcS3+DJNBHc2rYuZA3EcrhQtAa6BwkRA
         8J6wSpNsneBMEO8TQTBuByFmW7dPL5ouozihYvFk07jcMpU3KtlArggRAyPmRPvgoMBR
         NOUoMnHJqSv1/zmLkodFu6nCdBLM1uE7Arx0o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261735; x=1797866535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cXd+er4U+7/ycO2SEbKCbgV/9hkgCqu8oFL4xFakobM=;
        b=GJXYzJxLLsiZlo5f68GSeo0uqxWGJM0FCdwqkYIJletWRRRZTMWT9/+eQiiIDTvqZG
         mqE/bQmlExKmXrju9sxmeGiyyG7MX2gbISj3dmfn7VTfP3HHxPIbjkREgh+JXEarftHj
         H7bvniuedW/rGZNdGuxcMLtCdgYexsf47S4vWOOfib/M6E6ie9tXoMSJIDXH3TmVL/Vh
         mOFk+9usOdtYAzP9d4IqJPEK/cpTzdACXyBWVVz65m1NB0dzQqLfx8gaEXgDrUNLYm5E
         LxfM/IyOBES4iVPlRGo3B8siNVv9eGamEhqNjZwcOkKCIdwaBz4Dhfb10dYPBB5LYjHO
         hdiA==
X-Gm-Message-State: APuU4Z+01XM4qUH3mhdv3W4egSNuO323Ovrq7ixtWr2xoZPt17M523iW
	gewG0/K9gw5X5zpSqAGEGu8ptzBxap+W5Hpo907vB4ixEQNTWhpQbOt3n2H9Z5H4Pb26a+SL1J6
	OUV3+m8Y=
X-Gm-Gg: AZFdTZcEAPtLMgr5+ph+FFoX27rCpgk48h1SC6Iv0AGHI97rmbTL4nxHW1rG9HOr14d
	9azx54h9OzIjayFnpwA61H6GTsDxGiuAbqzTa5fr5EGA0QuCJFS74ZMXPdjR7X0DdfZIZ29oM2F
	c2S4LqJQF+yOidEITPmIgSBqV2ttjplj6z0DbTmkSnlYxw1t4kQu0eZH+tf7K/tjxUSxn+7sK+t
	IeFbGdfJicpDOPCVW193+ugJQHpHtQls9p51ZDeqRSnmuH66zoguUdLUHLXyQwrt930rTfd4pSD
	ILjhC9cXnni2/dNStrMKggSz2ctB4r5id/5vCuxoReSGyu+YLJJqSIIMSHyGwPFUg4o8WRXN6UK
	cbmXBDc8BzhRqpAGs3Sco+K7IdWRFExnyrl8b1CvJWjTP2ayPaysbpNmE98LonIkZFxioHixvcS
	8jeTvjulKKgStod1zSCuQjnByM2ZbLr5z9YpbgyFO7ylWgnECyJxOTXkYr7ae/aU70SmV9ZCCV9
	snEnY0mpQh/it0DX0uIsej+WlmpelM+H+ziZeu0GF4b6h0RIpoK44cfYOPQrLBf6rvRrmfBkIu7
	VRVV7piiG16uKmRazpMFIZfIzW8WWi+tV8zFTRHU6KE78ebixLGL5aw3
X-Received: by 2002:a05:600c:620a:b0:4bd:8131:517f with SMTP id 5b1f17b1804b1-4bd8131705dmr64787725e9.21.1797261735116;
        Mon, 14 Dec 2026 07:22:15 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.14
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:14 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 13/26] buildstats: Use getBool() for BB_LOG_HOST_STAT_ON_INTERVAL/FAILURE
Date: Mon, 14 Dec 2026 15:21:44 +0000
Message-ID: <20261214152157.592491-13-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252825
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value and getBool as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/buildstats.bbclass           | 16 ++++++++--------
 .../autobuilder-resource-constraints.conf        |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/meta/classes-global/buildstats.bbclass b/meta/classes-global/buildstats.bbclass
index b97f2fd939b..2d21e54333b 100644
--- a/meta/classes-global/buildstats.bbclass
+++ b/meta/classes-global/buildstats.bbclass
@@ -123,13 +123,13 @@ def write_host_data(logfile, e, d, type):
         interval = d.getVar("BB_HEARTBEAT_EVENT", False)
         if interval is None:
             bb.warn("buildstats: Collecting host data at intervals failed. Set BB_HEARTBEAT_EVENT=\"<interval>\" in conf/local.conf for the interval at which host data will be logged.")
-            d.setVar("BB_LOG_HOST_STAT_ON_INTERVAL", "0")
+            d.setVar("BB_LOG_HOST_STAT_ON_INTERVAL", False)
             return
         interval = int(interval)
         cmds = d.getVar('BB_LOG_HOST_STAT_CMDS_INTERVAL')
         msg = "Host Stats: Collecting data at %d second intervals.\n" % interval
         if cmds is None:
-            d.setVar("BB_LOG_HOST_STAT_ON_INTERVAL", "0")
+            d.setVar("BB_LOG_HOST_STAT_ON_INTERVAL", False)
             bb.warn("buildstats: Collecting host data at intervals failed. Set BB_LOG_HOST_STAT_CMDS_INTERVAL=\"command1 ; command2 ; ... \" in conf/local.conf.")
             return
     if type == "failure":
@@ -137,7 +137,7 @@ def write_host_data(logfile, e, d, type):
         msg = "Host Stats: Collecting data on failure.\n"
         msg += "Failed at task: " + e.task + "\n"
         if cmds is None:
-            d.setVar("BB_LOG_HOST_STAT_ON_FAILURE", "0")
+            d.setVar("BB_LOG_HOST_STAT_ON_FAILURE", False)
             bb.warn("buildstats: Collecting host data on failure failed. Set BB_LOG_HOST_STAT_CMDS_FAILURE=\"command1 ; command2 ; ... \" in conf/local.conf.")
             return
     c_san = []
@@ -148,16 +148,16 @@ def write_host_data(logfile, e, d, type):
         c_san.append(cmd)
     if num_cmds == 0:
         if type == "interval":
-            d.setVar("BB_LOG_HOST_STAT_ON_INTERVAL", "0")
+            d.setVar("BB_LOG_HOST_STAT_ON_INTERVAL", False)
         if type == "failure":
-            d.setVar("BB_LOG_HOST_STAT_ON_FAILURE", "0")
+            d.setVar("BB_LOG_HOST_STAT_ON_FAILURE", False)
         return
 
     # return if the interval is not enough to run all commands within the specified BB_HEARTBEAT_EVENT interval
     if type == "interval":
         limit = interval / num_cmds
         if limit <= time_threshold:
-            d.setVar("BB_LOG_HOST_STAT_ON_INTERVAL", "0")
+            d.setVar("BB_LOG_HOST_STAT_ON_INTERVAL", False)
             bb.warn("buildstats: Collecting host data failed. BB_HEARTBEAT_EVENT interval not enough to run the specified commands. Increase value of BB_HEARTBEAT_EVENT in conf/local.conf.")
             return
 
@@ -194,7 +194,7 @@ python run_buildstats () {
     bsdir = os.path.join(d.getVar('BUILDSTATS_BASE'), bn)
     taskdir = os.path.join(bsdir, d.getVar('PF'))
     if isinstance(e, bb.event.HeartbeatEvent):
-        if bb.utils.to_boolean(d.getVar("BB_LOG_HOST_STAT_ON_INTERVAL")):
+        if d.getBool("BB_LOG_HOST_STAT_ON_INTERVAL"):
             bb.utils.mkdirhier(bsdir)
             write_host_data(os.path.join(bsdir, "host_stats_interval"), e, d, "interval")
 
@@ -271,7 +271,7 @@ python run_buildstats () {
         build_status = os.path.join(bsdir, "build_stats")
         with open(build_status, "a") as f:
             f.write(d.expand("Failed at: ${PF} at task: %s \n" % e.task))
-        if bb.utils.to_boolean(d.getVar("BB_LOG_HOST_STAT_ON_FAILURE")):
+        if d.getBool("BB_LOG_HOST_STAT_ON_FAILURE"):
             write_host_data(os.path.join(bsdir, "host_stats_%s_failure" % e.task), e, d, "failure")
 }
 
diff --git a/meta/conf/fragments/yocto-autobuilder/autobuilder-resource-constraints.conf b/meta/conf/fragments/yocto-autobuilder/autobuilder-resource-constraints.conf
index c3fc9990eb5..a4d71c7d3f3 100644
--- a/meta/conf/fragments/yocto-autobuilder/autobuilder-resource-constraints.conf
+++ b/meta/conf/fragments/yocto-autobuilder/autobuilder-resource-constraints.conf
@@ -19,8 +19,8 @@ TEST_QEMUBOOT_TIMEOUT = '1500'
 BB_DISKMON_DIRS ?= 'STOPTASKS,${TMPDIR},1G,100K STOPTASKS,${DL_DIR},1G STOPTASKS,${SSTATE_DIR},1G STOPTASKS,/tmp,100M,30K HALT,${TMPDIR},100M,1K HALT,${DL_DIR},100M HALT,${SSTATE_DIR},100M HALT,/tmp,10M,1K'
 RUNQEMU_TMPFS_DIR = '/home/pokybuild/tmp'
 BB_HEARTBEAT_EVENT ?= '60'
-BB_LOG_HOST_STAT_ON_INTERVAL = '1'
+BB_LOG_HOST_STAT_ON_INTERVAL = True
 BB_LOG_HOST_STAT_CMDS_INTERVAL = 'oe-time-dd-test.sh -c 100 -t 3'
-BB_LOG_HOST_STAT_ON_FAILURE = '1'
+BB_LOG_HOST_STAT_ON_FAILURE = True
 BB_LOG_HOST_STAT_CMDS_FAILURE = 'oe-time-dd-test.sh -l'
 
