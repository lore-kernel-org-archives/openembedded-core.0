Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6536.1798876888814655390
 for <openembedded-core@lists.openembedded.org>;
 Sat, 02 Jan 2027 00:01:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=M7z9ZwSJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38acbc73b74so8863347eec.0
        for <openembedded-core@lists.openembedded.org>; Sat, 02 Jan 2027 00:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798876888; x=1799481688; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ybvUk2wTz7NXcgRX+L7l+bP6Y2k7gvEZ3ydfYlMbf3Y=;
        b=M7z9ZwSJrd3o7piS/Swy8U0NLjoV7hPuNRVx6lCwDMlgPsbIy/ILipr1hOQyeAzK5A
         7c2qvE1sJxWBCx0N7aRxBjayYn5Hxqyb8aBLzkGxVvRfaQaSAdBqZZG2pLT15+N4WBm/
         izAXTIVddaGPwcswbhuwqZISlSKtWljyyGa4vQNyR0upMPelQ45ZEY9YjIsPRXU5hpD+
         wS1DqYQR/+mvrwBxORdmENHgxeUxGni9CQDP3lW8Cb4zNO3DJEFNb65Sie/EzlNTFxiE
         DE0VCUXu8vc1mgiNs9ODLG4MDNzpF+wkeJ1aAxkBDySWSwP9bt+2ZrkGex24KUYqb6ra
         zErw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798876888; x=1799481688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ybvUk2wTz7NXcgRX+L7l+bP6Y2k7gvEZ3ydfYlMbf3Y=;
        b=eQ2GxtmYkLftXzTh5mzhZyXR1iTmekNNlCQKiy/RXtO/WdCHdNrZ4spzQFC8rfOT9N
         s8JTSoV7bsIu9cp5rqw1nA/yvcCu//d3ubToW4tswOropkN+1BI0hLaw6nGxAYJGvCmL
         hZCGSJGTqOQEAmDU+WQ4w6HGYT7YoeCPOHzyOK7AowtY95fo3nNxl5B3SMs7X7EV2cAF
         rNcCMo7tqq1jbOdZiqVrCz/uDBKlX9IQqdf53jeSk/nEMzqWTxwwZmiXxX33YsY/GdN8
         FjaPg4BOij7Ngy89M4z9KyKKvQfOZYQX2Xxm7zYTLnDYzKQctF7IblOhmJHpvbU77KXE
         chUg==
X-Gm-Message-State: AB4q+uF6LjhmCj/Iqc0+9NcC0aLPbmrrvcN1d9U1i1eDAyTKardudxTb
	LROI1cbRYPyhx7l3+oU63zaaRRrea+6hypBJTLuqnzO+NZOHaY145/a6DlqA/yyEPwk=
X-Gm-Gg: AZFdTZcaRaiL0iLZQ8hJz848lOIELAdO55gR7U7V3j4wCQ+gyHcT5RjtxlwlDhb6GeS
	lZ0kEuBInsXtaDnioOpa6DTjcb0YYUFYqOLfbAR+5q0bLlZi3ayZEPM0nnDSPNPTzBgqr4dyY3F
	zPIDp0bK4QNHlwmCzOD4OU7vQ3A/oU7ILFxkO+7w0COMNRCn3ZiEQkhKIgTqxA5lziv0s6Afv22
	IWjcppj/RdYJDoZF6CE6/sulGTjElcZoA2ZSaEfSyiB7qjcODELB9Dv+xkHzV8AueolUBqNXg+w
	TkgdND1cdv737NdjdWZKM8EDh1iamum2H3vspsLWfgxmQl9SGPk5PyJQfjZqo5ch+iviY6BBZw6
	bTcGo9FRqc+LnuCxhesQeH28repl/XztYrTfPCiV8FIxT5pttDdGGsCVU8IPhZhEhHwQjIgZD3s
	MwAnIjJPu4/D8itRMsaMGMRR8ReMHmRJoPVWmLmpPFLs31DqRUfhkN0QDfniLQB0a71vbJuDVqA
	3EKxbjQuZwy2XAYMHpsvN2xTy6qHQ+SFfLwiqp8DEJfE7drhcxMUnfFCASLxytAZXuDLf83Bybk
	jOWjw9u7UuiFDPKKAk7CM70MkYIJYkAH1DYKX3PcOqGXPqetvEStIOg3Xm/2eclGKFVgkVKEdK+
	Z236syOaleZCHI7oBZ+1CYOQnnym/HKBd9g7GQaNaIj9jUg5ZSHULYCwa90kbf/gpy/XvY4DYw7
	bi9QLJYCY+v4DEhXLiIsbfj2ASTYc+0fvVpfk9fg4XKu4EcVs8Soa4aGejnTZENE/WAtI/1JFMm
	YYNIPOadZ0JQJpApfFzz4DPB/kOGAQ9WJ3gluCfIHOY0lI7ebNs8jezQHdykGrvyCcyUf0QtK5d
	wgQinuCh6IWuR8gyi8Ic2qAKuQ==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr58619617eec.3.1798876887993;
        Sat, 02 Jan 2027 00:01:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm133737639eec.4.2027.01.02.00.01.27
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:01:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] util-linux: fix a race in the loop-overlay test
Date: Sat,  2 Jan 2027 00:01:26 -0800
Message-ID: <20270102080126.221079-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 02 Jan 2027 08:01:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253923
Content-Type: text/plain; charset="utf-8"

