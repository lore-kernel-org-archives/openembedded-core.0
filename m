Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2364.1796365644305899032
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:27:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=khF3Psio;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=YdHZ0IEr;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a23fbc6e83-35d0d951-a787-4b0a-b473-5de8f2d91318-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796365643;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=Axdb39vkmHMyeLMLAESDRHQrRPYky5OE1GSJpm4glJs=;
	b=khF3PsioJSow4CyrCJJjCSPV4kuK3PnDpBaCy7C+NBWh4+0c6URM7bMGaOSTfdzN
	aQLZBS/d/mCnkIAvRgH6lsAk45YdKLLEHcTmIu+xDo98c3yTM60TKqtj916GGKHCM63
	4ykw8sIfm5Ug0CJGDTqmE+T9VU6QZ5QbMPF1mkpA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796365643;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=Axdb39vkmHMyeLMLAESDRHQrRPYky5OE1GSJpm4glJs=;
	b=YdHZ0IErdS4glD5ATtUoICUZBuKEegE9xeSbRLNsQXriNUGG2wftsOyNpv3A3/uI
	5s+nHB16n/4qFK5yXW2DbZ3gUQhA6i3g0jKcQyQ88ceL0kcIdoUZNfWJubiyMNFIh5c
	RdGRPlaLJw+KuX3Caz6Hz/1NiUW3aWuFCHMK3HvQ=
Content-Type: multipart/mixed; boundary="===============7588164773809619384=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] pipewire: upgrading to 1.6.12 SUCCEEDED
Message-ID: <010101a23fbc6e83-35d0d951-a787-4b0a-b473-5de8f2d91318-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 06:27:23 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 06:27:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251936

--===============7588164773809619384==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *pipewire* to *1.6.12* has Succeeded.

Next steps:
    - apply the patch: git am 0001-pipewire-upgrade-1.6.11-1.6.12.patch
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
From 074891b9b62727d731b316be16f68f0b9efddc9c Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 06:27:12 +0000
Subject: [PATCH] pipewire: upgrade 1.6.11 -> 1.6.12

# PipeWire 1.6.12 (2026-11-26)

This is a bugfix release that is API and ABI compatible with the previous
1.6.x releases.

## Highlights
  - Improve v4l2 error handling and compatibility.
  - Fix some thread issues in JACK.
  - Improve link permission checks.
  - Various small fixes and improvements.

## PipeWire
  - Fix race in quick start/stop of thread and data loop.
  - Improve permission checks on links.
  - An empty config file no longer causes a warning.
  - Fix a potential crash when globals are destroyed because of
    permission changes.

## Modules
  - Avoid potential crash when fd allocation fails in client-node.

## SPA
  - Do some extra checks in v4l2 for buggy drivers.
  - Fix v4l2 property enumeration.
  - Add libcamera 0.8 compatibility.
  - Improve v4l2 compatibility and handle errors better.

## pulse-server
  - Don't use monitor nodes as a default source.
  - Avoid updating private pipewire properties.
  - Avoid ringbuffer wraparounds.

## GStreamer
  - Improve format parsing and enumeration.
  - Avoid some deadlocks and add locks where needed.
  - Fixes for 32-bit architectures.
  - Fix potential crash in device probing.

## ALSA
  - Handle server disconnect errors better and avoid memory leak.

## JACK
  - Avoid deadlock in shutdown.
  - Respect thread creator for event queues. Fixes crashes in WINE.

Older versions:
---
 .../0001-pipewire-compress-offload.patch      | 73 +++++++++----------
 ...-acp-compat.h-p-is-already-const-do-.patch |  2 +-
 ...a-libcamera-device-0.8-compatibility.patch | 50 -------------
 ...{pipewire_1.6.11.bb => pipewire_1.6.12.bb} | 10 +--
 4 files changed, 41 insertions(+), 94 deletions(-)
 delete mode 100644 meta/recipes-multimedia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch
 rename meta/recipes-multimedia/pipewire/{pipewire_1.6.11.bb => pipewire_1.6.12.bb} (98%)

diff --git a/meta/recipes-multimedia/pipewire/pipewire/0001-pipewire-compress-offload.patch b/meta/recipes-multimedia/pipewire/pipewire/0001-pipewire-compress-offload.patch
index 8a884d64cd..1a17e5a70e 100644
--- a/meta/recipes-multimedia/pipewire/pipewire/0001-pipewire-compress-offload.patch
+++ b/meta/recipes-multimedia/pipewire/pipewire/0001-pipewire-compress-offload.patch
@@ -1,4 +1,4 @@
-From 345e4b033c2ff69ab7aa02a123f6041b878f7fb9 Mon Sep 17 00:00:00 2001
+From 405d4e4c050c8d705339ec8052d89de1c51f3885 Mon Sep 17 00:00:00 2001
 From: Harsh Rai <harsh.rai@oss.qualcomm.com>
 Date: Tue, 16 Jun 2026 19:21:37 +0530
 Subject: [PATCH] pulse: enable MP3 compressed offload via Pulse
@@ -19,7 +19,7 @@ Signed-off-by: Harsh Rai <harsh.rai@oss.qualcomm.com>
  create mode 100644 src/modules/module-protocol-pulse/modules/module-compress-offload-sink.c
 
 diff --git a/src/modules/meson.build b/src/modules/meson.build
-index 59f46ae..900871d 100644
+index 59f46ae13..900871dac 100644
 --- a/src/modules/meson.build
 +++ b/src/modules/meson.build
 @@ -324,6 +324,8 @@ pipewire_module_protocol_pulse_sources = [
@@ -33,7 +33,7 @@ index 59f46ae..900871d 100644
    'module-protocol-pulse/modules/module-echo-cancel.c',
 diff --git a/src/modules/module-protocol-pulse/modules/module-compress-offload-forwarder.c b/src/modules/module-protocol-pulse/modules/module-compress-offload-forwarder.c
 new file mode 100644
-index 0000000..33054e4
+index 000000000..33054e4ba
 --- /dev/null
 +++ b/src/modules/module-protocol-pulse/modules/module-compress-offload-forwarder.c
 @@ -0,0 +1,649 @@
@@ -688,7 +688,7 @@ index 0000000..33054e4
 +};
 diff --git a/src/modules/module-protocol-pulse/modules/module-compress-offload-sink.c b/src/modules/module-protocol-pulse/modules/module-compress-offload-sink.c
 new file mode 100644
-index 0000000..243cc8e
+index 000000000..243cc8e8b
 --- /dev/null
 +++ b/src/modules/module-protocol-pulse/modules/module-compress-offload-sink.c
 @@ -0,0 +1,293 @@
@@ -986,23 +986,23 @@ index 0000000..243cc8e
 +	.data_size  = sizeof(struct module_compress_offload_sink_data),
 +};
 diff --git a/src/modules/module-protocol-pulse/pulse-server.c b/src/modules/module-protocol-pulse/pulse-server.c
-index eb3233b..61f0dfb 100644
+index 8321fe703..d9d69de56 100644
 --- a/src/modules/module-protocol-pulse/pulse-server.c
 +++ b/src/modules/module-protocol-pulse/pulse-server.c
