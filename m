Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13112.1796999340290961117
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 06:29:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=cRQd17Pd;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id ABBC11A1A4E
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 14:28:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7D43260223
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 14:28:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A5A311ED084B;
	Fri, 11 Dec 2026 15:28:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796999338; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=e32ItJfgxNY6nRTl7iZ+OzbS72yKDbIf5Q8B+swnsZg=;
	b=cRQd17Pd/NYY/I+RbuFaEyHKypADu5K+OZoc+VpMTX7SpJIeLI504iOYmexaGLKB8lzN1P
	+brV8V30IiV3If6BAjuzvAl7Qe5NWjXAl59S8gUnSDUy9LtZXvJVBM1D+uObK/LnhDpn2I
	GRhIzfG/fAFNVjFMlzptSE7Npwm2cj0FtSN3dEJKB3iiqjsdHH2yb7GjM8NcNnXS9z4qEf
	sv0L/p1+pgr+458hvIApxmmEyZWItHa5wlYwMaazr5njkyVv7PVjqvAHZXOHlI+JgaLW98
	scXMxFedOoHltWmRU+m3PyS9yWEmypU7bBZSxvXyMs+AUbUsIt2bXtxM4ZtsqQ==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Fri, 11 Dec 2026 15:28:45 +0100
Subject: [PATCH] lib: terminal: Store start time before communicate()
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mathieu-b16301-v1-1-0f1634265ce4@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAJwIHGsC/x3MQQ5AMBBA0as0s9bEtFHqKmJRDJ2FkhaRiLtrL
 N/i/wcSRaYErXgg0sWJt5CBhYDRu7CQ5CkbVKkMKkS5usMznXJAo0uUxprKNrXCymnI0R5p5vs
 fdv37fhzy3l1gAAAA
X-Change-ID: 20261211-mathieu-b16301-6965987215a3
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796999337; l=1617;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=4pRjSvQBV3ICpLyNrUbGkmuvQCukOXkXeq7rlWGx058=;
 b=e8SfhDolMn5LL0UNb8JqWe5dwgck+5WEzluUeqNkWLA7LcRzIY8Zzg8XdYO7OjSEheWf3ChWW
 ++gxakWqFebDJB5avUTkRpJpWrP7oLJ2NAB4us12OHOD1eR/WSx+Y2T
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 14:29:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252635

Terminals process might or might not detach from the starting shell
while running. The current code works well when the terminal does
detach, as communicate() will return quickly, but does not work
correctly when the terminal keeps attached: the stored start_time is
actually the time when the terminal was quit, resulting in a "stopped
after only 0.00s" warning.

Store start_time before communicate(), so we support both cases.

[YOCTO #16301]

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 meta/lib/oe/terminal.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/lib/oe/terminal.py b/meta/lib/oe/terminal.py
index f762ef6c8c75..965b46a7560c 100644
--- a/meta/lib/oe/terminal.py
+++ b/meta/lib/oe/terminal.py
@@ -245,13 +245,13 @@ def spawn(name, sh_cmd, title=None, env=None, d=None):
     try:
         sh_cmd = bb.utils.which(os.getenv('PATH'), "oe-gnome-terminal-phonehome") + " " + pidfile + " " + sh_cmd
         pipe = terminal(sh_cmd, title, env, d)
+        start_time = time.time()
         output = pipe.communicate()[0]
         if output:
             output = output.decode("utf-8")
         if pipe.returncode != 0:
             raise ExecutionError(sh_cmd, pipe.returncode, output)
 
-        start_time = time.time()
         while os.stat(pidfile).st_size <= 0:
             time.sleep(0.01)
             continue

---
base-commit: 1e67321f4f1cffca310e4dbddaaa2674f4acc62e
change-id: 20261211-mathieu-b16301-6965987215a3

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