The libmount/loop-overlay ptest fails now and then in CI, because it
mounts an image again before the kernel has released the loop device of
the previous mount. Wait for the release.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta/recipes-core/util-linux/util-linux.inc   |  1 +
 ...ay-wait-for-the-loop-device-to-be-re.patch | 47 +++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 meta/recipes-core/util-linux/util-linux/0001-tests-loop-overlay-wait-for-the-loop-device-to-be-re.patch

diff --git a/meta/recipes-core/util-linux/util-linux.inc b/meta/recipes-core/util-linux/util-linux.inc
index 102abd76be..6ea2c971c3 100644
--- a/meta/recipes-core/util-linux/util-linux.inc
+++ b/meta/recipes-core/util-linux/util-linux.inc
@@ -16,6 +16,7 @@ SRC_URI = "${KERNELORG_MIRROR}/linux/utils/util-linux/v${MAJOR_VERSION}/util-lin
            file://0001-tests-script-Disable-size-option-test.patch \
            file://0006-tests-lsfd-accept-rw-mode-for-mmap-ed-packet-socket-.patch \
            file://0001-tests-flock-increase-wait-for-flock-child-timeout.patch \
+           file://0001-tests-loop-overlay-wait-for-the-loop-device-to-be-re.patch \
            "
 
 SRC_URI[sha256sum] = "fbd62a100ab7bb8746ba0661255c3c48185b1e9021507c624da01fbc696330ec"
diff --git a/meta/recipes-core/util-linux/util-linux/0001-tests-loop-overlay-wait-for-the-loop-device-to-be-re.patch b/meta/recipes-core/util-linux/util-linux/0001-tests-loop-overlay-wait-for-the-loop-device-to-be-re.patch
new file mode 100644
index 0000000000..1f4aa96177
--- /dev/null
+++ b/meta/recipes-core/util-linux/util-linux/0001-tests-loop-overlay-wait-for-the-loop-device-to-be-re.patch
@@ -0,0 +1,47 @@
+From 2996422654bbbaa97743db8f23132d307aa83efe Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Sun, 27 Dec 2026 01:49:03 -0800
+Subject: [PATCH] tests: (loop-overlay) wait for the loop device to be released
+
+The test mounts the image again right after umount. If something else has
+the loop device open at that time, for example udev, it is only released
+later and the mount fails:
+
+  mount: ...: overlapping loop device exists for .../loop-overlay.img.
+
+Wait until no loop device is associated with the image.
+
+Upstream-Status: Submitted [https://github.com/util-linux/util-linux/pull/4895]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ tests/ts/libmount/loop-overlay | 12 ++++++++++++
+ 1 file changed, 12 insertions(+)
+
+diff --git a/tests/ts/libmount/loop-overlay b/tests/ts/libmount/loop-overlay
+index 257ce8a..1decc95 100755
+--- a/tests/ts/libmount/loop-overlay
++++ b/tests/ts/libmount/loop-overlay
+@@ -41,11 +41,23 @@ dd if="$IMG" of="$IMG" oflag=append bs=1024k count=5 conv=notrunc &>/dev/null
+ [ -d "$TS_MOUNTPOINT-1" ] || mkdir -p $TS_MOUNTPOINT-1
+ [ -d "$TS_MOUNTPOINT-2" ] || mkdir -p $TS_MOUNTPOINT-2
+ 
++# The loop device is still busy after umount if something else, for example
++# udev, has it open.
++function wait_for_loop_release {
++	local i
++
++	for i in {1..100}; do
++		[ -z "$($TS_CMD_LOSETUP --associated "$IMG")" ] && return
++		sleep 0.1
++	done
++}
++
+ echo "second should fail" >>$TS_OUTPUT
+ $TS_CMD_MOUNT -oloop "$IMG" "$TS_MOUNTPOINT-1" >> $TS_OUTPUT 2>> $TS_ERRLOG
+ $TS_CMD_MOUNT -oloop,offset=$OFFSET "$IMG" "$TS_MOUNTPOINT-2" 2>&1 \
+        | sed 's/:.*:/: <target>/; s/for .*/for <source>/' >> $TS_OUTPUT
+ $TS_CMD_UMOUNT "$TS_MOUNTPOINT-1" >> $TS_OUTPUT 2>> $TS_ERRLOG
++wait_for_loop_release
+ 
+ echo "should succeed" >>$TS_OUTPUT
+ $TS_CMD_MOUNT -oloop,sizelimit=$OFFSET "$IMG" "$TS_MOUNTPOINT-1" >> $TS_OUTPUT 2>> $TS_ERRLOG