-@@ -84,6 +84,9 @@ struct temporary_move_data {
+@@ -85,6 +85,9 @@ struct temporary_move_data {
  	uint8_t used:1;
  };
-
+ 
 +/* Buffer size used for compress-offload streams (frame_size == 1). */
 +#define COMPRESS_OFFLOAD_BUF_SIZE  16484u
 +
  static struct sample *find_sample(struct impl *impl, uint32_t index, const char *name)
  {
  	union pw_map_item *item;
-@@ -1199,10 +1202,18 @@ static const struct spa_pod *get_buffers_param(struct stream *s,
+@@ -1200,10 +1203,18 @@ static const struct spa_pod *get_buffers_param(struct stream *s,
  	blocks = 1;
  	stride = s->frame_size;
-
+ 
 +	/* compressed offload uses byte granularity */
 +	if (s->frame_size == 1) {
 +		size = COMPRESS_OFFLOAD_BUF_SIZE;
@@ -1011,17 +1011,17 @@ index eb3233b..61f0dfb 100644
 +	}
 +
  	size = defs->quantum_limit * s->frame_size;
-
+ 
  	pw_log_info("[%s] stride %d size %u", s->client->name, stride, size);
-
+ 
 +build_buffers_param:
  	param = spa_pod_builder_add_object(b,
  			SPA_TYPE_OBJECT_ParamBuffers, SPA_PARAM_Buffers,
  			SPA_PARAM_BUFFERS_buffers, SPA_POD_CHOICE_RANGE_Int(MIN_BUFFERS,
-@@ -1228,6 +1239,23 @@ static void stream_param_changed(void *data, uint32_t id, const struct spa_pod *
+@@ -1229,6 +1240,23 @@ static void stream_param_changed(void *data, uint32_t id, const struct spa_pod *
  	if (id != SPA_PARAM_Format || param == NULL)
  		return;
-
+ 
 +	/* For compress-offload streams, force byte-granularity regardless
 +	 * of negotiated format (we connect with S16LE but data is compressed). */
 +	{
@@ -1042,20 +1042,20 @@ index eb3233b..61f0dfb 100644
  	if ((res = format_parse_param(param, false, &stream->ss, &stream->map, NULL, NULL)) < 0) {
  		pw_stream_set_error(stream->stream, res, "format not supported");
  		return;
-@@ -1243,6 +1271,9 @@ static void stream_param_changed(void *data, uint32_t id, const struct spa_pod *
+@@ -1244,6 +1272,9 @@ static void stream_param_changed(void *data, uint32_t id, const struct spa_pod *
  		return;
  	}
  	stream->rate = stream->ss.rate;
 +stream_param_format_done:
 +	pw_log_debug("[%s] stream param done: frame_size=%u rate=%u ss.format=%u",
 +			stream->client->name, stream->frame_size, stream->rate, stream->ss.format);
-
+ 
  	if (stream->create_tag != SPA_ID_INVALID) {
  		struct pw_manager_object *peer;
-@@ -1583,6 +1614,98 @@ static void log_format_info(struct impl *impl, enum spa_log_level level, struct
+@@ -1603,6 +1634,98 @@ static void log_format_info(struct impl *impl, enum spa_log_level level, struct
  				impl, it->key, it->value);
  }
-
+ 
 +static const struct spa_pod *build_compress_offload_format(struct spa_pod_builder *b,
 +		uint32_t id, const struct pw_properties *props, uint32_t *rate)
 +{
@@ -1151,7 +1151,7 @@ index eb3233b..61f0dfb 100644
  static int do_create_playback_stream(struct client *client, uint32_t command, uint32_t tag, struct message *m)
  {
  	struct impl *impl = client->impl;
-@@ -1609,7 +1732,8 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
+@@ -1629,7 +1752,8 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
  		muted_set = false,
  		fail_on_suspend = false,
  		relative_volume = false,
@@ -1161,10 +1161,10 @@ index eb3233b..61f0dfb 100644
  	struct volume volume;
  	struct pw_properties *props = NULL;
  	uint8_t n_formats = 0;
-@@ -1668,6 +1792,68 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
+@@ -1688,6 +1812,68 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
  	}
  	o = find_device(client, sink_index, sink_name, true, &is_monitor);
-
+ 
 +	if (o != NULL) {
 +		const struct pw_node_info *ninfo = o->info;
 +		const struct spa_dict *sp = (ninfo && ninfo->props) ? ninfo->props : NULL;
@@ -1230,20 +1230,20 @@ index eb3233b..61f0dfb 100644
  	spa_zero(fix_ss);
  	spa_zero(fix_map);
  	if ((fix_format || fix_rate || fix_channels) && o != NULL) {
-@@ -1715,6 +1901,9 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
+@@ -1735,6 +1921,9 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
  			goto error_protocol;
  	}
-
+ 
 +	compress_offload = pw_properties_parse_bool(
 +			pw_properties_get(props, "compress.offload"));
 +
  	if (client->version >= 21) {
  		if (message_get(m,
  				TAG_U8, &n_formats,
-@@ -1732,7 +1921,9 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
+@@ -1752,7 +1941,9 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
  						TAG_INVALID) < 0)
  					goto error_protocol;
-
+ 
 -				if (n_params < MAX_FORMATS &&
 +				if (compress_offload) {
 +					log_format_info(impl, SPA_LOG_LEVEL_DEBUG, &format);
@@ -1251,7 +1251,7 @@ index eb3233b..61f0dfb 100644
  				    (params[n_params] = format_info_build_param(&b,
  						SPA_PARAM_EnumFormat, &format, &r)) != NULL) {
  					n_params++;
-@@ -1746,7 +1937,23 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
+@@ -1766,7 +1957,23 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
  			}
  		}
  	}
@@ -1275,29 +1275,29 @@ index eb3233b..61f0dfb 100644
 +	} else if (sample_spec_valid(&ss)) {
  		struct sample_spec sfix = ss;
  		struct channel_map mfix = map;
-
-@@ -1770,6 +1977,8 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
+ 
+@@ -1790,6 +1997,8 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
  	if (m->offset != m->length)
  		goto error_protocol;
-
+ 
 +	pw_log_debug("[%s] format check: n_valid=%u n_params=%u compress=%d passthrough=%d",
 +			client->name, n_valid_formats, n_params, compress_offload, passthrough);
  	if (n_valid_formats == 0)
  		goto error_no_formats;
-
-@@ -1806,6 +2015,8 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
+ 
+@@ -1826,6 +2035,8 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
  	flags = 0;
  	if (no_move)
  		flags |= PW_STREAM_FLAG_DONT_RECONNECT;
 +	if (compress_offload)
 +		flags |= PW_STREAM_FLAG_NO_CONVERT;
-
+ 
  	if (sink_name != NULL) {
  		if (o != NULL)
-@@ -1833,14 +2044,35 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
+@@ -1853,14 +2064,35 @@ static int do_create_playback_stream(struct client *client, uint32_t command, ui
  			&stream->stream_listener,
  			&stream_events, stream);
-
+ 
 -	pw_stream_connect(stream->stream,
 -			PW_DIRECTION_OUTPUT,
 -			SPA_ID_INVALID,
@@ -1335,9 +1335,6 @@ index eb3233b..61f0dfb 100644
 +				PW_STREAM_FLAG_MAP_BUFFERS,
 +				params, n_params);
 +	}
-
+ 
  	stream_update_tag_param(stream);
-
---
-2.43.0
-
+ 
diff --git a/meta/recipes-multimedia/pipewire/pipewire/0002-spa-plugins-alsa-acp-compat.h-p-is-already-const-do-.patch b/meta/recipes-multimedia/pipewire/pipewire/0002-spa-plugins-alsa-acp-compat.h-p-is-already-const-do-.patch
index d6fc5866ec..4fb188758d 100644
--- a/meta/recipes-multimedia/pipewire/pipewire/0002-spa-plugins-alsa-acp-compat.h-p-is-already-const-do-.patch
+++ b/meta/recipes-multimedia/pipewire/pipewire/0002-spa-plugins-alsa-acp-compat.h-p-is-already-const-do-.patch
@@ -1,4 +1,4 @@
-From 1a37f445a20e67976c83360ab5830887fffe37e2 Mon Sep 17 00:00:00 2001
+From 929f3fafeccd1f250816b4223842c682f5ec9f1f Mon Sep 17 00:00:00 2001
 From: Rudi Heitbaum <rudi@heitbaum.com>
 Date: Tue, 17 Mar 2026 03:17:15 +1100
 Subject: [PATCH] spa/plugins/alsa/acp/compat.h: p is already const do not
diff --git a/meta/recipes-multimedia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch b/meta/recipes-multimedia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch
deleted file mode 100644
index 1030d6aaaf..0000000000
--- a/meta/recipes-multimedia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 15c4a92ceae560a4e8c6c14b8c338db075860a57 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Barnab=C3=A1s=20P=C5=91cze?= <pobrn@protonmail.com>
-Date: Tue, 27 Oct 2026 21:28:56 +0100
-Subject: [PATCH] spa: libcamera: device: 0.8 compatibility
-
-Version 0.8 of libcamera has incompatible changes, so adjust the code,
-while keeping compatibility with older versions as well.
-
-(cherry picked from commit 54f2f51f5233026e608f8235f5377b9b473918e3)
-
-Upstream-Status: Backport [https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/15c4a92ceae560a4e8c6c14b8c338db075860a57]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- spa/plugins/libcamera/libcamera-device.cpp | 10 ++++++++++
- 1 file changed, 10 insertions(+)
-
-diff --git a/spa/plugins/libcamera/libcamera-device.cpp b/spa/plugins/libcamera/libcamera-device.cpp
-index 0aeaed855..c6b6106bc 100644
---- a/spa/plugins/libcamera/libcamera-device.cpp
-+++ b/spa/plugins/libcamera/libcamera-device.cpp
-@@ -28,6 +28,7 @@
- 
- #include <libcamera/camera.h>
- #include <libcamera/property_ids.h>
-+#include <libcamera/version.h>
- 
- using namespace libcamera;
- 
-@@ -69,12 +70,21 @@ const char *cameraLoc(const Camera& camera)
- {
- 	if (auto location = camera.properties().get(properties::Location)) {
- 		switch (location.value()) {
-+#if LIBCAMERA_VERSION_MAJOR > 0 || (LIBCAMERA_VERSION_MAJOR == 0 && LIBCAMERA_VERSION_MINOR >= 8)
-+		case properties::LocationFront:
-+			return "front";
-+		case properties::LocationBack:
-+			return "back";
-+		case properties::LocationExternal:
-+			return "external";
-+#else
- 		case properties::CameraLocationFront:
- 			return "front";
- 		case properties::CameraLocationBack:
- 			return "back";
- 		case properties::CameraLocationExternal:
- 			return "external";
-+#endif
- 		}
- 	}
- 
diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
similarity index 98%
rename from meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
rename to meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
index 5fe4f3cb90..f28591a232 100644
--- a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
+++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
@@ -12,12 +12,12 @@ LIC_FILES_CHKSUM = " \
 
 DEPENDS = "dbus"
 
-SRCREV = "4287f31510771fc999f8a58a024c81ca10b8d55f"
+SRCREV = "d3069f761fe7d6e54980d55d59de22ce8cdf6bb4"
 BRANCH = "${@oe.utils.trim_version('${PV}', 2)}"
-SRC_URI = "git://gitlab.freedesktop.org/pipewire/pipewire.git;branch=${BRANCH};protocol=https;tag=${PV}"
-SRC_URI += "file://0001-pipewire-compress-offload.patch"
-SRC_URI += "file://0002-spa-plugins-alsa-acp-compat.h-p-is-already-const-do-.patch"
-SRC_URI += "file://0003-spa-libcamera-device-0.8-compatibility.patch"
+SRC_URI = "git://gitlab.freedesktop.org/pipewire/pipewire.git;branch=${BRANCH};protocol=https;tag=${PV} \
+           file://0001-pipewire-compress-offload.patch \
+           file://0002-spa-plugins-alsa-acp-compat.h-p-is-already-const-do-.patch \
+           "
 
 inherit meson pkgconfig systemd gettext useradd
 
-- 
2.47.1


--===============7588164773809619384==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-af72bc3a68e13c05d66c1668c85abe03cfb79f7a"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:af72bc3a68e13c05d66c1668c85abe03cfb79f7a"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 809 Local 640 Mirrors 0 Missed 169 Current 413 (79% match, 86% complete)
done.
Removing 2 stale sstate objects for arch allarch...done.
NOTE: Executing Tasks
NOTE: Running setscene task 464 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_populate_lic_setscene)
NOTE: Running setscene task 512 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 532 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 546 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/iso-codes/iso-codes_4.20.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 548 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 551 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 553 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 565 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 568 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 585 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe iso-codes-4.20.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe pipewire-1.6.12-r0: task do_populate_lic_setscene: Started
NOTE: recipe readline-8.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe cairo-1.18.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 593 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 594 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_create_spdx_setscene)
NOTE: recipe iso-codes-4.20.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_populate_lic_setscene: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 598 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe cairo-1.18.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 599 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_create_spdx_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 600 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 601 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb:do_create_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 602 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 603 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 604 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 605 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 606 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 607 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 630 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/iso-codes/iso-codes_4.20.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 632 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 636 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 638 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libglu-2_9.0.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe pixman-1_0.46.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe fontconfig-2.18.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe cairo-1.18.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe mesa-2_26.2.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe iso-codes-4.20.1-r0: task do_packagedata_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sbc-2.2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 639 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_packagedata_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 641 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe pixman-1_0.46.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 648 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata_setscene)
NOTE: Running setscene task 661 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 663 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx_setscene)
NOTE: recipe cairo-1.18.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe fontconfig-2.18.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe mesa-2_26.2.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 665 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe sbc-2.2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 668 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 674 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 676 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 678 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 680 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_create_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 681 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_create_spdx_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 682 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_packagedata_setscene)
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 683 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_create_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_packagedata_setscene: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe readline-8.3-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe pango-1.58.2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_packagedata_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 684 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_create_spdx_setscene)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 686 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libsndfile1-1.2.2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 687 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 689 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 692 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe pango-1.58.2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 694 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 697 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 698 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_create_spdx_setscene)
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 699 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 700 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 702 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 703 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libglu-2_9.0.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 704 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx_setscene)
NOTE: recipe libglu-2_9.0.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 705 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_create_spdx_setscene)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 708 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe fontconfig-2.18.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe bluez5-5.88-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe pixman-1_0.46.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxv-1.0.13-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 712 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 715 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland-protocols_1.50.bb:do_create_spdx_setscene)
NOTE: Running setscene task 716 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe freetype-2.15.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 717 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_packagedata_setscene)
NOTE: recipe fontconfig-2.18.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe bluez5-5.88-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 718 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 721 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 722 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_create_spdx_setscene)
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 723 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 724 of 1222 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_populate_sysroot_setscene)
NOTE: recipe pixman-1_0.46.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 725 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 726 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 728 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_recipe_qa_setscene)
NOTE: recipe libtheora-1.2.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 729 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_recipe_qa_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 735 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe wayland-protocols-1.50-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 736 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_create_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_packagedata_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe flac-1.5.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libdrm-2.4.134-r0: task do_create_spdx_setscene: Started
NOTE: recipe pango-1.58.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe iso-codes-4.20.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 737 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_recipe_qa_setscene)
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libical-native-4.0.7-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe wayland-protocols-1.50-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 738 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe flac-1.5.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 739 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_package_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe mesa-2_26.2.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libdrm-2.4.134-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe sbc-2.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe mesa-2_26.2.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sbc-2.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libical-native-4.0.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 740 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 741 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_create_spdx_setscene)
NOTE: Running setscene task 743 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 745 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 746 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 747 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 748 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 749 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 750 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 751 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 752 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 754 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 755 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 756 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 758 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_create_spdx_setscene)
NOTE: recipe initscripts-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_create_spdx_setscene: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe kmod-34.3-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_recipe_qa_setscene: Started
NOTE: recipe cairo-1.18.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_create_spdx_setscene: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_package_setscene: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 759 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_create_spdx_setscene)
NOTE: recipe libxext-1_1.3.7-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe kmod-34.3-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 760 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 761 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_create_spdx_setscene)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 762 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 763 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 766 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 768 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_create_spdx_setscene)
NOTE: Running setscene task 769 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 770 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_packagedata_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 771 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 774 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 775 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 776 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 777 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe cairo-1.18.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 779 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_create_spdx_setscene)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_spdx_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe orc-0.4.44-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libdrm-2.4.134-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_create_spdx_setscene: Started
NOTE: recipe libical-4.0.7-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libxv-1.0.13-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtheora-1.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bluez5-5.88-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe harfbuzz-15.2.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 781 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 783 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 785 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_recipe_qa_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libical-4.0.7-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 786 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 787 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 789 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 790 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 791 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 794 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_recipe_qa_setscene)
NOTE: recipe bluez5-5.88-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 795 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 796 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 797 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata_setscene)
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 800 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_recipe_qa_setscene)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 801 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 802 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_recipe_qa_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libical-4.0.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Started
NOTE: recipe kmod-34.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe orc-0.4.44-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 805 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxft-1_2.3.9-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 806 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 807 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libical-4.0.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 808 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_packagedata_setscene)
NOTE: Running setscene task 809 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 810 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_recipe_qa_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 811 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_create_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 813 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 814 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 815 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 816 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 818 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_packagedata_setscene)
NOTE: recipe kmod-34.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 819 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 821 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 822 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe freetype-2.15.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe cairo-1.18.6-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxml2-2.15.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe flac-1.5.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe mesa-2_26.2.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe mesa-2_26.2.4-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 823 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_spdx_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 825 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 827 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_recipe_qa_setscene)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libglu-2_9.0.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libcap-ng-0.9.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 829 of 1222 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 830 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_create_spdx_setscene)
NOTE: Running setscene task 831 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 832 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 833 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 834 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe cairo-1.18.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 837 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 839 of 1222 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_populate_sysroot_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 840 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 841 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 842 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libvorbis-1.3.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libical-native-4.0.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe fontconfig-2.18.3-r0: task do_packagedata_setscene: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 843 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_recipe_qa_setscene)
NOTE: recipe mesa-2_26.2.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 844 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_recipe_qa_setscene)
NOTE: recipe icu-79.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe mesa-2_26.2.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 847 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 849 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libxext-1_1.3.7-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vala-native-0.56.19-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 850 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 851 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_recipe_qa_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 853 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libical-native-4.0.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 854 of 1222 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe icu-79.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 855 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 856 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_create_recipe_spdx_setscene)
NOTE: recipe vala-0.56.19-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 857 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 858 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 859 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxft-1_2.3.9-r0: task do_recipe_qa_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe fontconfig-2.18.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 860 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 861 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe pixman-1_0.46.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe harfbuzz-15.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libogg-1.3.6-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 862 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_create_spdx_setscene)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 864 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_spdx_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe fontconfig-2.18.3-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 865 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 866 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_create_recipe_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe icu-native-79.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 867 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx_setscene: Started
NOTE: recipe vala-native-0.56.19-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 868 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_spdx_setscene)
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 870 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_packagedata_setscene)
NOTE: recipe libogg-1.3.6-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 871 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 873 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 874 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 875 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 876 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_packagedata_setscene)
NOTE: recipe pixman-1_0.46.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 877 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_spdx_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 878 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe pixman-1_0.46.4-r0: task do_packagedata_setscene: Started
NOTE: recipe fontconfig-2.18.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 879 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 880 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_recipe_qa_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 881 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_packagedata_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 882 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_packagedata_setscene)
NOTE: Running setscene task 883 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 884 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 885 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_populate_sysroot_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 886 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_populate_sysroot_setscene)
NOTE: recipe pixman-1_0.46.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxml2-2.15.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 887 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_create_spdx_setscene)
NOTE: recipe libogg-1.3.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 888 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_recipe_qa_setscene)
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_packagedata_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_packagedata_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 890 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 891 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 892 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_spdx_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libogg-1.3.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 893 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xrandr-1_1.5.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxml2-2.15.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 894 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_recipe_qa_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 895 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_recipe_qa_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 896 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 898 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_packagedata_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe icu-native-79.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 899 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_spdx_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 901 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 904 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 906 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 909 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 910 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_packagedata_setscene)
NOTE: recipe xrandr-1_1.5.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 911 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_populate_sysroot_setscene)
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 912 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 913 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_packagedata_setscene)
NOTE: recipe cairo-1.18.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libdrm-2.4.134-r0: task do_packagedata_setscene: Started
NOTE: recipe vala-0.56.19-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 914 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 915 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_populate_sysroot_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 916 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_populate_sysroot_setscene)
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe cairo-1.18.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 917 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe freetype-2.15.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 919 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_packagedata_setscene)
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 920 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libdrm-2.4.134-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 921 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_packagedata_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 922 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 923 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_recipe_qa_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libdrm-2.4.134-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 924 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 926 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xrandr-1_1.5.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 927 of 1222 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_recipe_qa_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 928 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_spdx_setscene)
NOTE: recipe libxshmfence-1.3.3-r0: task do_packagedata_setscene: Started
NOTE: recipe freetype-2.15.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 929 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 931 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe freetype-2.15.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 932 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_recipe_spdx_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 933 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 934 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe mesa-2_26.2.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 935 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 936 of 1222 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 937 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb:do_recipe_qa_setscene)
NOTE: recipe vala-native-0.56.19-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 939 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_recipe_qa_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 940 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_packagedata_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 941 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_populate_sysroot_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 942 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe mesa-2_26.2.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 943 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 944 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_spdx_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vala-native-0.56.19-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 945 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 946 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 949 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_recipe_qa_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe fontconfig-2.18.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 950 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_spdx_setscene)
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_packagedata_setscene: Started
NOTE: recipe icu-native-79.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 953 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 955 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 956 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 957 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_populate_sysroot_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe fontconfig-2.18.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 959 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 960 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_packagedata_setscene)
NOTE: recipe pixman-1_0.46.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe icu-native-79.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 962 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_populate_sysroot_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 963 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_packagedata_setscene)
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 964 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_recipe_qa_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 965 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 967 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 968 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_recipe_qa_setscene)
NOTE: recipe pixman-1_0.46.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 969 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 971 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_packagedata_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_packagedata_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 973 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_packagedata_setscene)
NOTE: Running setscene task 974 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 975 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 976 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_packagedata_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_packagedata_setscene: Started
NOTE: recipe freetype-2.15.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 977 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 978 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 980 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 981 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 982 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_populate_sysroot_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 985 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_packagedata_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 987 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 990 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 991 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 992 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 995 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 996 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 998 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_recipe_qa_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 999 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_recipe_qa_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libdrm-2.4.134-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_recipe_qa_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1001 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_recipe_qa_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 1002 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1006 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1009 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_packagedata_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1012 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_packagedata_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpciaccess-0.19-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libdrm-2.4.134-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1013 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_recipe_qa_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1015 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1016 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1017 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_packagedata_setscene)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1018 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_populate_sysroot_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1020 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1021 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_packagedata_setscene)
NOTE: recipe libxshmfence-1.3.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1023 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_packagedata_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1024 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1026 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_recipe_qa_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_packagedata_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1027 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1028 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_recipe_qa_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxml2-2.15.4-r0: task do_packagedata_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1029 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1031 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_recipe_qa_setscene)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1034 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_populate_sysroot_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1036 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_recipe_qa_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1037 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_packagedata_setscene)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1039 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_recipe_qa_setscene)
NOTE: recipe libxext-1_1.3.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1041 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_recipe_qa_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1043 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxml2-2.15.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1044 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1046 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1047 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_recipe_qa_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1049 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_packagedata_setscene)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1050 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 1051 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 1052 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 1053 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 1054 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1055 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_packagedata_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxext-1_1.3.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1056 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1057 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1058 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1059 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1060 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1061 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1062 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_populate_sysroot_setscene)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1063 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1064 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1066 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1070 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_populate_sysroot_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1074 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1076 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1077 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 1078 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_recipe_qa_setscene)
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1079 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1080 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1081 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1082 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_packagedata_setscene)
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Succeeded
WARNING: Logfile for failed setscene task is /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/xz/5.8.4/temp/log.do_packagedata_setscene.3741635
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1083 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_populate_sysroot_setscene)
WARNING: Setscene task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_packagedata_setscene) failed with exit code '1' - real task will be run instead
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1084 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 1085 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1086 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_packagedata_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxml2-2.15.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1088 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1089 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libcap-ng-0.9.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1090 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 1093 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_populate_sysroot_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1094 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1095 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_packagedata_setscene)
NOTE: Running setscene task 1099 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1100 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1101 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1102 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1104 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1105 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1106 of 1222 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.0.bb:do_populate_sysroot_setscene)
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1109 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1111 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1113 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1114 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_package_setscene)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1117 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1119 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_recipe_qa_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1120 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_recipe_qa_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gtk-doc-native-1.37.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1121 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1122 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1128 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1129 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_recipe_qa_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1132 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_packagedata_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1134 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1135 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1136 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1138 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_packagedata_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_package_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gtk-doc-native-1.37.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1139 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1140 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_populate_sysroot_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1143 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1144 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1145 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1146 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_populate_sysroot_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1147 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1148 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 1149 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_populate_sysroot_setscene)
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1150 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_packagedata_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1151 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1152 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_populate_sysroot_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1154 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_recipe_qa_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1155 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1160 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_recipe_qa_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1162 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_recipe_qa_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libcap-ng-0.9.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1165 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_recipe_qa_setscene)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1169 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1170 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_packagedata_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1172 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_recipe_qa_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1173 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1175 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_recipe_qa_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1093 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: Running task 1110 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_fetch)
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1163 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_fetch)
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1236 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_fetch)
NOTE: Running task 1238 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_fetch)
NOTE: Running task 1247 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_fetch)
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: Running task 1262 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_fetch)
NOTE: Running task 1269 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_fetch)
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: Running task 1271 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_fetch)
NOTE: Running task 1278 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_fetch)
NOTE: Running task 1287 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: Running task 1288 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1289 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_recipe_qa)
NOTE: Running task 1291 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_recipe_qa)
NOTE: Running task 1292 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_fetch)
NOTE: recipe icu-79.1-r0: task do_fetch: Started
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_fetch: Started
NOTE: Running setscene task 1178 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-2.78-r0: task do_fetch: Succeeded
NOTE: Running task 1294 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_unpack)
NOTE: recipe libogg-1.3.6-r0: task do_fetch: Started
NOTE: recipe readline-8.3-r0: task do_fetch: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_fetch: Started
NOTE: recipe libical-4.0.7-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe vala-0.56.19-r0: task do_fetch: Started
NOTE: recipe eudev-3.3.0-r0: task do_fetch: Started
NOTE: recipe libdaemon-0.14-r0: task do_recipe_qa: Started
NOTE: recipe libogg-1.3.6-r0: task do_fetch: Succeeded
NOTE: recipe kmod-34.3-r0: task do_fetch: Started
NOTE: Running task 1295 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_unpack)
NOTE: recipe bluez5-5.88-r0: task do_fetch: Started
NOTE: recipe readline-8.3-r0: task do_fetch: Succeeded
NOTE: recipe kmod-34.3-r0: task do_fetch: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_recipe_qa: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: recipe libical-4.0.7-r0: task do_fetch: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_fetch: Succeeded
NOTE: Running task 1296 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_unpack)
NOTE: Running task 1298 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: Running task 1299 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_unpack)
NOTE: Running task 1300 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_unpack)
NOTE: recipe libcap-2.78-r0: task do_unpack: Started
NOTE: Running task 1320 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_unpack)
NOTE: recipe vala-0.56.19-r0: task do_fetch: Succeeded
NOTE: recipe bluez5-5.88-r0: task do_fetch: Succeeded
NOTE: Running task 1333 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_write_config)
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_fetch: Succeeded
NOTE: Running task 1358 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_unpack)
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libogg-1.3.6-r0: task do_unpack: Started
NOTE: recipe libcap-2.78-r0: task do_unpack: Succeeded
NOTE: Running task 1380 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_patch)
NOTE: Running task 1383 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_unpack)
NOTE: Running task 1384 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_recipe_qa)
NOTE: Running task 1385 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_unpack)
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe readline-8.3-r0: task do_unpack: Started
NOTE: recipe libical-4.0.7-r0: task do_unpack: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_unpack: Started
NOTE: recipe libogg-1.3.6-r0: task do_unpack: Succeeded
NOTE: recipe kmod-34.3-r0: task do_unpack: Started
NOTE: Running task 1386 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_write_config: Started
NOTE: Running task 1388 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe eudev-3.3.0-r0: task do_unpack: Started
NOTE: recipe libdaemon-0.14-r0: task do_recipe_qa: Succeeded
NOTE: recipe libcap-2.78-r0: task do_patch: Started
NOTE: Running task 1389 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_fetch)
NOTE: recipe vala-0.56.19-r0: task do_unpack: Started
NOTE: recipe lua-5.5.1-r0: task do_recipe_qa: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_recipe_qa: Succeeded
NOTE: recipe readline-8.3-r0: task do_unpack: Succeeded
NOTE: Running task 1390 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_fetch)
NOTE: recipe bluez5-5.88-r0: task do_unpack: Started
NOTE: Running task 1391 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_patch)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_write_config: Succeeded
NOTE: recipe kmod-34.3-r0: task do_unpack: Succeeded
NOTE: recipe libogg-1.3.6-r0: task do_patch: Started
NOTE: Running task 1418 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_fetch)
NOTE: Running task 1419 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe libdaemon-0.14-r0: task do_fetch: Started
NOTE: recipe libcap-2.78-r0: task do_patch: Succeeded
NOTE: recipe libical-4.0.7-r0: task do_unpack: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_fetch: Succeeded
NOTE: Running task 1423 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_patch)
NOTE: recipe readline-8.3-r0: task do_patch: Started
NOTE: Running task 1432 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_unpack)
NOTE: recipe avahi-0.9~rc5-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: recipe libvorbis-1.3.7-r0: task do_fetch: Started
NOTE: Running task 1467 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: Running task 1471 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_write_config)
NOTE: recipe libogg-1.3.6-r0: task do_patch: Succeeded
NOTE: recipe kmod-34.3-r0: task do_patch: Started
NOTE: Running task 1482 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_fetch)
NOTE: recipe eudev-3.3.0-r0: task do_unpack: Succeeded
NOTE: recipe libvorbis-1.3.7-r0: task do_fetch: Succeeded
NOTE: Running task 1483 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_patch)
NOTE: Running task 1485 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_unpack)
NOTE: recipe lua-5.5.1-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1486 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_fetch)
NOTE: recipe libdaemon-0.14-r0: task do_unpack: Started
NOTE: recipe libical-4.0.7-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe libdaemon-0.14-r0: task do_unpack: Succeeded
NOTE: recipe bluez5-5.88-r0: task do_unpack: Succeeded
NOTE: Running task 1487 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_patch)
NOTE: Running task 1488 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_patch)
NOTE: recipe kmod-34.3-r0: task do_write_config: Started
NOTE: recipe flac-1.5.0-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: recipe kmod-34.3-r0: task do_patch: Succeeded
NOTE: Running task 1489 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: recipe eudev-3.3.0-r0: task do_patch: Started
NOTE: Running task 1503 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_fetch)
NOTE: recipe libvorbis-1.3.7-r0: task do_unpack: Started
NOTE: recipe flac-1.5.0-r0: task do_fetch: Succeeded
NOTE: recipe kmod-34.3-r0: task do_write_config: Succeeded
NOTE: Running task 1504 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_fetch)
NOTE: recipe lua-5.5.1-r0: task do_fetch: Started
NOTE: Running task 1520 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_fetch)
NOTE: recipe libical-4.0.7-r0: task do_patch: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_package_setscene: Succeeded
NOTE: Running task 1522 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_generate_toolchain_file)
NOTE: recipe libdaemon-0.14-r0: task do_patch: Started
NOTE: Running setscene task 1179 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot_setscene)
NOTE: recipe lua-5.5.1-r0: task do_fetch: Succeeded
NOTE: Running setscene task 1180 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: recipe bluez5-5.88-r0: task do_patch: Started
NOTE: recipe libtheora-1.2.0-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe libxv-1.0.13-r0: task do_fetch: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_unpack: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_unpack: Succeeded
NOTE: recipe libsndfile1-1.2.2-r0: task do_fetch: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1181 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: recipe readline-8.3-r0: task do_patch: Succeeded
NOTE: Running setscene task 1183 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_recipe_qa_setscene)
NOTE: recipe libtheora-1.2.0-r0: task do_fetch: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_unpack: Succeeded
NOTE: Running task 1523 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_patch)
NOTE: Running task 1524 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_patch)
NOTE: recipe libical-4.0.7-r0: task do_generate_toolchain_file: Started
NOTE: Running task 1526 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_unpack)
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxv-1.0.13-r0: task do_fetch: Succeeded
NOTE: Running task 1527 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_patch)
NOTE: recipe libsndfile1-1.2.2-r0: task do_fetch: Succeeded
NOTE: Running task 1550 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_unpack)
NOTE: recipe libical-4.0.7-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libdaemon-0.14-r0: task do_patch: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1617 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_deploy_source_date_epoch)
NOTE: recipe vala-0.56.19-r0: task do_patch: Started
NOTE: recipe lua-5.5.1-r0: task do_unpack: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_patch: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_patch: Started
NOTE: Running task 1662 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_unpack)
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1185 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_recipe_qa_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1663 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_unpack)
NOTE: recipe flac-1.5.0-r0: task do_unpack: Started
NOTE: recipe lua-5.5.1-r0: task do_unpack: Succeeded
NOTE: Running task 1664 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_patch)
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bluez5-5.88-r0: task do_patch: Succeeded
NOTE: Running task 1671 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_fetch)
NOTE: Running setscene task 1187 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 1189 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libdaemon-0.14-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtheora-1.2.0-r0: task do_unpack: Started
NOTE: recipe vala-0.56.19-r0: task do_patch: Succeeded
NOTE: Running setscene task 1190 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe libxv-1.0.13-r0: task do_unpack: Started
NOTE: recipe eudev-3.3.0-r0: task do_patch: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_patch: Started
NOTE: Running task 1678 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_recipe_qa)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_fetch: Started
NOTE: recipe flac-1.5.0-r0: task do_unpack: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_unpack: Succeeded
NOTE: Running task 1679 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_patch)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: Running task 1680 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_patch)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_patch: Succeeded
NOTE: Running task 1681 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_fetch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_fetch: Succeeded
NOTE: Running task 1682 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_fetch)
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_unpack: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_recipe_qa: Started
NOTE: Running task 1683 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot)
NOTE: Running task 1684 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_patch)
NOTE: recipe lua-5.5.1-r0: task do_patch: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_patch: Started
NOTE: recipe libxv-1.0.13-r0: task do_patch: Started
NOTE: Running task 1690 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_deploy_source_date_epoch)
NOTE: Running task 1691 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_unpack)
NOTE: recipe libxft-1_2.3.9-r0: task do_fetch: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe harfbuzz-15.2.0-r0: task do_fetch: Started
NOTE: Running task 1706 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_fetch)
NOTE: Running setscene task 1192 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: Running task 1708 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_fetch)
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_fetch: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_patch: Started
NOTE: Running task 1710 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_unpack)
NOTE: recipe libsndfile1-1.2.2-r0: task do_unpack: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_patch: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_deploy_source_date_epoch: Started
NOTE: Running task 1714 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_unpack)
NOTE: recipe libxv-1.0.13-r0: task do_patch: Succeeded
NOTE: Running task 1719 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_recipe_qa)
NOTE: recipe pango-1.58.2-r0: task do_fetch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe orc-0.4.44-r0: task do_fetch: Started
NOTE: recipe orc-0.4.44-r0: task do_fetch: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_patch: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_recipe_qa: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_unpack: Started
NOTE: Running task 1722 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_fetch)
NOTE: Running task 1723 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_fetch)
NOTE: recipe pango-1.58.2-r0: task do_fetch: Succeeded
NOTE: Running task 1724 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_fetch)
NOTE: Running task 1734 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_unpack)
NOTE: recipe libsndfile1-1.2.2-r0: task do_unpack: Succeeded
NOTE: Running task 1735 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_patch)
NOTE: recipe libxft-1_2.3.9-r0: task do_unpack: Started
NOTE: recipe ffmpeg-9.1-r0: task do_recipe_qa: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1194 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: recipe libtheora-1.2.0-r0: task do_patch: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_unpack: Succeeded
NOTE: Running task 1737 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_unpack)
NOTE: Running task 1738 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_patch)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe harfbuzz-15.2.0-r0: task do_fetch: Succeeded
NOTE: recipe libxft-1_2.3.9-r0: task do_unpack: Succeeded
NOTE: Running setscene task 1196 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe sbc-2.2-r0: task do_fetch: Started
NOTE: Running setscene task 1197 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running task 1739 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_unpack)
NOTE: recipe fribidi-1.0.18-r0: task do_fetch: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_fetch: Started
NOTE: recipe pango-1.58.2-r0: task do_unpack: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_fetch: Succeeded
NOTE: recipe libsndfile1-1.2.2-r0: task do_patch: Started
NOTE: recipe sbc-2.2-r0: task do_fetch: Succeeded
NOTE: Running task 1740 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_patch)
NOTE: recipe fribidi-1.0.18-r0: task do_fetch: Succeeded
NOTE: Running task 1752 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_recipe_qa)
NOTE: Running task 1753 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_unpack)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe orc-0.4.44-r0: task do_unpack: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_patch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_unpack: Started
NOTE: recipe lua-5.5.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1757 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_unpack)
NOTE: Running task 1758 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_fetch)
NOTE: recipe libxft-1_2.3.9-r0: task do_patch: Started
NOTE: recipe orc-0.4.44-r0: task do_unpack: Succeeded
NOTE: Running task 1759 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_patch)
NOTE: recipe fribidi-1.0.18-r0: task do_unpack: Started
NOTE: recipe pipewire-1.6.12-r0: task do_recipe_qa: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1199 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 1200 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot unihash changed to 8a33eb8a769d1a4df5978434c2233a97eacebab02c58947da65b8656af48f7e7
NOTE: Running setscene task 1200 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_patch: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_unpack: Succeeded
NOTE: Running task 1762 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_patch)
NOTE: Running task 1763 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_unpack)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_unpack: Started
NOTE: recipe ffmpeg-9.1-r0: task do_fetch: Started
NOTE: recipe orc-0.4.44-r0: task do_patch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxft-1_2.3.9-r0: task do_patch: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_fetch: Succeeded
NOTE: Running setscene task 1202 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1203 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: Running task 1764 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_unpack)
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe fribidi-1.0.18-r0: task do_unpack: Succeeded
NOTE: recipe sbc-2.2-r0: task do_unpack: Started
NOTE: Running task 1765 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_patch)
NOTE: recipe pango-1.58.2-r0: task do_patch: Started
NOTE: recipe pipewire-1.6.12-r0: task do_recipe_qa: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 1766 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_fetch)
NOTE: recipe orc-0.4.44-r0: task do_patch: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_unpack: Started
NOTE: recipe sbc-2.2-r0: task do_unpack: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1774 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_recipe_qa)
NOTE: Running task 1775 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_patch)
NOTE: Running task 1781 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_write_config)
NOTE: Running task 1782 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_write_config)
NOTE: recipe avahi-0.9~rc5-r0: task do_fetch: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1783 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_unpack)
NOTE: Running task 1784 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_write_config)
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_patch: Started
NOTE: Running task 1789 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: recipe pipewire-1.6.12-r0: task do_fetch: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_unpack: Succeeded
NOTE: recipe sbc-2.2-r0: task do_patch: Started
NOTE: Running task 1790 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_patch)
NOTE: recipe libxft-1_2.3.9-r0: task do_write_config: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_recipe_qa: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_write_config: Started
NOTE: recipe fribidi-1.0.18-r0: task do_write_config: Started
NOTE: recipe pango-1.58.2-r0: task do_patch: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_unpack: Started
NOTE: Running task 1796 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_generate_toolchain_file)
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: Running setscene task 1210 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: recipe libxft-1_2.3.9-r0: task do_write_config: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_patch: Succeeded
NOTE: recipe harfbuzz-15.2.0-r0: task do_write_config: Succeeded
NOTE: Running setscene task 1211 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1215 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1216 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: recipe fribidi-1.0.18-r0: task do_write_config: Succeeded
NOTE: recipe sbc-2.2-r0: task do_patch: Succeeded
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_patch: Started
NOTE: Running task 1808 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_deploy_source_date_epoch)
NOTE: Running task 1809 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_write_config)
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_generate_toolchain_file: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_generate_toolchain_file: Succeeded
NOTE: Running task 1811 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_write_config)
NOTE: recipe fribidi-1.0.18-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe pango-1.58.2-r0: task do_write_config: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_fetch: Succeeded
NOTE: Running task 1817 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_unpack)
NOTE: Running task 1837 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_write_config)
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_write_config: Succeeded
NOTE: Running setscene task 1218 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1220 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: Running task 1841 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_create_recipe_spdx)
NOTE: recipe orc-0.4.44-r0: task do_write_config: Started
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe orc-0.4.44-r0: task do_write_config: Succeeded
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_write_config: Started
NOTE: recipe pipewire-1.6.12-r0: task do_unpack: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_recipe_qa: Succeeded
NOTE: recipe libsndfile1-1.2.2-r0: task do_patch: Succeeded
NOTE: Running task 1843 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_write_config)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1847 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_fetch)
NOTE: recipe libogg-1.3.6-r0: task do_create_recipe_spdx: Started
NOTE: Running task 1863 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_write_config)
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1222 of 1222 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_patch: Succeeded
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_write_config: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1913 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_create_recipe_spdx)
NOTE: recipe fribidi-1.0.18-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 1925 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_create_recipe_spdx)
NOTE: Running task 1929 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_create_recipe_spdx)
NOTE: Running task 1931 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_create_recipe_spdx)
NOTE: Running task 1934 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_create_recipe_spdx)
NOTE: recipe pipewire-1.6.12-r0: task do_write_config: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_fetch: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_write_config: Started
NOTE: recipe pipewire-1.6.12-r0: task do_write_config: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_create_recipe_spdx: Started
NOTE: recipe icu-79.1-r0: task do_create_recipe_spdx: Started
NOTE: Running task 1935 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_create_recipe_spdx)
NOTE: recipe wireplumber-0.5.19-r0: task do_write_config: Succeeded
NOTE: recipe kmod-34.3-r0: task do_create_recipe_spdx: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_create_recipe_spdx: Started
NOTE: Setscene tasks completed
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_create_recipe_spdx: Started
NOTE: recipe libogg-1.3.6-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2305 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_prepare_recipe_sysroot)
NOTE: recipe libxft-1_2.3.9-r0: task do_create_recipe_spdx: Started
NOTE: Running task 2309 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2328 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_prepare_recipe_sysroot)
NOTE: recipe wireplumber-0.5.19-r0: task do_fetch: Succeeded
NOTE: Running task 2339 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_prepare_recipe_sysroot)
NOTE: recipe avahi-0.9~rc5-r0: task do_unpack: Succeeded
NOTE: Running task 2340 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_patch)
NOTE: recipe libogg-1.3.6-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe readline-8.3-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe icu-79.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe kmod-34.3-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2344 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_packagedata)
NOTE: recipe kmod-34.3-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libxft-1_2.3.9-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_patch: Started
NOTE: Running task 2354 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2358 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2436 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2447 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2448 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_prepare_recipe_sysroot)
NOTE: recipe xz-5.8.4-r0: task do_packagedata: Started
NOTE: recipe ffmpeg-9.1-r0: task do_unpack: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe vala-0.56.19-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 2449 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_patch)
NOTE: recipe libxv-1.0.13-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libogg-1.3.6-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe readline-8.3-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_patch: Succeeded
NOTE: Running task 2450 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_configure)
NOTE: Running task 2451 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_deploy_source_date_epoch)
NOTE: Running task 2452 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_configure)
NOTE: recipe ffmpeg-9.1-r0: task do_patch: Started
NOTE: recipe libogg-1.3.6-r0: task do_configure: Started
NOTE: recipe pipewire-1.6.12-r0: task do_unpack: Succeeded
NOTE: Running task 2453 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_patch)
NOTE: recipe readline-8.3-r0: task do_configure: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_unpack: Succeeded
NOTE: Running task 2454 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_patch)
NOTE: recipe libdaemon-0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2455 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_configure)
NOTE: recipe ffmpeg-9.1-r0: task do_patch: Succeeded
NOTE: Running task 2466 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe pipewire-1.6.12-r0: task do_patch: Started
NOTE: recipe xz-5.8.4-r0: task do_packagedata: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2474 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_prepare_recipe_sysroot)
NOTE: recipe harfbuzz-15.2.0-r0: task do_patch: Started
NOTE: recipe kmod-34.3-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2475 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_configure)
NOTE: recipe libdaemon-0.14-r0: task do_configure: Started
NOTE: Running task 2476 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_configure)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2477 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_configure)
NOTE: recipe avahi-0.9~rc5-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 2487 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_unpack)
NOTE: recipe orc-0.4.44-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_patch: Succeeded
NOTE: Running task 2500 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_deploy_source_date_epoch)
NOTE: recipe libxv-1.0.13-r0: task do_configure: Started
NOTE: recipe kmod-34.3-r0: task do_configure: Started
NOTE: recipe pipewire-1.6.12-r0: task do_patch: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2509 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_deploy_source_date_epoch)
NOTE: Running task 2510 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_configure)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_configure: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_unpack: Started
NOTE: recipe ffmpeg-9.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2511 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_configure)
NOTE: recipe fribidi-1.0.18-r0: task do_configure: Started
NOTE: recipe pipewire-1.6.12-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe vala-0.56.19-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libxft-1_2.3.9-r0: task do_configure: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2512 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_configure)
NOTE: Running task 2513 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_configure)
NOTE: recipe ffmpeg-9.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 2549 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_create_recipe_spdx)
NOTE: recipe vala-0.56.19-r0: task do_configure: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_configure: Started
NOTE: recipe pipewire-1.6.12-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 2553 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_create_recipe_spdx)
NOTE: recipe orc-0.4.44-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libvorbis-1.3.7-r0: task do_create_recipe_spdx: Started
NOTE: Running task 2554 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_configure)
NOTE: recipe flac-1.5.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe orc-0.4.44-r0: task do_configure: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_unpack: Succeeded
NOTE: Running task 2555 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_patch)
NOTE: recipe flac-1.5.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: Running task 2556 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_create_recipe_spdx)
NOTE: Running task 2557 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe libtheora-1.2.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_patch: Succeeded
NOTE: Running task 2558 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_deploy_source_date_epoch)
NOTE: recipe libvorbis-1.3.7-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2562 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_create_recipe_spdx)
NOTE: recipe wireplumber-0.5.19-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libtheora-1.2.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2563 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_create_recipe_spdx)
NOTE: recipe libsndfile1-1.2.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to 570c114e7136e01d53b00c60faf443779ca7fcdb2c2fbd405ddaba11406ca145
NOTE: Setscene tasks completed
NOTE: Running task 2568 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx)
NOTE: recipe eudev-3.3.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 2572 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_create_recipe_spdx)
NOTE: recipe harfbuzz-15.2.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe eudev-3.3.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2573 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_create_recipe_spdx)
NOTE: recipe fribidi-1.0.18-r0: task do_create_recipe_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Succeeded
NOTE: Running task 2584 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_create_recipe_spdx)
NOTE: recipe libsndfile1-1.2.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libical-4.0.7-r0: task do_create_recipe_spdx: Started
NOTE: Running task 2586 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_create_recipe_spdx)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2588 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_create_recipe_spdx)
NOTE: recipe fribidi-1.0.18-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2589 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_create_recipe_spdx)
NOTE: recipe orc-0.4.44-r0: task do_create_recipe_spdx: Started
NOTE: recipe libical-4.0.7-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2591 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_create_recipe_spdx)
NOTE: recipe pango-1.58.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe libdaemon-0.14-r0: task do_create_recipe_spdx: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2592 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_create_recipe_spdx)
NOTE: recipe libxft-1_2.3.9-r0: task do_configure: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2617 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_create_recipe_spdx)
NOTE: recipe libcap-2.78-r0: task do_create_recipe_spdx: Started
NOTE: Running task 2618 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_compile)
NOTE: recipe fribidi-1.0.18-r0: task do_configure: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2619 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_compile)
NOTE: Running task 2620 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_create_recipe_spdx)
NOTE: recipe bluez5-5.88-r0: task do_create_recipe_spdx: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_compile: Started
NOTE: recipe libdaemon-0.14-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2621 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_create_recipe_spdx)
NOTE: recipe fribidi-1.0.18-r0: task do_compile: Started
NOTE: recipe ffmpeg-9.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe libcap-2.78-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2622 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_create_recipe_spdx)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_create_recipe_spdx: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_create_recipe_spdx: Started
NOTE: recipe bluez5-5.88-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2623 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_create_recipe_spdx)
NOTE: recipe ffmpeg-9.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2645 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_create_spdx)
NOTE: recipe sbc-2.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_configure: Succeeded
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2646 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_compile)
NOTE: Running task 2658 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_create_recipe_spdx)
NOTE: recipe orc-0.4.44-r0: task do_configure: Succeeded
NOTE: recipe libcap-2.78-r0: task do_create_spdx: Started
NOTE: Running task 2659 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_compile)
NOTE: recipe avahi-0.9~rc5-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_compile: Started
NOTE: recipe lua-5.5.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe orc-0.4.44-r0: task do_compile: Started
NOTE: recipe sbc-2.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2669 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_create_recipe_spdx)
NOTE: recipe pipewire-1.6.12-r0: task do_create_recipe_spdx: Started
NOTE: recipe lua-5.5.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libxft-1_2.3.9-r0: task do_compile: Succeeded
NOTE: recipe libcap-2.78-r0: task do_create_spdx: Succeeded
NOTE: recipe kmod-34.3-r0: task do_configure: Succeeded
NOTE: Running task 2670 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_install)
NOTE: Running task 2671 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_compile)
NOTE: recipe icu-79.1-r0: task do_fetch: Succeeded
NOTE: Running task 2672 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_unpack)
NOTE: Running task 2673 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe libxft-1_2.3.9-r0: task do_install: Started
NOTE: recipe icu-79.1-r0: task do_unpack: Started
NOTE: recipe icu-79.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe kmod-34.3-r0: task do_compile: Started
NOTE: recipe pipewire-1.6.12-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2674 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_create_recipe_spdx)
NOTE: recipe wireplumber-0.5.19-r0: task do_create_recipe_spdx: Started
NOTE: recipe icu-79.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe wireplumber-0.5.19-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_compile: Succeeded
NOTE: Running task 2675 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_install)
NOTE: recipe fribidi-1.0.18-r0: task do_install: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_install: Succeeded
NOTE: Running task 2676 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_populate_sysroot)
NOTE: Running task 2677 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_package)
NOTE: recipe libxft-1_2.3.9-r0: task do_populate_sysroot: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_package: Started
NOTE: recipe kmod-34.3-r0: task do_compile: Succeeded
NOTE: Running task 2678 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_install)
NOTE: recipe kmod-34.3-r0: task do_install: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_populate_sysroot: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_install: Succeeded
NOTE: Running task 2679 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_populate_sysroot)
NOTE: Running task 2680 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_package)
NOTE: recipe icu-79.1-r0: task do_unpack: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_populate_sysroot: Started
NOTE: Running task 2681 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_patch)
NOTE: recipe fribidi-1.0.18-r0: task do_package: Started
NOTE: recipe icu-79.1-r0: task do_patch: Started
NOTE: recipe kmod-34.3-r0: task do_install: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2682 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_populate_sysroot)
NOTE: Running task 2683 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_package)
NOTE: recipe kmod-34.3-r0: task do_populate_sysroot: Started
NOTE: recipe icu-79.1-r0: task do_patch: Succeeded
NOTE: Running task 2684 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_deploy_source_date_epoch)
NOTE: Running task 2685 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_make_icudata)
NOTE: recipe kmod-34.3-r0: task do_package: Started
NOTE: recipe icu-79.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe icu-79.1-r0: task do_make_icudata: Started
NOTE: recipe icu-79.1-r0: task do_make_icudata: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_compile: Succeeded
NOTE: Running task 2686 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_install)
NOTE: recipe icu-79.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_deploy_source_date_epoch unihash changed to 424f48d04786640f907a3f2641b21d42484c728d94a254a124c888b0a555b84c
NOTE: recipe readline-8.3-r0: task do_configure: Succeeded
NOTE: recipe kmod-34.3-r0: task do_populate_sysroot: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_install: Started
NOTE: Setscene tasks completed
NOTE: Running task 2687 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_configure)
NOTE: Running task 2688 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_compile)
NOTE: Running task 2689 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe readline-8.3-r0: task do_compile: Started
NOTE: recipe icu-79.1-r0: task do_configure: Started
NOTE: recipe eudev-3.3.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_package: Succeeded
NOTE: Running task 2690 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_packagedata)
NOTE: recipe libxft-1_2.3.9-r0: task do_packagedata: Started
NOTE: recipe eudev-3.3.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2691 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_configure)
NOTE: recipe fribidi-1.0.18-r0: task do_package: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_configure: Started
NOTE: Running task 2692 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_packagedata)
NOTE: recipe libxft-1_2.3.9-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_packagedata unihash changed to 5fe56ed51c31eafbbd79407fc04f3c5b66a188755a48cd6965155ea316f26db9
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_configure: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_install: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2693 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_configure_ptest_base)
NOTE: recipe fribidi-1.0.18-r0: task do_packagedata: Started
NOTE: Running task 2694 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_populate_sysroot)
NOTE: Running task 2695 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_package)
NOTE: Running task 2696 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_create_spdx)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_configure_ptest_base: Started
NOTE: recipe orc-0.4.44-r0: task do_populate_sysroot: Started
NOTE: recipe orc-0.4.44-r0: task do_package: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_create_spdx: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2697 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_compile)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_compile: Started
NOTE: recipe fribidi-1.0.18-r0: task do_packagedata: Succeeded
NOTE: Running task 2698 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_create_spdx)
NOTE: recipe fribidi-1.0.18-r0: task do_create_spdx: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_create_spdx: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_populate_sysroot: Succeeded
NOTE: recipe kmod-34.3-r0: task do_package: Succeeded
NOTE: Running task 2699 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_packagedata)
NOTE: recipe kmod-34.3-r0: task do_packagedata: Started
NOTE: recipe fribidi-1.0.18-r0: task do_create_spdx: Succeeded
NOTE: recipe kmod-34.3-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_packagedata unihash changed to 787b4cfe1f806db68449be615ebc646076cb7cd6333bcbe0a1012d629582ed66
NOTE: Setscene tasks completed
NOTE: Running task 2700 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_create_spdx)
NOTE: recipe readline-8.3-r0: task do_compile: Succeeded
NOTE: Running task 2701 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_install)
NOTE: recipe kmod-34.3-r0: task do_create_spdx: Started
NOTE: recipe readline-8.3-r0: task do_install: Started
NOTE: recipe kmod-34.3-r0: task do_create_spdx: Succeeded
NOTE: recipe readline-8.3-r0: task do_install: Succeeded
NOTE: Running task 2702 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_populate_sysroot)
NOTE: Running task 2703 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_package)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_compile: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_package: Succeeded
NOTE: Running task 2704 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_install)
NOTE: Running task 2705 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_packagedata)
NOTE: recipe readline-8.3-r0: task do_populate_sysroot: Started
NOTE: recipe readline-8.3-r0: task do_package: Started
NOTE: recipe libogg-1.3.6-r0: task do_configure: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_install: Started
NOTE: recipe orc-0.4.44-r0: task do_packagedata: Started
NOTE: Running task 2706 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_compile)
NOTE: recipe libogg-1.3.6-r0: task do_compile: Started
NOTE: recipe libxv-1.0.13-r0: task do_configure: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_install: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_packagedata: Succeeded
NOTE: Running task 2707 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_compile)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_packagedata unihash changed to 6a37c855a778d26498f426319313dfcf4c989172a1c25f61eb871ab33e82451f
NOTE: recipe readline-8.3-r0: task do_populate_sysroot: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2708 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_populate_sysroot)
NOTE: recipe libxv-1.0.13-r0: task do_compile: Started
NOTE: Running task 2709 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2710 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_package)
NOTE: recipe libdaemon-0.14-r0: task do_configure: Succeeded
NOTE: Running task 2711 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_create_spdx)
NOTE: Running task 2712 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_compile)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_populate_sysroot: Started
NOTE: recipe lua-5.5.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_package: Started
NOTE: recipe orc-0.4.44-r0: task do_create_spdx: Started
NOTE: recipe libdaemon-0.14-r0: task do_compile: Started
NOTE: recipe lua-5.5.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2713 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_configure)
NOTE: recipe lua-5.5.1-r0: task do_configure: Started
NOTE: recipe lua-5.5.1-r0: task do_configure: Succeeded
NOTE: Running task 2714 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_configure_ptest_base)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_populate_sysroot: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_create_spdx: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_configure_ptest_base: Started
NOTE: recipe lua-5.5.1-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2715 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_compile)
NOTE: recipe libxv-1.0.13-r0: task do_compile: Succeeded
NOTE: Running task 2716 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_install)
NOTE: recipe lua-5.5.1-r0: task do_compile: Started
NOTE: recipe libxv-1.0.13-r0: task do_install: Started
NOTE: recipe libdaemon-0.14-r0: task do_compile: Succeeded
NOTE: Running task 2717 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_install)
NOTE: recipe libogg-1.3.6-r0: task do_compile: Succeeded
NOTE: Running task 2718 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_install)
NOTE: recipe libdaemon-0.14-r0: task do_install: Started
NOTE: recipe libogg-1.3.6-r0: task do_install: Started
NOTE: recipe libxv-1.0.13-r0: task do_install: Succeeded
NOTE: Running task 2719 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_populate_sysroot)
NOTE: recipe libdaemon-0.14-r0: task do_install: Succeeded
NOTE: Running task 2720 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_package)
NOTE: Running task 2721 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_populate_sysroot)
NOTE: Running task 2722 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_package)
NOTE: recipe libxv-1.0.13-r0: task do_populate_sysroot: Started
NOTE: recipe libdaemon-0.14-r0: task do_populate_sysroot: Started
NOTE: recipe libxv-1.0.13-r0: task do_package: Started
NOTE: recipe libdaemon-0.14-r0: task do_package: Started
NOTE: recipe libogg-1.3.6-r0: task do_install: Succeeded
NOTE: Running task 2723 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_populate_sysroot)
NOTE: Running task 2724 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_package)
NOTE: recipe libogg-1.3.6-r0: task do_populate_sysroot: Started
NOTE: recipe libogg-1.3.6-r0: task do_package: Started
NOTE: recipe vala-0.56.19-r0: task do_configure: Succeeded
NOTE: Running task 2725 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_compile)
NOTE: recipe libxv-1.0.13-r0: task do_populate_sysroot: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2726 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_prepare_recipe_sysroot)
NOTE: recipe vala-0.56.19-r0: task do_compile: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libogg-1.3.6-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2727 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2728 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2729 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe readline-8.3-r0: task do_package: Succeeded
NOTE: Running task 2730 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_packagedata)
NOTE: recipe libvorbis-1.3.7-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe flac-1.5.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libtheora-1.2.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe icu-79.1-r0: task do_configure: Succeeded
NOTE: recipe readline-8.3-r0: task do_packagedata: Started
NOTE: Running task 2731 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_configure_ptest_base)
NOTE: recipe icu-79.1-r0: task do_configure_ptest_base: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_compile: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2732 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_configure)
NOTE: recipe icu-79.1-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2733 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_compile_ptest_base)
NOTE: Running task 2734 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_compile)
NOTE: Running task 2735 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_configure)
NOTE: Running task 2736 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_configure)
NOTE: recipe libvorbis-1.3.7-r0: task do_configure: Started
NOTE: recipe lua-5.5.1-r0: task do_compile_ptest_base: Started
NOTE: recipe flac-1.5.0-r0: task do_configure: Started
NOTE: recipe icu-79.1-r0: task do_compile: Started
NOTE: recipe readline-8.3-r0: task do_packagedata: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_configure: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_packagedata unihash changed to dac4dcf7ed58ff8342fa281e870ff489cf00f6be22a59f34d4ae9e1b5aa9bbea
NOTE: recipe lua-5.5.1-r0: task do_compile_ptest_base: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2737 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_install)
NOTE: Running task 2738 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_packagedata)
NOTE: Running task 2739 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_create_spdx)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_packagedata: Started
NOTE: recipe readline-8.3-r0: task do_create_spdx: Started
NOTE: recipe lua-5.5.1-r0: task do_install: Started
NOTE: recipe lua-5.5.1-r0: task do_install: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_packagedata: Succeeded
NOTE: Running task 2740 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_install_ptest_base)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_packagedata unihash changed to f0d5085a7c4c0a0dfcade2791f0becfe070f240f2bd801261ac9d1a4ce6091d1
NOTE: recipe avahi-0.9~rc5-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe readline-8.3-r0: task do_create_spdx: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2741 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_configure)
NOTE: Running task 2742 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_create_spdx)
NOTE: recipe lua-5.5.1-r0: task do_install_ptest_base: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_spdx: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_configure: Started
NOTE: recipe lua-5.5.1-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2743 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_populate_sysroot)
NOTE: Running task 2744 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_package)
NOTE: recipe lua-5.5.1-r0: task do_populate_sysroot: Started
NOTE: recipe lua-5.5.1-r0: task do_package: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_spdx: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_package: Succeeded
NOTE: Running task 2745 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_packagedata)
NOTE: recipe libxv-1.0.13-r0: task do_package: Succeeded
NOTE: Running task 2746 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_packagedata)
NOTE: recipe lua-5.5.1-r0: task do_populate_sysroot: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_packagedata: Started
NOTE: recipe libxv-1.0.13-r0: task do_packagedata: Started
NOTE: recipe libogg-1.3.6-r0: task do_package: Succeeded
NOTE: Running task 2747 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_packagedata)
NOTE: recipe libdaemon-0.14-r0: task do_packagedata: Succeeded
NOTE: Running task 2748 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_create_spdx)
NOTE: recipe libogg-1.3.6-r0: task do_packagedata: Started
NOTE: recipe libxv-1.0.13-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_packagedata unihash changed to 9bf8a30f4c0ade1ade4bff8fc3b2cdd5dc5e02074c4341f336da3f1c0233b432
NOTE: recipe libdaemon-0.14-r0: task do_create_spdx: Started
NOTE: Setscene tasks completed
NOTE: Running task 2749 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_create_spdx)
NOTE: recipe libxv-1.0.13-r0: task do_create_spdx: Started
NOTE: recipe libogg-1.3.6-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_packagedata unihash changed to 7ca7571be3d4def69d9a2efdf6ae29bfe97bc1092a2ee3b6a09c1424d2e56fe3
NOTE: recipe libdaemon-0.14-r0: task do_create_spdx: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2750 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_create_spdx)
NOTE: recipe libxv-1.0.13-r0: task do_create_spdx: Succeeded
NOTE: recipe libogg-1.3.6-r0: task do_create_spdx: Started
NOTE: recipe libogg-1.3.6-r0: task do_create_spdx: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_package: Succeeded
NOTE: Running task 2751 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_packagedata)
NOTE: recipe lua-5.5.1-r0: task do_packagedata: Started
NOTE: recipe lua-5.5.1-r0: task do_packagedata: Succeeded
NOTE: Running task 2752 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_create_spdx)
NOTE: recipe lua-5.5.1-r0: task do_create_spdx: Started
NOTE: recipe lua-5.5.1-r0: task do_create_spdx: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2753 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_compile)
NOTE: recipe eudev-3.3.0-r0: task do_compile: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2754 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_compile)
NOTE: recipe libvorbis-1.3.7-r0: task do_compile: Started
NOTE: recipe libtheora-1.2.0-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2755 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_compile)
NOTE: recipe libtheora-1.2.0-r0: task do_compile: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_compile: Succeeded
NOTE: Running task 2756 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_compile_ptest_base)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_compile_ptest_base: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2757 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_install)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_install: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_compile: Succeeded
NOTE: Running task 2758 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_install)
NOTE: recipe libvorbis-1.3.7-r0: task do_install: Started
NOTE: recipe libtheora-1.2.0-r0: task do_compile: Succeeded
NOTE: Running task 2759 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_install)
NOTE: recipe libvorbis-1.3.7-r0: task do_install: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_install: Started
NOTE: Running task 2760 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_populate_sysroot)
NOTE: Running task 2761 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_package)
NOTE: recipe libvorbis-1.3.7-r0: task do_populate_sysroot: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_package: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_install: Succeeded
NOTE: Running task 2762 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_install_ptest_base)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_install_ptest_base: Started
NOTE: recipe libtheora-1.2.0-r0: task do_install: Succeeded
NOTE: recipe libvorbis-1.3.7-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2763 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_populate_sysroot)
NOTE: Running task 2764 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_package)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2765 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_populate_sysroot)
NOTE: Running task 2766 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_package)
NOTE: recipe libtheora-1.2.0-r0: task do_populate_sysroot: Started
NOTE: recipe libtheora-1.2.0-r0: task do_package: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_populate_sysroot: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_package: Started
NOTE: recipe libtheora-1.2.0-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2767 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe ffmpeg-9.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_populate_sysroot: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2768 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_configure)
NOTE: recipe ffmpeg-9.1-r0: task do_configure: Started
NOTE: recipe flac-1.5.0-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2769 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_compile)
NOTE: recipe flac-1.5.0-r0: task do_compile: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_package: Succeeded
NOTE: Running task 2770 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_packagedata)
NOTE: recipe libvorbis-1.3.7-r0: task do_packagedata: Started
NOTE: recipe libtheora-1.2.0-r0: task do_package: Succeeded
NOTE: Running task 2771 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_packagedata)
NOTE: recipe libtheora-1.2.0-r0: task do_packagedata: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_packagedata: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_packagedata unihash changed to af1a3ef9f5c647877fd5313d2f7184cc173d1db535981a909ea2df1fcaba6692
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_packagedata unihash changed to 0c025917539ceb69e7149e63d9487afb8a46f71d1012981e0ec4134bc0b46fcc
NOTE: Setscene tasks completed
NOTE: Running task 2772 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_create_spdx)
NOTE: Running task 2773 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_create_spdx)
NOTE: recipe libvorbis-1.3.7-r0: task do_create_spdx: Started
NOTE: recipe libtheora-1.2.0-r0: task do_create_spdx: Started
NOTE: recipe libtheora-1.2.0-r0: task do_create_spdx: Succeeded
NOTE: recipe libvorbis-1.3.7-r0: task do_create_spdx: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_configure: Succeeded
NOTE: Running task 2774 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_configure_ptest_base)
NOTE: recipe avahi-0.9~rc5-r0: task do_configure_ptest_base: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2775 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_compile)
NOTE: recipe avahi-0.9~rc5-r0: task do_compile: Started
NOTE: recipe eudev-3.3.0-r0: task do_compile: Succeeded
NOTE: Running task 2776 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_install)
NOTE: recipe eudev-3.3.0-r0: task do_install: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_package: Succeeded
NOTE: Running task 2777 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_packagedata)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_packagedata: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_packagedata unihash changed to 9843195a11f6cada8616e69b2d5dcaa9797b426230f3dd65a2f90d5ab00d320b
NOTE: Setscene tasks completed
NOTE: Running task 2778 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_create_spdx)
NOTE: recipe flac-1.5.0-r0: task do_compile: Succeeded
NOTE: Running task 2779 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_install)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_create_spdx: Started
NOTE: recipe flac-1.5.0-r0: task do_install: Started
NOTE: recipe eudev-3.3.0-r0: task do_install: Succeeded
NOTE: Running task 2780 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_populate_sysroot)
NOTE: Running task 2781 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_package)
NOTE: recipe eudev-3.3.0-r0: task do_populate_sysroot: Started
NOTE: recipe eudev-3.3.0-r0: task do_package: Started
NOTE: recipe eudev-3.3.0-r0: task do_populate_sysroot: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_create_spdx: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_install: Succeeded
NOTE: Running task 2782 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_populate_sysroot)
NOTE: Running task 2783 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_package)
NOTE: recipe flac-1.5.0-r0: task do_populate_sysroot: Started
NOTE: recipe flac-1.5.0-r0: task do_package: Started
NOTE: recipe flac-1.5.0-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2784 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe libsndfile1-1.2.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe vala-0.56.19-r0: task do_compile: Succeeded
NOTE: Running task 2785 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_install)
NOTE: recipe libsndfile1-1.2.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2786 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_configure)
NOTE: recipe vala-0.56.19-r0: task do_install: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_configure: Started
NOTE: recipe eudev-3.3.0-r0: task do_package: Succeeded
NOTE: Running task 2787 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_packagedata)
NOTE: recipe eudev-3.3.0-r0: task do_packagedata: Started
NOTE: recipe eudev-3.3.0-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_packagedata unihash changed to d81f30740a76922b84e862dee6cdc9b9e83bfad80ccff856b8b65e7438eff6cf
NOTE: Setscene tasks completed
NOTE: Running task 2788 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_create_spdx)
NOTE: recipe eudev-3.3.0-r0: task do_create_spdx: Started
NOTE: recipe vala-0.56.19-r0: task do_install: Succeeded
NOTE: Running task 2789 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_populate_sysroot)
NOTE: Running task 2790 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_package)
NOTE: recipe eudev-3.3.0-r0: task do_create_spdx: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_populate_sysroot: Started
NOTE: recipe vala-0.56.19-r0: task do_package: Started
NOTE: recipe ffmpeg-9.1-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2791 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_compile)
NOTE: recipe ffmpeg-9.1-r0: task do_compile: Started
NOTE: recipe flac-1.5.0-r0: task do_package: Succeeded
NOTE: Running task 2792 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_packagedata)
NOTE: recipe avahi-0.9~rc5-r0: task do_compile: Succeeded
NOTE: Running task 2793 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_compile_ptest_base)
NOTE: recipe vala-0.56.19-r0: task do_populate_sysroot: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_packagedata: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_compile_ptest_base: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2794 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_install)
NOTE: recipe flac-1.5.0-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_packagedata unihash changed to c3fc404c4affb724a3f2f9ecbe26789c9c42a7cefde5d4f27cb824dbad5a1ad9
NOTE: recipe avahi-0.9~rc5-r0: task do_install: Started
NOTE: Setscene tasks completed
NOTE: Running task 2795 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_create_spdx)
NOTE: recipe flac-1.5.0-r0: task do_create_spdx: Started
NOTE: recipe flac-1.5.0-r0: task do_create_spdx: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_package: Succeeded
NOTE: Running task 2796 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_packagedata)
NOTE: recipe vala-0.56.19-r0: task do_packagedata: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_install: Succeeded
NOTE: Running task 2797 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_install_ptest_base)
NOTE: recipe avahi-0.9~rc5-r0: task do_install_ptest_base: Started
NOTE: recipe vala-0.56.19-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_packagedata unihash changed to 17328333fa7605df6949d2d9de9776f49eafd90d03e8c7909ad6de2828b0ba3e
NOTE: Setscene tasks completed
NOTE: Running task 2798 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_create_spdx)
NOTE: recipe vala-0.56.19-r0: task do_create_spdx: Started
NOTE: recipe vala-0.56.19-r0: task do_create_spdx: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2799 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_populate_sysroot)
NOTE: Running task 2800 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_package)
NOTE: recipe avahi-0.9~rc5-r0: task do_populate_sysroot: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_package: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_populate_sysroot: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_package: Succeeded
NOTE: Running task 2801 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_packagedata)
NOTE: recipe avahi-0.9~rc5-r0: task do_packagedata: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_packagedata: Succeeded
NOTE: Running task 2802 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_create_spdx)
NOTE: recipe avahi-0.9~rc5-r0: task do_create_spdx: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2803 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_compile)
NOTE: recipe libsndfile1-1.2.2-r0: task do_compile: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_create_spdx: Succeeded
NOTE: recipe libsndfile1-1.2.2-r0: task do_compile: Succeeded
NOTE: Running task 2804 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_install)
NOTE: recipe libsndfile1-1.2.2-r0: task do_install: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_install: Succeeded
NOTE: Running task 2805 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_populate_sysroot)
NOTE: Running task 2806 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_package)
NOTE: recipe icu-79.1-r0: task do_compile: Succeeded
NOTE: Running task 2807 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_compile_ptest_base)
NOTE: recipe libsndfile1-1.2.2-r0: task do_package: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_populate_sysroot: Started
NOTE: recipe icu-79.1-r0: task do_compile_ptest_base: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2808 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe sbc-2.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe sbc-2.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2809 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_configure)
NOTE: recipe sbc-2.2-r0: task do_configure: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_package: Succeeded
NOTE: Running task 2810 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_packagedata)
NOTE: recipe libsndfile1-1.2.2-r0: task do_packagedata: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_packagedata unihash changed to f310aa5e8955fdcb59e1590c792a664a81762e12fd0440ecece8504a55c617d1
NOTE: Setscene tasks completed
NOTE: Running task 2811 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_create_spdx)
NOTE: recipe libsndfile1-1.2.2-r0: task do_create_spdx: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_create_spdx: Succeeded
NOTE: recipe sbc-2.2-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2812 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_compile)
NOTE: recipe sbc-2.2-r0: task do_compile: Started
NOTE: recipe sbc-2.2-r0: task do_compile: Succeeded
NOTE: Running task 2813 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_install)
NOTE: recipe sbc-2.2-r0: task do_install: Started
NOTE: recipe sbc-2.2-r0: task do_install: Succeeded
NOTE: Running task 2814 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_populate_sysroot)
NOTE: Running task 2815 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_package)
NOTE: recipe sbc-2.2-r0: task do_populate_sysroot: Started
NOTE: recipe sbc-2.2-r0: task do_package: Started
NOTE: recipe sbc-2.2-r0: task do_populate_sysroot: Succeeded
NOTE: recipe sbc-2.2-r0: task do_package: Succeeded
NOTE: Running task 2816 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_packagedata)
NOTE: recipe sbc-2.2-r0: task do_packagedata: Started
NOTE: recipe sbc-2.2-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_packagedata unihash changed to b09b4e556f6ce7e01ba2c25fbedb7e379a2c98762dc3b9bf25bc0ef43f40d28e
NOTE: Setscene tasks completed
NOTE: Running task 2817 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_create_spdx)
NOTE: recipe sbc-2.2-r0: task do_create_spdx: Started
NOTE: recipe sbc-2.2-r0: task do_create_spdx: Succeeded
NOTE: recipe icu-79.1-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2818 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_install)
NOTE: recipe icu-79.1-r0: task do_install: Started
NOTE: recipe icu-79.1-r0: task do_install: Succeeded
NOTE: Running task 2819 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_install_ptest_base)
NOTE: recipe icu-79.1-r0: task do_install_ptest_base: Started
NOTE: recipe icu-79.1-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2820 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_populate_sysroot)
NOTE: Running task 2821 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_package)
NOTE: recipe icu-79.1-r0: task do_populate_sysroot: Started
NOTE: recipe icu-79.1-r0: task do_package: Started
NOTE: recipe icu-79.1-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2822 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2823 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe libical-4.0.7-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libical-4.0.7-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2824 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_configure)
NOTE: recipe harfbuzz-15.2.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2825 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_configure)
NOTE: recipe libical-4.0.7-r0: task do_configure: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_configure: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_configure: Succeeded
NOTE: Running task 2826 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_compile)
NOTE: recipe harfbuzz-15.2.0-r0: task do_compile: Started
NOTE: recipe icu-79.1-r0: task do_package: Succeeded
NOTE: Running task 2827 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_packagedata)
NOTE: recipe icu-79.1-r0: task do_packagedata: Started
NOTE: recipe icu-79.1-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_packagedata unihash changed to 022218c2425c75ac88e92a494a860dfb37b4e57befc9d83ba25ba57221905a55
NOTE: Setscene tasks completed
NOTE: Running task 2828 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_create_spdx)
NOTE: recipe icu-79.1-r0: task do_create_spdx: Started
NOTE: recipe libical-4.0.7-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2829 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_compile)
NOTE: recipe libical-4.0.7-r0: task do_compile: Started
NOTE: recipe icu-79.1-r0: task do_create_spdx: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_compile: Succeeded
NOTE: Running task 2830 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_install)
NOTE: recipe ffmpeg-9.1-r0: task do_install: Started
NOTE: recipe ffmpeg-9.1-r0: task do_install: Succeeded
NOTE: Running task 2831 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_populate_sysroot)
NOTE: Running task 2832 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_package)
NOTE: recipe ffmpeg-9.1-r0: task do_populate_sysroot: Started
NOTE: recipe ffmpeg-9.1-r0: task do_package: Started
NOTE: recipe ffmpeg-9.1-r0: task do_populate_sysroot: Succeeded
NOTE: recipe libical-4.0.7-r0: task do_compile: Succeeded
NOTE: Running task 2833 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_install)
NOTE: recipe libical-4.0.7-r0: task do_install: Started
NOTE: recipe libical-4.0.7-r0: task do_install: Succeeded
NOTE: Running task 2834 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_populate_sysroot)
NOTE: Running task 2835 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_package)
NOTE: recipe libical-4.0.7-r0: task do_populate_sysroot: Started
NOTE: recipe libical-4.0.7-r0: task do_package: Started
NOTE: recipe libical-4.0.7-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2836 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_prepare_recipe_sysroot)
NOTE: recipe bluez5-5.88-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bluez5-5.88-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2837 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_configure)
NOTE: recipe bluez5-5.88-r0: task do_configure: Started
NOTE: recipe libical-4.0.7-r0: task do_package: Succeeded
NOTE: Running task 2838 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_packagedata)
NOTE: recipe libical-4.0.7-r0: task do_packagedata: Started
NOTE: recipe libical-4.0.7-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_packagedata unihash changed to dab99402c75eac07d5c888bc55553448a18fcd6f82e45529cd4e640c131c4d8b
NOTE: Setscene tasks completed
NOTE: Running task 2839 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_create_spdx)
NOTE: recipe libical-4.0.7-r0: task do_create_spdx: Started
NOTE: recipe libical-4.0.7-r0: task do_create_spdx: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_package: Succeeded
NOTE: Running task 2840 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_packagedata)
NOTE: recipe ffmpeg-9.1-r0: task do_packagedata: Started
NOTE: recipe ffmpeg-9.1-r0: task do_packagedata: Succeeded
NOTE: Running task 2841 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_create_spdx)
NOTE: recipe ffmpeg-9.1-r0: task do_create_spdx: Started
NOTE: recipe bluez5-5.88-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2842 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_configure_ptest_base)
NOTE: recipe bluez5-5.88-r0: task do_configure_ptest_base: Started
NOTE: recipe bluez5-5.88-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2843 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_compile)
NOTE: recipe bluez5-5.88-r0: task do_compile: Started
NOTE: recipe ffmpeg-9.1-r0: task do_create_spdx: Succeeded
NOTE: recipe bluez5-5.88-r0: task do_compile: Succeeded
NOTE: Running task 2844 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_compile_ptest_base)
NOTE: recipe bluez5-5.88-r0: task do_compile_ptest_base: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_compile: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2845 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_install)
NOTE: recipe harfbuzz-15.2.0-r0: task do_install: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_install: Succeeded
NOTE: Running task 2846 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_populate_sysroot)
NOTE: Running task 2847 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_package)
NOTE: recipe harfbuzz-15.2.0-r0: task do_populate_sysroot: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_package: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2848 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe pango-1.58.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe pango-1.58.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2849 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_configure)
NOTE: recipe pango-1.58.2-r0: task do_configure: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_package: Succeeded
NOTE: Running task 2850 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_packagedata)
NOTE: recipe harfbuzz-15.2.0-r0: task do_packagedata: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_packagedata unihash changed to cc9436bbf4ce5426ba957d0064621bf8af8a4dc60367033fa68878c8ce30c1e7
NOTE: Setscene tasks completed
NOTE: Running task 2851 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_create_spdx)
NOTE: recipe harfbuzz-15.2.0-r0: task do_create_spdx: Started
NOTE: recipe pango-1.58.2-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2852 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_compile)
NOTE: recipe pango-1.58.2-r0: task do_compile: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_create_spdx: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_compile: Succeeded
NOTE: Running task 2853 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_install)
NOTE: recipe pango-1.58.2-r0: task do_install: Started
NOTE: recipe bluez5-5.88-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2854 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_install)
NOTE: recipe bluez5-5.88-r0: task do_install: Started
NOTE: recipe pango-1.58.2-r0: task do_install: Succeeded
NOTE: Running task 2855 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_populate_sysroot)
NOTE: Running task 2856 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_package)
NOTE: recipe pango-1.58.2-r0: task do_populate_sysroot: Started
NOTE: recipe pango-1.58.2-r0: task do_package: Started
NOTE: recipe pango-1.58.2-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2857 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_prepare_recipe_sysroot)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bluez5-5.88-r0: task do_install: Succeeded
NOTE: Running task 2858 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_install_ptest_base)
NOTE: recipe bluez5-5.88-r0: task do_install_ptest_base: Started
NOTE: recipe bluez5-5.88-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2859 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_populate_sysroot)
NOTE: Running task 2860 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_package)
NOTE: recipe bluez5-5.88-r0: task do_populate_sysroot: Started
NOTE: recipe bluez5-5.88-r0: task do_package: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2861 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_configure)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_configure: Started
NOTE: recipe bluez5-5.88-r0: task do_populate_sysroot: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_package: Succeeded
NOTE: Running task 2862 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_packagedata)
NOTE: recipe pango-1.58.2-r0: task do_packagedata: Started
NOTE: recipe pango-1.58.2-r0: task do_packagedata: Succeeded
NOTE: Running task 2863 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_create_spdx)
NOTE: recipe pango-1.58.2-r0: task do_create_spdx: Started
NOTE: recipe pango-1.58.2-r0: task do_create_spdx: Succeeded
NOTE: recipe bluez5-5.88-r0: task do_package: Succeeded
NOTE: Running task 2864 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_packagedata)
NOTE: recipe bluez5-5.88-r0: task do_packagedata: Started
NOTE: recipe bluez5-5.88-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_packagedata unihash changed to abdcdcb22fb642b58ecb14a871f96b5a531231a20996d050729c35ae5be326c9
NOTE: Setscene tasks completed
NOTE: Running task 2865 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_create_spdx)
NOTE: recipe bluez5-5.88-r0: task do_create_spdx: Started
NOTE: recipe bluez5-5.88-r0: task do_create_spdx: Succeeded
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_configure: Succeeded
NOTE: Running task 2866 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_compile)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_compile: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_compile: Succeeded
NOTE: Running task 2867 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_install)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_install: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_install: Succeeded
NOTE: Running task 2868 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_populate_sysroot)
NOTE: Running task 2869 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_package)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_populate_sysroot: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_package: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2870 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_prepare_recipe_sysroot)
NOTE: recipe pipewire-1.6.12-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe pipewire-1.6.12-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2871 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_configure)
NOTE: recipe pipewire-1.6.12-r0: task do_configure: Started
NOTE: recipe pipewire-1.6.12-r0: task do_configure: Succeeded
NOTE: Running task 2872 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_compile)
NOTE: recipe pipewire-1.6.12-r0: task do_compile: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_package: Succeeded
NOTE: Running task 2873 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_packagedata)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_packagedata: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_packagedata unihash changed to 103eba06e18508b9bd4ef1eba77a01783ecd45f743042a782e23df7a72d1197a
NOTE: Setscene tasks completed
NOTE: Running task 2874 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_create_spdx)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_create_spdx: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_create_spdx: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_compile: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2875 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_install)
NOTE: recipe pipewire-1.6.12-r0: task do_install: Started
NOTE: recipe pipewire-1.6.12-r0: task do_install: Succeeded
NOTE: Running task 2876 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_populate_sysroot)
NOTE: Running task 2877 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_package)
NOTE: recipe pipewire-1.6.12-r0: task do_populate_sysroot: Started
NOTE: recipe pipewire-1.6.12-r0: task do_package: Started
NOTE: recipe pipewire-1.6.12-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2878 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_prepare_recipe_sysroot)
NOTE: recipe wireplumber-0.5.19-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2879 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_configure)
NOTE: recipe wireplumber-0.5.19-r0: task do_configure: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_configure: Succeeded
NOTE: Running task 2880 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_configure_ptest_base)
NOTE: recipe wireplumber-0.5.19-r0: task do_configure_ptest_base: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2881 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_compile)
NOTE: recipe wireplumber-0.5.19-r0: task do_compile: Started
NOTE: recipe pipewire-1.6.12-r0: task do_package: Succeeded
NOTE: Running task 2882 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_packagedata)
NOTE: recipe pipewire-1.6.12-r0: task do_packagedata: Started
NOTE: recipe pipewire-1.6.12-r0: task do_packagedata: Succeeded
NOTE: Running task 2883 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_create_spdx)
NOTE: recipe pipewire-1.6.12-r0: task do_create_spdx: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_compile: Succeeded
NOTE: Running task 2884 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_compile_ptest_base)
NOTE: recipe wireplumber-0.5.19-r0: task do_compile_ptest_base: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2885 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_install)
NOTE: recipe wireplumber-0.5.19-r0: task do_install: Started
NOTE: recipe pipewire-1.6.12-r0: task do_create_spdx: Succeeded
NOTE: recipe wireplumber-0.5.19-r0: task do_install: Succeeded
NOTE: Running task 2886 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_install_ptest_base)
NOTE: recipe wireplumber-0.5.19-r0: task do_install_ptest_base: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2887 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_package)
NOTE: Running task 2888 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_populate_sysroot)
NOTE: recipe wireplumber-0.5.19-r0: task do_package: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_populate_sysroot: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_populate_sysroot: Succeeded
NOTE: recipe wireplumber-0.5.19-r0: task do_package: Succeeded
NOTE: Running task 2889 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_packagedata)
NOTE: recipe wireplumber-0.5.19-r0: task do_packagedata: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_packagedata: Succeeded
NOTE: Running task 2890 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_create_spdx)
NOTE: Running task 2891 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_package_write_ipk)
NOTE: Running task 2892 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_package_write_deb)
NOTE: Running task 2893 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_package_write_rpm)
NOTE: Running task 2894 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb:do_package_qa)
NOTE: recipe wireplumber-0.5.19-r0: task do_create_spdx: Started
NOTE: Running task 2895 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_package_write_ipk)
NOTE: recipe wireplumber-0.5.19-r0: task do_package_write_ipk: Started
NOTE: Running task 2896 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_package_write_deb)
NOTE: recipe wireplumber-0.5.19-r0: task do_package_write_deb: Started
NOTE: Running task 2897 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_package_write_rpm)
NOTE: recipe wireplumber-0.5.19-r0: task do_package_write_rpm: Started
NOTE: Running task 2898 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_package_qa)
NOTE: recipe wireplumber-0.5.19-r0: task do_package_qa: Started
NOTE: recipe pipewire-1.6.12-r0: task do_package_write_deb: Started
NOTE: recipe pipewire-1.6.12-r0: task do_package_write_ipk: Started
NOTE: recipe pipewire-1.6.12-r0: task do_package_write_rpm: Started
NOTE: recipe pipewire-1.6.12-r0: task do_package_qa: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_create_spdx: Succeeded
NOTE: Running task 2899 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_create_package_spdx)
NOTE: recipe pipewire-1.6.12-r0: task do_create_package_spdx: Started
NOTE: recipe wireplumber-0.5.19-r0: task do_package_write_ipk: Succeeded
NOTE: recipe wireplumber-0.5.19-r0: task do_package_write_rpm: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_package_write_ipk: Succeeded
NOTE: recipe wireplumber-0.5.19-r0: task do_package_qa: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_create_package_spdx: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_package_write_rpm: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_package_qa: Succeeded
NOTE: recipe wireplumber-0.5.19-r0: task do_package_write_deb: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_package_write_deb: Succeeded
NOTE: Running noexec task 2900 of 2900 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_build)
NOTE: Tasks Summary: Attempted 2900 tasks of which 2492 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds

Summary: There were 34 ERROR messages, returning a non-zero exit code.
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-src went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-dbg went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package liblzma went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-ptest went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-staticdev went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-dev went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-doc went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-ca went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-cs went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-da went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-de went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-eo went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-es went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-fi went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-fr went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-hr went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-hu went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-it went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-ka went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-ko went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-nl went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-pl went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-pt went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-pt-br went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-ro went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-sr went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-sv went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-tr went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-uk went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-vi went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-zh-cn went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-zh-tw went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: Fatal QA errors were found, failing task.

--===============7588164773809619384==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/pipewire/gstreamer1.0-pipewire: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/gstreamer1.0-pipewire: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire: SRC_URI changed from "git://gitlab.freedesktop.org/pipewire/pipewire.git;branch=1.6;protocol=https;tag=1.6.11 file://0001-pipewire-compress-offload.patch file://0002-spa-plugins-alsa-acp-compat.h-p-is-already-const-do-.patch file://0003-spa-libcamera-device-0.8-compatibility.patch" to "git://gitlab.freedesktop.org/pipewire/pipewire.git;branch=1.6;protocol=https;tag=1.6.12 file://0001-pipewire-compress-offload.patch file://0002-spa-plugins-alsa-acp-compat.h-p-is-already-const-do-.patch"
packages/x86-64-v3-poky-linux/pipewire: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/libpipewire: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/libpipewire: FILELIST: removed "/usr/lib/libpipewire-0.3.so.0.1611.0", added "/usr/lib/libpipewire-0.3.so.0.1612.0"
packages/x86-64-v3-poky-linux/pipewire/libpipewire: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/libpipewire: PKGSIZE changed from 1332900 to 1336996 (+0%)
packages/x86-64-v3-poky-linux/pipewire/pipewire-aes67: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-aes67: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-alsa-card-profile: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-alsa-card-profile: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-alsa: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-alsa: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-dbg: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-dbg: FILELIST: removed "/usr/lib/.debug/libpipewire-0.3.so.0.1611.0", added "/usr/lib/.debug/libpipewire-0.3.so.0.1612.0"
packages/x86-64-v3-poky-linux/pipewire/pipewire-dbg: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-dbg: PKGSIZE changed from 47873624 to 47907512 (+0%)
packages/x86-64-v3-poky-linux/pipewire/pipewire-dev: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-dev: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-dev: PKGSIZE changed from 1018238 to 1018534 (+0%)
packages/x86-64-v3-poky-linux/pipewire/pipewire-doc: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-doc: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-jack: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-jack: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-af: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-af: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ar: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ar: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-as: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-as: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-be: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-be: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-bg: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-bg: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-bn-in: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-bn-in: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ca: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ca: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-cs: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-cs: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-da: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-da: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-de-ch: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-de-ch: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-de: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-de: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-el: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-el: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-eo: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-eo: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-es: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-es: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-fi: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-fi: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-fr: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-fr: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-gl: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-gl: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-gu: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-gu: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-he: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-he: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-hi: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-hi: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-hr: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-hr: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-hu: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-hu: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-id: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-id: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-it: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-it: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ja: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ja: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ka: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ka: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-kk: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-kk: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-kn: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-kn: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ko: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ko: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-lt: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-lt: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ml: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ml: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-mr: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-mr: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-my: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-my: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-nl: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-nl: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-nn: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-nn: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-oc: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-oc: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-or: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-or: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-pa: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-pa: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-pl: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-pl: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-pt-br: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-pt-br: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-pt: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-pt: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ro: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ro: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ru: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ru: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-si: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-si: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-sk: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-sk: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-sl: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-sl: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-sr+latin: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-sr+latin: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-sr: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-sr: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-sv: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-sv: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ta: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-ta: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-te: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-te: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-tr: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-tr: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-uk: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-uk: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-zh-cn: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-zh-cn: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-zh-tw: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-locale-zh-tw: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-access: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-access: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-adapter: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-adapter: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-avb: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-avb: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-client-device: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-client-device: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-client-node: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-client-node: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-combine-stream: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-combine-stream: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-echo-cancel: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-echo-cancel: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-fallback-sink: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-fallback-sink: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-filter-chain: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-filter-chain: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-link-factory: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-link-factory: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-loopback: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-loopback: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-meta: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-meta: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-metadata: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-metadata: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-netjack2-driver: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-netjack2-driver: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-netjack2-manager: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-netjack2-manager: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-parametric-equalizer: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-parametric-equalizer: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-pipe-tunnel: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-pipe-tunnel: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-portal: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-portal: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-profiler: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-profiler: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-protocol-native: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-protocol-native: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-protocol-pulse: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-protocol-pulse: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-protocol-simple: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-protocol-simple: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-raop-discover: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-raop-discover: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-raop-sink: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-raop-sink: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-rt: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-rt: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-rtp-sap: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-rtp-sap: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-rtp-session: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-rtp-session: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-rtp-sink: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-rtp-sink: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-rtp-source: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-rtp-source: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-session-manager: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-session-manager: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-snapcast-discover: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-snapcast-discover: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-spa-device-factory: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-spa-device-factory: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-spa-device: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-spa-device: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-spa-node-factory: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-spa-node-factory: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-spa-node: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-spa-node: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-vban-recv: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-vban-recv: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-vban-send: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-vban-send: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-zeroconf-discover: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules-zeroconf-discover: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-modules: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-pulse: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-pulse: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-aec-null: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-aec-null: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-alsa: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-alsa: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-audioconvert: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-audioconvert: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-audiomixer: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-audiomixer: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-audiotestsrc: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-audiotestsrc: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-avb: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-avb: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-bluez5: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-bluez5: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-codec-bluez5-faststream: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-codec-bluez5-faststream: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-codec-bluez5-g722: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-codec-bluez5-g722: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-codec-bluez5-hfp-cvsd: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-codec-bluez5-hfp-cvsd: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-codec-bluez5-hfp-msbc: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-codec-bluez5-hfp-msbc: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-codec-bluez5-sbc: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-codec-bluez5-sbc: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-control: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-control: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-dbus: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-dbus: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-ffmpeg: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-ffmpeg: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-filter-graph-plugin-builtin: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-filter-graph-plugin-builtin: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-filter-graph-plugin-ffmpeg: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-filter-graph-plugin-ffmpeg: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-filter-graph-plugin-ladspa: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-filter-graph-plugin-ladspa: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-filter-graph: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-filter-graph: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-journal: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-journal: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-meta: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-meta: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-support: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-support: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-v4l2: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-v4l2: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-v4l2: PKGSIZE changed from 133648 to 137744 (+3%)
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-videoconvert: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-videoconvert: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-videotestsrc: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-videotestsrc: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-volume: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-volume: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-vulkan: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins-vulkan: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-plugins: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-tools: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-spa-tools: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-src: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-src: FILELIST: directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/bluez5/g722 -> /usr/src/debug/pipewire/1.6.12/spa/plugins/bluez5/g722, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/v4l2 -> /usr/src/debug/pipewire/1.6.12/spa/plugins/v4l2, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/support -> /usr/src/debug/pipewire/1.6.12/spa/plugins/support, directory renamed /usr/src/debug/pipewire/1.6.11/src/pipewire/extensions -> /usr/src/debug/pipewire/1.6.12/src/pipewire/extensions, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/param/bluetooth -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/param/bluetooth, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/avb/avbtp -> /usr/src/debug/pipewire/1.6.12/spa/plugins/avb/avbtp, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/support -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/support, directory renamed /us
 r/src/debug/pipewire/1.6.11/spa/lib -> /usr/src/debug/pipewire/1.6.12/spa/lib, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/control -> /usr/src/debug/pipewire/1.6.12/spa/plugins/control, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-client-node -> /usr/src/debug/pipewire/1.6.12/src/modules/module-client-node, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/param -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/param, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-vban -> /usr/src/debug/pipewire/1.6.12/src/modules/module-vban, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-protocol-pulse/modules -> /usr/src/debug/pipewire/1.6.12/src/modules/module-protocol-pulse/modules, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-rtp -> /usr/src/debug/pipewire/1.6.12/src/modules/module-rtp, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/buffer -> /usr/src/debug/
 pipewire/1.6.12/spa/include/spa/buffer, directory renamed /usr/src/debug/pipewire/1.6.11/src/pipewire/extensions/session-manager -> /usr/src/debug/pipewire/1.6.12/src/pipewire/extensions/session-manager, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/param/audio -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/param/audio, directory renamed /usr/src/debug/pipewire/1.6.11/pipewire-v4l2/src -> /usr/src/debug/pipewire/1.6.12/pipewire-v4l2/src, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/graph -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/graph, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-adapter -> /usr/src/debug/pipewire/1.6.12/src/modules/module-adapter, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-netjack2 -> /usr/src/debug/pipewire/1.6.12/src/modules/module-netjack2, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/bluez5 -> /usr/src/debug/pipewire/1.6.12/spa/plugins/bluez5, direc
 tory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-client-device -> /usr/src/debug/pipewire/1.6.12/src/modules/module-client-device, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/control -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/control, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-metadata -> /usr/src/debug/pipewire/1.6.12/src/modules/module-metadata, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/filter-graph -> /usr/src/debug/pipewire/1.6.12/spa/plugins/filter-graph, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-protocol-native -> /usr/src/debug/pipewire/1.6.12/src/modules/module-protocol-native, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules -> /usr/src/debug/pipewire/1.6.12/src/modules, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/param/video -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/param/video, directory renamed /usr/src/debug/pipewire/1.
 6.11/spa/include/spa/pod -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/pod, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/utils -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/utils, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/debug -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/debug, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/alsa/acp -> /usr/src/debug/pipewire/1.6.12/spa/plugins/alsa/acp, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/audioconvert -> /usr/src/debug/pipewire/1.6.12/spa/plugins/audioconvert, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/videoconvert -> /usr/src/debug/pipewire/1.6.12/spa/plugins/videoconvert, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-avb -> /usr/src/debug/pipewire/1.6.12/src/modules/module-avb, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/vulkan -> /usr/src/debug/pipewire/1.6.12/spa/plugins/vulkan, directory renam
 ed /usr/src/debug/pipewire/1.6.11/src/modules/module-profiler -> /usr/src/debug/pipewire/1.6.12/src/modules/module-profiler, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/spa -> /usr/src/debug/pipewire/1.6.12/src/modules/spa, directory renamed /usr/src/debug/pipewire/1.6.11/include/valgrind -> /usr/src/debug/pipewire/1.6.12/include/valgrind, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-session-manager/client-session -> /usr/src/debug/pipewire/1.6.12/src/modules/module-session-manager/client-session, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/node -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/node, directory renamed /usr/src/debug/pipewire/1.6.11/src/pipewire -> /usr/src/debug/pipewire/1.6.12/src/pipewire, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/monitor -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/monitor, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/aec -> /usr/src/debug/pip
 ewire/1.6.12/spa/plugins/aec, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/alsa -> /usr/src/debug/pipewire/1.6.12/spa/plugins/alsa, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-avb/aecp-aem-cmds-resps -> /usr/src/debug/pipewire/1.6.12/src/modules/module-avb/aecp-aem-cmds-resps, directory renamed /usr/src/debug/pipewire/1.6.11/spa/tools -> /usr/src/debug/pipewire/1.6.12/spa/tools, directory renamed /usr/src/debug/pipewire/1.6.11/src/daemon -> /usr/src/debug/pipewire/1.6.12/src/daemon, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-raop -> /usr/src/debug/pipewire/1.6.12/src/modules/module-raop, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/avb -> /usr/src/debug/pipewire/1.6.12/spa/plugins/avb, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-zeroconf-discover -> /usr/src/debug/pipewire/1.6.12/src/modules/module-zeroconf-discover, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/mo
 dule-session-manager -> /usr/src/debug/pipewire/1.6.12/src/modules/module-session-manager, directory renamed /usr/src/debug/pipewire/1.6.11/src/gst -> /usr/src/debug/pipewire/1.6.12/src/gst, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/audiotestsrc -> /usr/src/debug/pipewire/1.6.12/spa/plugins/audiotestsrc, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/videotestsrc -> /usr/src/debug/pipewire/1.6.12/spa/plugins/videotestsrc, directory renamed /usr/src/debug/pipewire/1.6.11/pipewire-alsa/alsa-plugins -> /usr/src/debug/pipewire/1.6.12/pipewire-alsa/alsa-plugins, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-session-manager/client-endpoint -> /usr/src/debug/pipewire/1.6.12/src/modules/module-session-manager/client-endpoint, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/filter-graph -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/filter-graph, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include-private/spa
 -private -> /usr/src/debug/pipewire/1.6.12/spa/include-private/spa-private, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/audiomixer -> /usr/src/debug/pipewire/1.6.12/spa/plugins/audiomixer, directory renamed /usr/src/debug/pipewire/1.6.11/spa/include/spa/interfaces/audio -> /usr/src/debug/pipewire/1.6.12/spa/include/spa/interfaces/audio, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/volume -> /usr/src/debug/pipewire/1.6.12/spa/plugins/volume, directory renamed /usr/src/debug/pipewire/1.6.11/spa/plugins/ffmpeg -> /usr/src/debug/pipewire/1.6.12/spa/plugins/ffmpeg, directory renamed /usr/src/debug/pipewire/1.6.11/src/tools -> /usr/src/debug/pipewire/1.6.12/src/tools, directory renamed /usr/src/debug/pipewire/1.6.11/src/modules/module-protocol-pulse -> /usr/src/debug/pipewire/1.6.12/src/modules/module-protocol-pulse
packages/x86-64-v3-poky-linux/pipewire/pipewire-src: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-src: PKGSIZE changed from 11294167 to 11303499 (+0%)
packages/x86-64-v3-poky-linux/pipewire/pipewire-staticdev: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-staticdev: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-tools: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-tools: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire-v4l2: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire-v4l2: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
packages/x86-64-v3-poky-linux/pipewire/pipewire: PV changed from "1.6.11" to "1.6.12"
packages/x86-64-v3-poky-linux/pipewire/pipewire: PKGV changed from 1.6.11 [default] to 1.6.12 [default]
Changes to packages/x86-64-v3-poky-linux/pipewire (sysroot):
  /usr/lib/libpipewire-0.3.so.0 changed symlink target from libpipewire-0.3.so.0.1611.0 to libpipewire-0.3.so.0.1612.0
  /usr/lib/libpipewire-0.3.so.0.1611.0 moved to /usr/lib/libpipewire-0.3.so.0.1612.0
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dbg: PKGSIZE changed from 9058408 to 9058928 (+0%)

--===============7588164773809619384==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-pipewire-upgrade-1.6.11-1.6.12.patch"

RnJvbSAwNzQ4OTFiOWI2MjcyN2Q3MzFiMzE2YmUxNmY2OGYwYjllZmRkYzljIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAwNjoyNzoxMiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHBp
cGV3aXJlOiB1cGdyYWRlIDEuNi4xMSAtPiAxLjYuMTIKCiMgUGlwZVdpcmUgMS42LjEyICgyMDI2
LTExLTI2KQoKVGhpcyBpcyBhIGJ1Z2ZpeCByZWxlYXNlIHRoYXQgaXMgQVBJIGFuZCBBQkkgY29t
cGF0aWJsZSB3aXRoIHRoZSBwcmV2aW91cwoxLjYueCByZWxlYXNlcy4KCiMjIEhpZ2hsaWdodHMK
ICAtIEltcHJvdmUgdjRsMiBlcnJvciBoYW5kbGluZyBhbmQgY29tcGF0aWJpbGl0eS4KICAtIEZp
eCBzb21lIHRocmVhZCBpc3N1ZXMgaW4gSkFDSy4KICAtIEltcHJvdmUgbGluayBwZXJtaXNzaW9u
IGNoZWNrcy4KICAtIFZhcmlvdXMgc21hbGwgZml4ZXMgYW5kIGltcHJvdmVtZW50cy4KCiMjIFBp
cGVXaXJlCiAgLSBGaXggcmFjZSBpbiBxdWljayBzdGFydC9zdG9wIG9mIHRocmVhZCBhbmQgZGF0
YSBsb29wLgogIC0gSW1wcm92ZSBwZXJtaXNzaW9uIGNoZWNrcyBvbiBsaW5rcy4KICAtIEFuIGVt
cHR5IGNvbmZpZyBmaWxlIG5vIGxvbmdlciBjYXVzZXMgYSB3YXJuaW5nLgogIC0gRml4IGEgcG90
ZW50aWFsIGNyYXNoIHdoZW4gZ2xvYmFscyBhcmUgZGVzdHJveWVkIGJlY2F1c2Ugb2YKICAgIHBl
cm1pc3Npb24gY2hhbmdlcy4KCiMjIE1vZHVsZXMKICAtIEF2b2lkIHBvdGVudGlhbCBjcmFzaCB3
aGVuIGZkIGFsbG9jYXRpb24gZmFpbHMgaW4gY2xpZW50LW5vZGUuCgojIyBTUEEKICAtIERvIHNv
bWUgZXh0cmEgY2hlY2tzIGluIHY0bDIgZm9yIGJ1Z2d5IGRyaXZlcnMuCiAgLSBGaXggdjRsMiBw
cm9wZXJ0eSBlbnVtZXJhdGlvbi4KICAtIEFkZCBsaWJjYW1lcmEgMC44IGNvbXBhdGliaWxpdHku
CiAgLSBJbXByb3ZlIHY0bDIgY29tcGF0aWJpbGl0eSBhbmQgaGFuZGxlIGVycm9ycyBiZXR0ZXIu
CgojIyBwdWxzZS1zZXJ2ZXIKICAtIERvbid0IHVzZSBtb25pdG9yIG5vZGVzIGFzIGEgZGVmYXVs
dCBzb3VyY2UuCiAgLSBBdm9pZCB1cGRhdGluZyBwcml2YXRlIHBpcGV3aXJlIHByb3BlcnRpZXMu
CiAgLSBBdm9pZCByaW5nYnVmZmVyIHdyYXBhcm91bmRzLgoKIyMgR1N0cmVhbWVyCiAgLSBJbXBy
b3ZlIGZvcm1hdCBwYXJzaW5nIGFuZCBlbnVtZXJhdGlvbi4KICAtIEF2b2lkIHNvbWUgZGVhZGxv
Y2tzIGFuZCBhZGQgbG9ja3Mgd2hlcmUgbmVlZGVkLgogIC0gRml4ZXMgZm9yIDMyLWJpdCBhcmNo
aXRlY3R1cmVzLgogIC0gRml4IHBvdGVudGlhbCBjcmFzaCBpbiBkZXZpY2UgcHJvYmluZy4KCiMj
IEFMU0EKICAtIEhhbmRsZSBzZXJ2ZXIgZGlzY29ubmVjdCBlcnJvcnMgYmV0dGVyIGFuZCBhdm9p
ZCBtZW1vcnkgbGVhay4KCiMjIEpBQ0sKICAtIEF2b2lkIGRlYWRsb2NrIGluIHNodXRkb3duLgog
IC0gUmVzcGVjdCB0aHJlYWQgY3JlYXRvciBmb3IgZXZlbnQgcXVldWVzLiBGaXhlcyBjcmFzaGVz
IGluIFdJTkUuCgpPbGRlciB2ZXJzaW9uczoKLS0tCiAuLi4vMDAwMS1waXBld2lyZS1jb21wcmVz
cy1vZmZsb2FkLnBhdGNoICAgICAgfCA3MyArKysrKysrKystLS0tLS0tLS0tCiAuLi4tYWNwLWNv
bXBhdC5oLXAtaXMtYWxyZWFkeS1jb25zdC1kby0ucGF0Y2ggfCAgMiArLQogLi4uYS1saWJjYW1l
cmEtZGV2aWNlLTAuOC1jb21wYXRpYmlsaXR5LnBhdGNoIHwgNTAgLS0tLS0tLS0tLS0tLQogLi4u
e3BpcGV3aXJlXzEuNi4xMS5iYiA9PiBwaXBld2lyZV8xLjYuMTIuYmJ9IHwgMTAgKy0tCiA0IGZp
bGVzIGNoYW5nZWQsIDQxIGluc2VydGlvbnMoKyksIDk0IGRlbGV0aW9ucygtKQogZGVsZXRlIG1v
ZGUgMTAwNjQ0IG1ldGEvcmVjaXBlcy1tdWx0aW1lZGlhL3BpcGV3aXJlL3BpcGV3aXJlLzAwMDMt
c3BhLWxpYmNhbWVyYS1kZXZpY2UtMC44LWNvbXBhdGliaWxpdHkucGF0Y2gKIHJlbmFtZSBtZXRh
L3JlY2lwZXMtbXVsdGltZWRpYS9waXBld2lyZS97cGlwZXdpcmVfMS42LjExLmJiID0+IHBpcGV3
aXJlXzEuNi4xMi5iYn0gKDk4JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtbXVsdGltZWRp
YS9waXBld2lyZS9waXBld2lyZS8wMDAxLXBpcGV3aXJlLWNvbXByZXNzLW9mZmxvYWQucGF0Y2gg
Yi9tZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9waXBld2lyZS9waXBld2lyZS8wMDAxLXBpcGV3aXJl
LWNvbXByZXNzLW9mZmxvYWQucGF0Y2gKaW5kZXggOGE4ODRkNjRjZC4uMWExN2U1YTcwZSAxMDA2
NDQKLS0tIGEvbWV0YS9yZWNpcGVzLW11bHRpbWVkaWEvcGlwZXdpcmUvcGlwZXdpcmUvMDAwMS1w
aXBld2lyZS1jb21wcmVzcy1vZmZsb2FkLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1tdWx0aW1l
ZGlhL3BpcGV3aXJlL3BpcGV3aXJlLzAwMDEtcGlwZXdpcmUtY29tcHJlc3Mtb2ZmbG9hZC5wYXRj
aApAQCAtMSw0ICsxLDQgQEAKLUZyb20gMzQ1ZTRiMDMzYzJmZjY5YWI3YWEwMmExMjNmNjA0MWI4
NzhmN2ZiOSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gNDA1ZDRlNGMwNTBjOGQ3MDUz
MzllYzgwNTJkODlkZTFjNTFmMzg4NSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEhh
cnNoIFJhaSA8aGFyc2gucmFpQG9zcy5xdWFsY29tbS5jb20+CiBEYXRlOiBUdWUsIDE2IEp1biAy
MDI2IDE5OjIxOjM3ICswNTMwCiBTdWJqZWN0OiBbUEFUQ0hdIHB1bHNlOiBlbmFibGUgTVAzIGNv
bXByZXNzZWQgb2ZmbG9hZCB2aWEgUHVsc2UKQEAgLTE5LDcgKzE5LDcgQEAgU2lnbmVkLW9mZi1i
eTogSGFyc2ggUmFpIDxoYXJzaC5yYWlAb3NzLnF1YWxjb21tLmNvbT4KICBjcmVhdGUgbW9kZSAx
MDA2NDQgc3JjL21vZHVsZXMvbW9kdWxlLXByb3RvY29sLXB1bHNlL21vZHVsZXMvbW9kdWxlLWNv
bXByZXNzLW9mZmxvYWQtc2luay5jCiAKIGRpZmYgLS1naXQgYS9zcmMvbW9kdWxlcy9tZXNvbi5i
dWlsZCBiL3NyYy9tb2R1bGVzL21lc29uLmJ1aWxkCi1pbmRleCA1OWY0NmFlLi45MDA4NzFkIDEw
MDY0NAoraW5kZXggNTlmNDZhZTEzLi45MDA4NzFkYWMgMTAwNjQ0CiAtLS0gYS9zcmMvbW9kdWxl
cy9tZXNvbi5idWlsZAogKysrIGIvc3JjL21vZHVsZXMvbWVzb24uYnVpbGQKIEBAIC0zMjQsNiAr
MzI0LDggQEAgcGlwZXdpcmVfbW9kdWxlX3Byb3RvY29sX3B1bHNlX3NvdXJjZXMgPSBbCkBAIC0z
Myw3ICszMyw3IEBAIGluZGV4IDU5ZjQ2YWUuLjkwMDg3MWQgMTAwNjQ0CiAgICAnbW9kdWxlLXBy
b3RvY29sLXB1bHNlL21vZHVsZXMvbW9kdWxlLWVjaG8tY2FuY2VsLmMnLAogZGlmZiAtLWdpdCBh
L3NyYy9tb2R1bGVzL21vZHVsZS1wcm90b2NvbC1wdWxzZS9tb2R1bGVzL21vZHVsZS1jb21wcmVz
cy1vZmZsb2FkLWZvcndhcmRlci5jIGIvc3JjL21vZHVsZXMvbW9kdWxlLXByb3RvY29sLXB1bHNl
L21vZHVsZXMvbW9kdWxlLWNvbXByZXNzLW9mZmxvYWQtZm9yd2FyZGVyLmMKIG5ldyBmaWxlIG1v
ZGUgMTAwNjQ0Ci1pbmRleCAwMDAwMDAwLi4zMzA1NGU0CitpbmRleCAwMDAwMDAwMDAuLjMzMDU0
ZTRiYQogLS0tIC9kZXYvbnVsbAogKysrIGIvc3JjL21vZHVsZXMvbW9kdWxlLXByb3RvY29sLXB1
bHNlL21vZHVsZXMvbW9kdWxlLWNvbXByZXNzLW9mZmxvYWQtZm9yd2FyZGVyLmMKIEBAIC0wLDAg
KzEsNjQ5IEBACkBAIC02ODgsNyArNjg4LDcgQEAgaW5kZXggMDAwMDAwMC4uMzMwNTRlNAogK307
CiBkaWZmIC0tZ2l0IGEvc3JjL21vZHVsZXMvbW9kdWxlLXByb3RvY29sLXB1bHNlL21vZHVsZXMv
bW9kdWxlLWNvbXByZXNzLW9mZmxvYWQtc2luay5jIGIvc3JjL21vZHVsZXMvbW9kdWxlLXByb3Rv
Y29sLXB1bHNlL21vZHVsZXMvbW9kdWxlLWNvbXByZXNzLW9mZmxvYWQtc2luay5jCiBuZXcgZmls
ZSBtb2RlIDEwMDY0NAotaW5kZXggMDAwMDAwMC4uMjQzY2M4ZQoraW5kZXggMDAwMDAwMDAwLi4y
NDNjYzhlOGIKIC0tLSAvZGV2L251bGwKICsrKyBiL3NyYy9tb2R1bGVzL21vZHVsZS1wcm90b2Nv
bC1wdWxzZS9tb2R1bGVzL21vZHVsZS1jb21wcmVzcy1vZmZsb2FkLXNpbmsuYwogQEAgLTAsMCAr
MSwyOTMgQEAKQEAgLTk4NiwyMyArOTg2LDIzIEBAIGluZGV4IDAwMDAwMDAuLjI0M2NjOGUKICsJ
LmRhdGFfc2l6ZSAgPSBzaXplb2Yoc3RydWN0IG1vZHVsZV9jb21wcmVzc19vZmZsb2FkX3Npbmtf
ZGF0YSksCiArfTsKIGRpZmYgLS1naXQgYS9zcmMvbW9kdWxlcy9tb2R1bGUtcHJvdG9jb2wtcHVs
c2UvcHVsc2Utc2VydmVyLmMgYi9zcmMvbW9kdWxlcy9tb2R1bGUtcHJvdG9jb2wtcHVsc2UvcHVs
c2Utc2VydmVyLmMKLWluZGV4IGViMzIzM2IuLjYxZjBkZmIgMTAwNjQ0CitpbmRleCA4MzIxZmU3
MDMuLmQ5ZDY5ZGU1NiAxMDA2NDQKIC0tLSBhL3NyYy9tb2R1bGVzL21vZHVsZS1wcm90b2NvbC1w
dWxzZS9wdWxzZS1zZXJ2ZXIuYwogKysrIGIvc3JjL21vZHVsZXMvbW9kdWxlLXByb3RvY29sLXB1
bHNlL3B1bHNlLXNlcnZlci5jCi1AQCAtODQsNiArODQsOSBAQCBzdHJ1Y3QgdGVtcG9yYXJ5X21v
dmVfZGF0YSB7CitAQCAtODUsNiArODUsOSBAQCBzdHJ1Y3QgdGVtcG9yYXJ5X21vdmVfZGF0YSB7
CiAgCXVpbnQ4X3QgdXNlZDoxOwogIH07Ci0KKyAKICsvKiBCdWZmZXIgc2l6ZSB1c2VkIGZvciBj
b21wcmVzcy1vZmZsb2FkIHN0cmVhbXMgKGZyYW1lX3NpemUgPT0gMSkuICovCiArI2RlZmluZSBD
T01QUkVTU19PRkZMT0FEX0JVRl9TSVpFICAxNjQ4NHUKICsKICBzdGF0aWMgc3RydWN0IHNhbXBs
ZSAqZmluZF9zYW1wbGUoc3RydWN0IGltcGwgKmltcGwsIHVpbnQzMl90IGluZGV4LCBjb25zdCBj
aGFyICpuYW1lKQogIHsKICAJdW5pb24gcHdfbWFwX2l0ZW0gKml0ZW07Ci1AQCAtMTE5OSwxMCAr
MTIwMiwxOCBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IHNwYV9wb2QgKmdldF9idWZmZXJzX3BhcmFt
KHN0cnVjdCBzdHJlYW0gKnMsCitAQCAtMTIwMCwxMCArMTIwMywxOCBAQCBzdGF0aWMgY29uc3Qg
c3RydWN0IHNwYV9wb2QgKmdldF9idWZmZXJzX3BhcmFtKHN0cnVjdCBzdHJlYW0gKnMsCiAgCWJs
b2NrcyA9IDE7CiAgCXN0cmlkZSA9IHMtPmZyYW1lX3NpemU7Ci0KKyAKICsJLyogY29tcHJlc3Nl
ZCBvZmZsb2FkIHVzZXMgYnl0ZSBncmFudWxhcml0eSAqLwogKwlpZiAocy0+ZnJhbWVfc2l6ZSA9
PSAxKSB7CiArCQlzaXplID0gQ09NUFJFU1NfT0ZGTE9BRF9CVUZfU0laRTsKQEAgLTEwMTEsMTcg
KzEwMTEsMTcgQEAgaW5kZXggZWIzMjMzYi4uNjFmMGRmYiAxMDA2NDQKICsJfQogKwogIAlzaXpl
ID0gZGVmcy0+cXVhbnR1bV9saW1pdCAqIHMtPmZyYW1lX3NpemU7Ci0KKyAKICAJcHdfbG9nX2lu
Zm8oIlslc10gc3RyaWRlICVkIHNpemUgJXUiLCBzLT5jbGllbnQtPm5hbWUsIHN0cmlkZSwgc2l6
ZSk7Ci0KKyAKICtidWlsZF9idWZmZXJzX3BhcmFtOgogIAlwYXJhbSA9IHNwYV9wb2RfYnVpbGRl
cl9hZGRfb2JqZWN0KGIsCiAgCQkJU1BBX1RZUEVfT0JKRUNUX1BhcmFtQnVmZmVycywgU1BBX1BB
UkFNX0J1ZmZlcnMsCiAgCQkJU1BBX1BBUkFNX0JVRkZFUlNfYnVmZmVycywgU1BBX1BPRF9DSE9J
Q0VfUkFOR0VfSW50KE1JTl9CVUZGRVJTLAotQEAgLTEyMjgsNiArMTIzOSwyMyBAQCBzdGF0aWMg
dm9pZCBzdHJlYW1fcGFyYW1fY2hhbmdlZCh2b2lkICpkYXRhLCB1aW50MzJfdCBpZCwgY29uc3Qg
c3RydWN0IHNwYV9wb2QgKgorQEAgLTEyMjksNiArMTI0MCwyMyBAQCBzdGF0aWMgdm9pZCBzdHJl
YW1fcGFyYW1fY2hhbmdlZCh2b2lkICpkYXRhLCB1aW50MzJfdCBpZCwgY29uc3Qgc3RydWN0IHNw
YV9wb2QgKgogIAlpZiAoaWQgIT0gU1BBX1BBUkFNX0Zvcm1hdCB8fCBwYXJhbSA9PSBOVUxMKQog
IAkJcmV0dXJuOwotCisgCiArCS8qIEZvciBjb21wcmVzcy1vZmZsb2FkIHN0cmVhbXMsIGZvcmNl
IGJ5dGUtZ3JhbnVsYXJpdHkgcmVnYXJkbGVzcwogKwkgKiBvZiBuZWdvdGlhdGVkIGZvcm1hdCAo
d2UgY29ubmVjdCB3aXRoIFMxNkxFIGJ1dCBkYXRhIGlzIGNvbXByZXNzZWQpLiAqLwogKwl7CkBA
IC0xMDQyLDIwICsxMDQyLDIwIEBAIGluZGV4IGViMzIzM2IuLjYxZjBkZmIgMTAwNjQ0CiAgCWlm
ICgocmVzID0gZm9ybWF0X3BhcnNlX3BhcmFtKHBhcmFtLCBmYWxzZSwgJnN0cmVhbS0+c3MsICZz
dHJlYW0tPm1hcCwgTlVMTCwgTlVMTCkpIDwgMCkgewogIAkJcHdfc3RyZWFtX3NldF9lcnJvcihz
dHJlYW0tPnN0cmVhbSwgcmVzLCAiZm9ybWF0IG5vdCBzdXBwb3J0ZWQiKTsKICAJCXJldHVybjsK
LUBAIC0xMjQzLDYgKzEyNzEsOSBAQCBzdGF0aWMgdm9pZCBzdHJlYW1fcGFyYW1fY2hhbmdlZCh2
b2lkICpkYXRhLCB1aW50MzJfdCBpZCwgY29uc3Qgc3RydWN0IHNwYV9wb2QgKgorQEAgLTEyNDQs
NiArMTI3Miw5IEBAIHN0YXRpYyB2b2lkIHN0cmVhbV9wYXJhbV9jaGFuZ2VkKHZvaWQgKmRhdGEs
IHVpbnQzMl90IGlkLCBjb25zdCBzdHJ1Y3Qgc3BhX3BvZCAqCiAgCQlyZXR1cm47CiAgCX0KICAJ
c3RyZWFtLT5yYXRlID0gc3RyZWFtLT5zcy5yYXRlOwogK3N0cmVhbV9wYXJhbV9mb3JtYXRfZG9u
ZToKICsJcHdfbG9nX2RlYnVnKCJbJXNdIHN0cmVhbSBwYXJhbSBkb25lOiBmcmFtZV9zaXplPSV1
IHJhdGU9JXUgc3MuZm9ybWF0PSV1IiwKICsJCQlzdHJlYW0tPmNsaWVudC0+bmFtZSwgc3RyZWFt
LT5mcmFtZV9zaXplLCBzdHJlYW0tPnJhdGUsIHN0cmVhbS0+c3MuZm9ybWF0KTsKLQorIAogIAlp
ZiAoc3RyZWFtLT5jcmVhdGVfdGFnICE9IFNQQV9JRF9JTlZBTElEKSB7CiAgCQlzdHJ1Y3QgcHdf
bWFuYWdlcl9vYmplY3QgKnBlZXI7Ci1AQCAtMTU4Myw2ICsxNjE0LDk4IEBAIHN0YXRpYyB2b2lk
IGxvZ19mb3JtYXRfaW5mbyhzdHJ1Y3QgaW1wbCAqaW1wbCwgZW51bSBzcGFfbG9nX2xldmVsIGxl
dmVsLCBzdHJ1Y3QKK0BAIC0xNjAzLDYgKzE2MzQsOTggQEAgc3RhdGljIHZvaWQgbG9nX2Zvcm1h
dF9pbmZvKHN0cnVjdCBpbXBsICppbXBsLCBlbnVtIHNwYV9sb2dfbGV2ZWwgbGV2ZWwsIHN0cnVj
dAogIAkJCQlpbXBsLCBpdC0+a2V5LCBpdC0+dmFsdWUpOwogIH0KLQorIAogK3N0YXRpYyBjb25z
dCBzdHJ1Y3Qgc3BhX3BvZCAqYnVpbGRfY29tcHJlc3Nfb2ZmbG9hZF9mb3JtYXQoc3RydWN0IHNw
YV9wb2RfYnVpbGRlciAqYiwKICsJCXVpbnQzMl90IGlkLCBjb25zdCBzdHJ1Y3QgcHdfcHJvcGVy
dGllcyAqcHJvcHMsIHVpbnQzMl90ICpyYXRlKQogK3sKQEAgLTExNTEsNyArMTE1MSw3IEBAIGlu
ZGV4IGViMzIzM2IuLjYxZjBkZmIgMTAwNjQ0CiAgc3RhdGljIGludCBkb19jcmVhdGVfcGxheWJh
Y2tfc3RyZWFtKHN0cnVjdCBjbGllbnQgKmNsaWVudCwgdWludDMyX3QgY29tbWFuZCwgdWludDMy
X3QgdGFnLCBzdHJ1Y3QgbWVzc2FnZSAqbSkKICB7CiAgCXN0cnVjdCBpbXBsICppbXBsID0gY2xp
ZW50LT5pbXBsOwotQEAgLTE2MDksNyArMTczMiw4IEBAIHN0YXRpYyBpbnQgZG9fY3JlYXRlX3Bs
YXliYWNrX3N0cmVhbShzdHJ1Y3QgY2xpZW50ICpjbGllbnQsIHVpbnQzMl90IGNvbW1hbmQsIHVp
CitAQCAtMTYyOSw3ICsxNzUyLDggQEAgc3RhdGljIGludCBkb19jcmVhdGVfcGxheWJhY2tfc3Ry
ZWFtKHN0cnVjdCBjbGllbnQgKmNsaWVudCwgdWludDMyX3QgY29tbWFuZCwgdWkKICAJCW11dGVk
X3NldCA9IGZhbHNlLAogIAkJZmFpbF9vbl9zdXNwZW5kID0gZmFsc2UsCiAgCQlyZWxhdGl2ZV92
b2x1bWUgPSBmYWxzZSwKQEAgLTExNjEsMTAgKzExNjEsMTAgQEAgaW5kZXggZWIzMjMzYi4uNjFm
MGRmYiAxMDA2NDQKICAJc3RydWN0IHZvbHVtZSB2b2x1bWU7CiAgCXN0cnVjdCBwd19wcm9wZXJ0
aWVzICpwcm9wcyA9IE5VTEw7CiAgCXVpbnQ4X3Qgbl9mb3JtYXRzID0gMDsKLUBAIC0xNjY4LDYg
KzE3OTIsNjggQEAgc3RhdGljIGludCBkb19jcmVhdGVfcGxheWJhY2tfc3RyZWFtKHN0cnVjdCBj
bGllbnQgKmNsaWVudCwgdWludDMyX3QgY29tbWFuZCwgdWkKK0BAIC0xNjg4LDYgKzE4MTIsNjgg
QEAgc3RhdGljIGludCBkb19jcmVhdGVfcGxheWJhY2tfc3RyZWFtKHN0cnVjdCBjbGllbnQgKmNs
aWVudCwgdWludDMyX3QgY29tbWFuZCwgdWkKICAJfQogIAlvID0gZmluZF9kZXZpY2UoY2xpZW50
LCBzaW5rX2luZGV4LCBzaW5rX25hbWUsIHRydWUsICZpc19tb25pdG9yKTsKLQorIAogKwlpZiAo
byAhPSBOVUxMKSB7CiArCQljb25zdCBzdHJ1Y3QgcHdfbm9kZV9pbmZvICpuaW5mbyA9IG8tPmlu
Zm87CiArCQljb25zdCBzdHJ1Y3Qgc3BhX2RpY3QgKnNwID0gKG5pbmZvICYmIG5pbmZvLT5wcm9w
cykgPyBuaW5mby0+cHJvcHMgOiBOVUxMOwpAQCAtMTIzMCwyMCArMTIzMCwyMCBAQCBpbmRleCBl
YjMyMzNiLi42MWYwZGZiIDEwMDY0NAogIAlzcGFfemVybyhmaXhfc3MpOwogIAlzcGFfemVybyhm
aXhfbWFwKTsKICAJaWYgKChmaXhfZm9ybWF0IHx8IGZpeF9yYXRlIHx8IGZpeF9jaGFubmVscykg
JiYgbyAhPSBOVUxMKSB7Ci1AQCAtMTcxNSw2ICsxOTAxLDkgQEAgc3RhdGljIGludCBkb19jcmVh
dGVfcGxheWJhY2tfc3RyZWFtKHN0cnVjdCBjbGllbnQgKmNsaWVudCwgdWludDMyX3QgY29tbWFu
ZCwgdWkKK0BAIC0xNzM1LDYgKzE5MjEsOSBAQCBzdGF0aWMgaW50IGRvX2NyZWF0ZV9wbGF5YmFj
a19zdHJlYW0oc3RydWN0IGNsaWVudCAqY2xpZW50LCB1aW50MzJfdCBjb21tYW5kLCB1aQogIAkJ
CWdvdG8gZXJyb3JfcHJvdG9jb2w7CiAgCX0KLQorIAogKwljb21wcmVzc19vZmZsb2FkID0gcHdf
cHJvcGVydGllc19wYXJzZV9ib29sKAogKwkJCXB3X3Byb3BlcnRpZXNfZ2V0KHByb3BzLCAiY29t
cHJlc3Mub2ZmbG9hZCIpKTsKICsKICAJaWYgKGNsaWVudC0+dmVyc2lvbiA+PSAyMSkgewogIAkJ
aWYgKG1lc3NhZ2VfZ2V0KG0sCiAgCQkJCVRBR19VOCwgJm5fZm9ybWF0cywKLUBAIC0xNzMyLDcg
KzE5MjEsOSBAQCBzdGF0aWMgaW50IGRvX2NyZWF0ZV9wbGF5YmFja19zdHJlYW0oc3RydWN0IGNs
aWVudCAqY2xpZW50LCB1aW50MzJfdCBjb21tYW5kLCB1aQorQEAgLTE3NTIsNyArMTk0MSw5IEBA
IHN0YXRpYyBpbnQgZG9fY3JlYXRlX3BsYXliYWNrX3N0cmVhbShzdHJ1Y3QgY2xpZW50ICpjbGll
bnQsIHVpbnQzMl90IGNvbW1hbmQsIHVpCiAgCQkJCQkJVEFHX0lOVkFMSUQpIDwgMCkKICAJCQkJ
CWdvdG8gZXJyb3JfcHJvdG9jb2w7Ci0KKyAKIC0JCQkJaWYgKG5fcGFyYW1zIDwgTUFYX0ZPUk1B
VFMgJiYKICsJCQkJaWYgKGNvbXByZXNzX29mZmxvYWQpIHsKICsJCQkJCWxvZ19mb3JtYXRfaW5m
byhpbXBsLCBTUEFfTE9HX0xFVkVMX0RFQlVHLCAmZm9ybWF0KTsKQEAgLTEyNTEsNyArMTI1MSw3
IEBAIGluZGV4IGViMzIzM2IuLjYxZjBkZmIgMTAwNjQ0CiAgCQkJCSAgICAocGFyYW1zW25fcGFy
YW1zXSA9IGZvcm1hdF9pbmZvX2J1aWxkX3BhcmFtKCZiLAogIAkJCQkJCVNQQV9QQVJBTV9FbnVt
Rm9ybWF0LCAmZm9ybWF0LCAmcikpICE9IE5VTEwpIHsKICAJCQkJCW5fcGFyYW1zKys7Ci1AQCAt
MTc0Niw3ICsxOTM3LDIzIEBAIHN0YXRpYyBpbnQgZG9fY3JlYXRlX3BsYXliYWNrX3N0cmVhbShz
dHJ1Y3QgY2xpZW50ICpjbGllbnQsIHVpbnQzMl90IGNvbW1hbmQsIHVpCitAQCAtMTc2Niw3ICsx
OTU3LDIzIEBAIHN0YXRpYyBpbnQgZG9fY3JlYXRlX3BsYXliYWNrX3N0cmVhbShzdHJ1Y3QgY2xp
ZW50ICpjbGllbnQsIHVpbnQzMl90IGNvbW1hbmQsIHVpCiAgCQkJfQogIAkJfQogIAl9CkBAIC0x
Mjc1LDI5ICsxMjc1LDI5IEBAIGluZGV4IGViMzIzM2IuLjYxZjBkZmIgMTAwNjQ0CiArCX0gZWxz
ZSBpZiAoc2FtcGxlX3NwZWNfdmFsaWQoJnNzKSkgewogIAkJc3RydWN0IHNhbXBsZV9zcGVjIHNm
aXggPSBzczsKICAJCXN0cnVjdCBjaGFubmVsX21hcCBtZml4ID0gbWFwOwotCi1AQCAtMTc3MCw2
ICsxOTc3LDggQEAgc3RhdGljIGludCBkb19jcmVhdGVfcGxheWJhY2tfc3RyZWFtKHN0cnVjdCBj
bGllbnQgKmNsaWVudCwgdWludDMyX3QgY29tbWFuZCwgdWkKKyAKK0BAIC0xNzkwLDYgKzE5OTcs
OCBAQCBzdGF0aWMgaW50IGRvX2NyZWF0ZV9wbGF5YmFja19zdHJlYW0oc3RydWN0IGNsaWVudCAq
Y2xpZW50LCB1aW50MzJfdCBjb21tYW5kLCB1aQogIAlpZiAobS0+b2Zmc2V0ICE9IG0tPmxlbmd0
aCkKICAJCWdvdG8gZXJyb3JfcHJvdG9jb2w7Ci0KKyAKICsJcHdfbG9nX2RlYnVnKCJbJXNdIGZv
cm1hdCBjaGVjazogbl92YWxpZD0ldSBuX3BhcmFtcz0ldSBjb21wcmVzcz0lZCBwYXNzdGhyb3Vn
aD0lZCIsCiArCQkJY2xpZW50LT5uYW1lLCBuX3ZhbGlkX2Zvcm1hdHMsIG5fcGFyYW1zLCBjb21w
cmVzc19vZmZsb2FkLCBwYXNzdGhyb3VnaCk7CiAgCWlmIChuX3ZhbGlkX2Zvcm1hdHMgPT0gMCkK
ICAJCWdvdG8gZXJyb3Jfbm9fZm9ybWF0czsKLQotQEAgLTE4MDYsNiArMjAxNSw4IEBAIHN0YXRp
YyBpbnQgZG9fY3JlYXRlX3BsYXliYWNrX3N0cmVhbShzdHJ1Y3QgY2xpZW50ICpjbGllbnQsIHVp
bnQzMl90IGNvbW1hbmQsIHVpCisgCitAQCAtMTgyNiw2ICsyMDM1LDggQEAgc3RhdGljIGludCBk
b19jcmVhdGVfcGxheWJhY2tfc3RyZWFtKHN0cnVjdCBjbGllbnQgKmNsaWVudCwgdWludDMyX3Qg
Y29tbWFuZCwgdWkKICAJZmxhZ3MgPSAwOwogIAlpZiAobm9fbW92ZSkKICAJCWZsYWdzIHw9IFBX
X1NUUkVBTV9GTEFHX0RPTlRfUkVDT05ORUNUOwogKwlpZiAoY29tcHJlc3Nfb2ZmbG9hZCkKICsJ
CWZsYWdzIHw9IFBXX1NUUkVBTV9GTEFHX05PX0NPTlZFUlQ7Ci0KKyAKICAJaWYgKHNpbmtfbmFt
ZSAhPSBOVUxMKSB7CiAgCQlpZiAobyAhPSBOVUxMKQotQEAgLTE4MzMsMTQgKzIwNDQsMzUgQEAg
c3RhdGljIGludCBkb19jcmVhdGVfcGxheWJhY2tfc3RyZWFtKHN0cnVjdCBjbGllbnQgKmNsaWVu
dCwgdWludDMyX3QgY29tbWFuZCwgdWkKK0BAIC0xODUzLDE0ICsyMDY0LDM1IEBAIHN0YXRpYyBp
bnQgZG9fY3JlYXRlX3BsYXliYWNrX3N0cmVhbShzdHJ1Y3QgY2xpZW50ICpjbGllbnQsIHVpbnQz
Ml90IGNvbW1hbmQsIHVpCiAgCQkJJnN0cmVhbS0+c3RyZWFtX2xpc3RlbmVyLAogIAkJCSZzdHJl
YW1fZXZlbnRzLCBzdHJlYW0pOwotCisgCiAtCXB3X3N0cmVhbV9jb25uZWN0KHN0cmVhbS0+c3Ry
ZWFtLAogLQkJCVBXX0RJUkVDVElPTl9PVVRQVVQsCiAtCQkJU1BBX0lEX0lOVkFMSUQsCkBAIC0x
MzM1LDkgKzEzMzUsNiBAQCBpbmRleCBlYjMyMzNiLi42MWYwZGZiIDEwMDY0NAogKwkJCQlQV19T
VFJFQU1fRkxBR19NQVBfQlVGRkVSUywKICsJCQkJcGFyYW1zLCBuX3BhcmFtcyk7CiArCX0KLQor
IAogIAlzdHJlYW1fdXBkYXRlX3RhZ19wYXJhbShzdHJlYW0pOwotCi0tLQotMi40My4wCi0KKyAK
ZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1tdWx0aW1lZGlhL3BpcGV3aXJlL3BpcGV3aXJlLzAw
MDItc3BhLXBsdWdpbnMtYWxzYS1hY3AtY29tcGF0LmgtcC1pcy1hbHJlYWR5LWNvbnN0LWRvLS5w
YXRjaCBiL21ldGEvcmVjaXBlcy1tdWx0aW1lZGlhL3BpcGV3aXJlL3BpcGV3aXJlLzAwMDItc3Bh
LXBsdWdpbnMtYWxzYS1hY3AtY29tcGF0LmgtcC1pcy1hbHJlYWR5LWNvbnN0LWRvLS5wYXRjaApp
bmRleCBkNmZjNTg2NmVjLi40ZmIxODg3NThkIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtbXVs
dGltZWRpYS9waXBld2lyZS9waXBld2lyZS8wMDAyLXNwYS1wbHVnaW5zLWFsc2EtYWNwLWNvbXBh
dC5oLXAtaXMtYWxyZWFkeS1jb25zdC1kby0ucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLW11bHRp
bWVkaWEvcGlwZXdpcmUvcGlwZXdpcmUvMDAwMi1zcGEtcGx1Z2lucy1hbHNhLWFjcC1jb21wYXQu
aC1wLWlzLWFscmVhZHktY29uc3QtZG8tLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSAxYTM3
ZjQ0NWEyMGU2Nzk3NmM4MzM2MGFiNTgzMDg4N2ZmZmUzN2UyIE1vbiBTZXAgMTcgMDA6MDA6MDAg
MjAwMQorRnJvbSA5MjlmM2ZhZmVjY2QxZjI1MDgxNmI0MjIzODQyYzY4MmY1ZWM5ZjFmIE1vbiBT
ZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogUnVkaSBIZWl0YmF1bSA8cnVkaUBoZWl0YmF1bS5j
b20+CiBEYXRlOiBUdWUsIDE3IE1hciAyMDI2IDAzOjE3OjE1ICsxMTAwCiBTdWJqZWN0OiBbUEFU
Q0hdIHNwYS9wbHVnaW5zL2Fsc2EvYWNwL2NvbXBhdC5oOiBwIGlzIGFscmVhZHkgY29uc3QgZG8g
bm90CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9waXBld2lyZS9waXBld2ly
ZS8wMDAzLXNwYS1saWJjYW1lcmEtZGV2aWNlLTAuOC1jb21wYXRpYmlsaXR5LnBhdGNoIGIvbWV0
YS9yZWNpcGVzLW11bHRpbWVkaWEvcGlwZXdpcmUvcGlwZXdpcmUvMDAwMy1zcGEtbGliY2FtZXJh
LWRldmljZS0wLjgtY29tcGF0aWJpbGl0eS5wYXRjaApkZWxldGVkIGZpbGUgbW9kZSAxMDA2NDQK
aW5kZXggMTAzMGQ2YWFhZi4uMDAwMDAwMDAwMAotLS0gYS9tZXRhL3JlY2lwZXMtbXVsdGltZWRp
YS9waXBld2lyZS9waXBld2lyZS8wMDAzLXNwYS1saWJjYW1lcmEtZGV2aWNlLTAuOC1jb21wYXRp
YmlsaXR5LnBhdGNoCisrKyAvZGV2L251bGwKQEAgLTEsNTAgKzAsMCBAQAotRnJvbSAxNWM0YTky
Y2VhZTU2MGE0ZThjNmMxNGI4YzMzOGRiMDc1ODYwYTU3IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAw
MQotRnJvbTogPT9VVEYtOD9xP0Jhcm5hYj1DMz1BMXM9MjBQPUM1PTkxY3plPz0gPHBvYnJuQHBy
b3Rvbm1haWwuY29tPgotRGF0ZTogVHVlLCAyNyBPY3QgMjAyNiAyMToyODo1NiArMDEwMAotU3Vi
amVjdDogW1BBVENIXSBzcGE6IGxpYmNhbWVyYTogZGV2aWNlOiAwLjggY29tcGF0aWJpbGl0eQot
Ci1WZXJzaW9uIDAuOCBvZiBsaWJjYW1lcmEgaGFzIGluY29tcGF0aWJsZSBjaGFuZ2VzLCBzbyBh
ZGp1c3QgdGhlIGNvZGUsCi13aGlsZSBrZWVwaW5nIGNvbXBhdGliaWxpdHkgd2l0aCBvbGRlciB2
ZXJzaW9ucyBhcyB3ZWxsLgotCi0oY2hlcnJ5IHBpY2tlZCBmcm9tIGNvbW1pdCA1NGYyZjUxZjUy
MzMwMjZlNjA4ZjgyMzVmNTM3N2I5YjQ3MzkxOGUzKQotCi1VcHN0cmVhbS1TdGF0dXM6IEJhY2tw
b3J0IFtodHRwczovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvcGlwZXdpcmUvcGlwZXdpcmUvLS9j
b21taXQvMTVjNGE5MmNlYWU1NjBhNGU4YzZjMTRiOGMzMzhkYjA3NTg2MGE1N10KLVNpZ25lZC1v
ZmYtYnk6IEtoZW0gUmFqIDxraGVtLnJhakBvc3MucXVhbGNvbW0uY29tPgotLS0tCi0gc3BhL3Bs
dWdpbnMvbGliY2FtZXJhL2xpYmNhbWVyYS1kZXZpY2UuY3BwIHwgMTAgKysrKysrKysrKwotIDEg
ZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspCi0KLWRpZmYgLS1naXQgYS9zcGEvcGx1Z2lu
cy9saWJjYW1lcmEvbGliY2FtZXJhLWRldmljZS5jcHAgYi9zcGEvcGx1Z2lucy9saWJjYW1lcmEv
bGliY2FtZXJhLWRldmljZS5jcHAKLWluZGV4IDBhZWFlZDg1NS4uYzZiNjEwNmJjIDEwMDY0NAot
LS0tIGEvc3BhL3BsdWdpbnMvbGliY2FtZXJhL2xpYmNhbWVyYS1kZXZpY2UuY3BwCi0rKysgYi9z
cGEvcGx1Z2lucy9saWJjYW1lcmEvbGliY2FtZXJhLWRldmljZS5jcHAKLUBAIC0yOCw2ICsyOCw3
IEBACi0gCi0gI2luY2x1ZGUgPGxpYmNhbWVyYS9jYW1lcmEuaD4KLSAjaW5jbHVkZSA8bGliY2Ft
ZXJhL3Byb3BlcnR5X2lkcy5oPgotKyNpbmNsdWRlIDxsaWJjYW1lcmEvdmVyc2lvbi5oPgotIAot
IHVzaW5nIG5hbWVzcGFjZSBsaWJjYW1lcmE7Ci0gCi1AQCAtNjksMTIgKzcwLDIxIEBAIGNvbnN0
IGNoYXIgKmNhbWVyYUxvYyhjb25zdCBDYW1lcmEmIGNhbWVyYSkKLSB7Ci0gCWlmIChhdXRvIGxv
Y2F0aW9uID0gY2FtZXJhLnByb3BlcnRpZXMoKS5nZXQocHJvcGVydGllczo6TG9jYXRpb24pKSB7
Ci0gCQlzd2l0Y2ggKGxvY2F0aW9uLnZhbHVlKCkpIHsKLSsjaWYgTElCQ0FNRVJBX1ZFUlNJT05f
TUFKT1IgPiAwIHx8IChMSUJDQU1FUkFfVkVSU0lPTl9NQUpPUiA9PSAwICYmIExJQkNBTUVSQV9W
RVJTSU9OX01JTk9SID49IDgpCi0rCQljYXNlIHByb3BlcnRpZXM6OkxvY2F0aW9uRnJvbnQ6Ci0r
CQkJcmV0dXJuICJmcm9udCI7Ci0rCQljYXNlIHByb3BlcnRpZXM6OkxvY2F0aW9uQmFjazoKLSsJ
CQlyZXR1cm4gImJhY2siOwotKwkJY2FzZSBwcm9wZXJ0aWVzOjpMb2NhdGlvbkV4dGVybmFsOgot
KwkJCXJldHVybiAiZXh0ZXJuYWwiOwotKyNlbHNlCi0gCQljYXNlIHByb3BlcnRpZXM6OkNhbWVy
YUxvY2F0aW9uRnJvbnQ6Ci0gCQkJcmV0dXJuICJmcm9udCI7Ci0gCQljYXNlIHByb3BlcnRpZXM6
OkNhbWVyYUxvY2F0aW9uQmFjazoKLSAJCQlyZXR1cm4gImJhY2siOwotIAkJY2FzZSBwcm9wZXJ0
aWVzOjpDYW1lcmFMb2NhdGlvbkV4dGVybmFsOgotIAkJCXJldHVybiAiZXh0ZXJuYWwiOwotKyNl
bmRpZgotIAkJfQotIAl9Ci0gCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9w
aXBld2lyZS9waXBld2lyZV8xLjYuMTEuYmIgYi9tZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9waXBl
d2lyZS9waXBld2lyZV8xLjYuMTIuYmIKc2ltaWxhcml0eSBpbmRleCA5OCUKcmVuYW1lIGZyb20g
bWV0YS9yZWNpcGVzLW11bHRpbWVkaWEvcGlwZXdpcmUvcGlwZXdpcmVfMS42LjExLmJiCnJlbmFt
ZSB0byBtZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9waXBld2lyZS9waXBld2lyZV8xLjYuMTIuYmIK
aW5kZXggNWZlNGYzY2I5MC4uZjI4NTkxYTIzMiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLW11
bHRpbWVkaWEvcGlwZXdpcmUvcGlwZXdpcmVfMS42LjExLmJiCisrKyBiL21ldGEvcmVjaXBlcy1t
dWx0aW1lZGlhL3BpcGV3aXJlL3BpcGV3aXJlXzEuNi4xMi5iYgpAQCAtMTIsMTIgKzEyLDEyIEBA
IExJQ19GSUxFU19DSEtTVU0gPSAiIFwKIAogREVQRU5EUyA9ICJkYnVzIgogCi1TUkNSRVYgPSAi
NDI4N2YzMTUxMDc3MWZjOTk5ZjhhNThhMDI0YzgxY2ExMGI4ZDU1ZiIKK1NSQ1JFViA9ICJkMzA2
OWY3NjFmZTdkNmU1NDk4MGQ1NWQ1OWRlMjJjZThjZGY2YmI0IgogQlJBTkNIID0gIiR7QG9lLnV0
aWxzLnRyaW1fdmVyc2lvbignJHtQVn0nLCAyKX0iCi1TUkNfVVJJID0gImdpdDovL2dpdGxhYi5m
cmVlZGVza3RvcC5vcmcvcGlwZXdpcmUvcGlwZXdpcmUuZ2l0O2JyYW5jaD0ke0JSQU5DSH07cHJv
dG9jb2w9aHR0cHM7dGFnPSR7UFZ9IgotU1JDX1VSSSArPSAiZmlsZTovLzAwMDEtcGlwZXdpcmUt
Y29tcHJlc3Mtb2ZmbG9hZC5wYXRjaCIKLVNSQ19VUkkgKz0gImZpbGU6Ly8wMDAyLXNwYS1wbHVn
aW5zLWFsc2EtYWNwLWNvbXBhdC5oLXAtaXMtYWxyZWFkeS1jb25zdC1kby0ucGF0Y2giCi1TUkNf
VVJJICs9ICJmaWxlOi8vMDAwMy1zcGEtbGliY2FtZXJhLWRldmljZS0wLjgtY29tcGF0aWJpbGl0
eS5wYXRjaCIKK1NSQ19VUkkgPSAiZ2l0Oi8vZ2l0bGFiLmZyZWVkZXNrdG9wLm9yZy9waXBld2ly
ZS9waXBld2lyZS5naXQ7YnJhbmNoPSR7QlJBTkNIfTtwcm90b2NvbD1odHRwczt0YWc9JHtQVn0g
XAorICAgICAgICAgICBmaWxlOi8vMDAwMS1waXBld2lyZS1jb21wcmVzcy1vZmZsb2FkLnBhdGNo
IFwKKyAgICAgICAgICAgZmlsZTovLzAwMDItc3BhLXBsdWdpbnMtYWxzYS1hY3AtY29tcGF0Lmgt
cC1pcy1hbHJlYWR5LWNvbnN0LWRvLS5wYXRjaCBcCisgICAgICAgICAgICIKIAogaW5oZXJpdCBt
ZXNvbiBwa2djb25maWcgc3lzdGVtZCBnZXR0ZXh0IHVzZXJhZGQKIAotLSAKMi40Ny4xCgo=

--===============7588164773809619384==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/pipewire/libpipewire: FILELIST: removed "/usr/lib/libpipewire-0.3.so.0.1611.0", added "/usr/lib/libpipewire-0.3.so.0.1612.0"
Changes to packages/x86-64-v3-poky-linux/pipewire (sysroot):
  /usr/lib/libpipewire-0.3.so.0 changed symlink target from libpipewire-0.3.so.0.1611.0 to libpipewire-0.3.so.0.1612.0
  /usr/lib/libpipewire-0.3.so.0.1611.0 moved to /usr/lib/libpipewire-0.3.so.0.1612.0

--===============7588164773809619384==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="pipewire-changelog.txt"

# PipeWire 1.6.12 (2026-11-26)

This is a bugfix release that is API and ABI compatible with the previous
1.6.x releases.

## Highlights
  - Improve v4l2 error handling and compatibility.
  - Fix some thread issues in JACK.
  - Improve link permission checks.
  - Various small fixes and improvements.

## PipeWire
  - Fix race in quick start/stop of thread and data loop.
  - Improve permission checks on links.
  - An empty config file no longer causes a warning.
  - Fix a potential crash when globals are destroyed because of
    permission changes.

## Modules
  - Avoid potential crash when fd allocation fails in client-node.

## SPA
  - Do some extra checks in v4l2 for buggy drivers.
  - Fix v4l2 property enumeration.
  - Add libcamera 0.8 compatibility.
  - Improve v4l2 compatibility and handle errors better.

## pulse-server
  - Don't use monitor nodes as a default source.
  - Avoid updating private pipewire properties.
  - Avoid ringbuffer wraparounds.

## GStreamer
  - Improve format parsing and enumeration.
  - Avoid some deadlocks and add locks where needed.
  - Fixes for 32-bit architectures.
  - Fix potential crash in device probing.

## ALSA
  - Handle server disconnect errors better and avoid memory leak.

## JACK
  - Avoid deadlock in shutdown.
  - Respect thread creator for event queues. Fixes crashes in WINE.

Older versions:

--===============7588164773809619384==--
