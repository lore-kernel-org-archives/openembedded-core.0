Received: from naesa05.arrow.com (naesa05.arrow.com [216.150.161.26])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.75352.1797947491234029781
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 05:51:31 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@einfochips.com header.s=NAESA-Selector1 header.b=gSjyGvcZ;
 spf=pass (domain: einfochips.com, ip: 216.150.161.26, mailfrom: parth.kansara@einfochips.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=12504;
  q=dns/txt; s=NAESA-Selector1; t=1797947491;
  x=1829483491;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=tMGlgMfWWxJt8bIQUmXUwOJpVvmzQJMEIIVI9wqlf+g=;
  b=gSjyGvcZpZb4t/xZ3twS/dWKyFsoqBttQfOIeeeeisBGSyv4jB8laSgP
   VSay1aHcDF6AFqsDdOZv/f5CN49xc0Fd/hitIljNU70PXLoUVKVFkp8No
   7poqC83cAODmnFcRB9DTuxGY8jZ7YrGtjAmn7sxkVE6Du61yKEKxuTE6v
   ORjVko05xFT38zNt+hN1fRo+KumPBRA+2n72Kk1jA5cGA5iwigeAAexZ5
   DYI/dXcrlpaenro3h9XOAxvxxUnDhXVDZCrsytHPiWWLWMc08Fk0J2pn0
   vrg6/SuJE3ktUaz1CiYGjHM83KUfPGSQIyKK4DyDjX70auvswq0Llyyzb
   w==;
X-CSE-ConnectionGUID: ewRmnDp9Qny6cQ44efwwJw==
X-CSE-MsgGUID: dKudrH5aQOOjJNH7bP0ecg==
X-IronPort-AV: E=Sophos;i="6.29,119,1794898800"; 
   d="scan'208";a="71752090"
Received: from unknown (HELO AHMCPU2478.ap.corp.arrow.com) ([10.126.18.101])
  by naesa05out.arrow.com with ESMTP; 22 Dec 2026 06:51:29 -0700
From: Parth Kansara <parth.kansara@einfochips.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH v2] epiphany: Fix for CVE-2026-115683
Date: Tue, 22 Dec 2026 19:21:28 +0530
Message-ID: <20261222135128.949541-1-parth.kansara@einfochips.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 13:51:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253564
Content-Type: text/plain; charset="utf-8"

Pick the patch from [1], also referenced in the NVD report [2].

[1] https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2245
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-115683

Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
---
Changes in v2:
- Drop the p2 patch as it was a cleanup patch
  and rename the p1 patch.
---
 meta/recipes-gnome/epiphany/epiphany_50.6.bb  |   1 +
 .../epiphany/files/CVE-2026-115683.patch      | 260 ++++++++++++++++++
 2 files changed, 261 insertions(+)
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-115683.patch

diff --git a/meta/recipes-gnome/epiphany/epiphany_50.6.bb b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
index ad0fad1a65..d1a3095ab4 100644
--- a/meta/recipes-gnome/epiphany/epiphany_50.6.bb
+++ b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
@@ -30,6 +30,7 @@ SRC_URI += "\
            file://0002-help-meson.build-disable-the-use-of-yelp.patch \
            file://migrator.patch \
            file://distributor.patch \
+           file://CVE-2026-115683.patch \
            "
 SRC_URI[archive.sha256sum] = "458222a8694cfc914e7a2d6de9879067001a8d65e00a907d96112059c67ad446"
 
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-115683.patch b/meta/recipes-gnome/epiphany/files/CVE-2026-115683.patch
new file mode 100644
index 0000000000..96264cc71b
--- /dev/null
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-115683.patch
@@ -0,0 +1,260 @@
+From fccb1a324129cad09f8b402c0ea795614fa90da1 Mon Sep 17 00:00:00 2001
+From: Michael Catanzaro <mcatanzaro@gnome.org>
+Date: Wed, 21 Oct 2026 18:20:41 -0500
+Subject: [PATCH] web-view: register main world message handlers when
+ LOAD_COMMITTED
+
+When registering the message handler immediately before the next page
+load, we allow a tiny race window where untrusted web content is able to
+access it for a few milliseconds. Oops. Instead, let's wait until the
+next load has been committed.
+
+Fixes #2978
+
+CVE: CVE-2026-115683
+Upstream-Status: Backport [https://github.com/GNOME/epiphany/commit/0b9a28d4f27893bf820562d4fc669d203c204077]
+
+Part-of: <https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2245>
+(cherry picked from commit 0b9a28d4f27893bf820562d4fc669d203c204077)
+Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
+---
+ embed/ephy-about-handler.c |  6 +--
+ embed/ephy-web-view.c      | 92 ++++++++++++++++++++++++++------------
+ embed/ephy-web-view.h      | 10 +----
+ 3 files changed, 68 insertions(+), 40 deletions(-)
+
+diff --git a/embed/ephy-about-handler.c b/embed/ephy-about-handler.c
+index a51550685..be249c2c3 100644
+--- a/embed/ephy-about-handler.c
++++ b/embed/ephy-about-handler.c
+@@ -246,13 +246,13 @@ handle_applications_finished_cb (EphyAboutHandler       *handler,
+                                  GAsyncResult           *result,
+                                  WebKitURISchemeRequest *request)
+ {
+-  WebKitWebView *view;
++  WebKitWebView *view = webkit_uri_scheme_request_get_web_view (request);
+   GString *data_str;
+   gsize data_length;
+   GList *applications, *p;
+ 
+-  view = webkit_uri_scheme_request_get_web_view (request);
+-  ephy_web_view_register_message_handler (EPHY_WEB_VIEW (view), EPHY_WEB_VIEW_ABOUT_APPS_MESSAGE_HANDLER, EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_CURRENT_PAGE);
++  /* The load has started, but has not been committed yet, so it's not too late to register. */
++  ephy_web_view_register_message_handler_for_next_load (EPHY_WEB_VIEW (view), EPHY_WEB_VIEW_ABOUT_APPS_MESSAGE_HANDLER);
+ 
+   data_str = g_string_new (NULL);
+   applications = g_task_propagate_pointer (G_TASK (result), NULL);
+diff --git a/embed/ephy-web-view.c b/embed/ephy-web-view.c
+index 70c4bbc74..2d35f8f70 100644
+--- a/embed/ephy-web-view.c
++++ b/embed/ephy-web-view.c
+@@ -127,8 +127,8 @@ struct _EphyWebView {
+ 
+   EphyWebViewErrorPage error_page;
+ 
+-  EphyWebViewMessageHandler message_handlers_to_unregister;
+-  gboolean just_registered_message_handlers;
++  EphyWebViewMessageHandler message_handlers_to_register;
++  EphyWebViewMessageHandler registered_message_handlers;
+ 
+   guint unresponsive_process_timeout_id;
+ 
+@@ -1343,12 +1343,9 @@ about_apps_message_received_cb (WebKitUserContentManager *ucm,
+ }
+ 
+ void
+-ephy_web_view_register_message_handler (EphyWebView                    *view,
+-                                        EphyWebViewMessageHandler       handler,
+-                                        EphyWebViewMessageHandlerScope  scope)
++ephy_web_view_register_message_handler_for_next_load (EphyWebView               *view,
++                                                      EphyWebViewMessageHandler  handler)
+ {
+-  WebKitUserContentManager *ucm = webkit_web_view_get_user_content_manager (WEBKIT_WEB_VIEW (view));
+-
+   /* Use this function to temporarily register message handlers in the main
+    * script world so they are accessible to Epiphany's internal web content. Use
+    * main world message handlers only for internal Epiphany pages. They should
+@@ -1360,20 +1357,27 @@ ephy_web_view_register_message_handler (EphyWebView                    *view,
+    * WebKitUserContentManager is shared between many WebKitWebViews and the
+    * callback will execute for every view.
+    *
++   * We always delay registration until the next load is committed, to avoid
++   * opening a race window where web content can access the message handler.
++   *
+    * Message handlers registered here will be unregistered when starting a new
+-   * load unless ephy_web_view_register_message_handler() has been called again.
+-   * That is, it's possible for them to "stack" by loading different pages
+-   * in succession without loading any pages that do not use message handlers.
+-   * This should be fine, although there is theoretical abuse potential in
+-   * unrealistic scenarios if there are XSS vulnerabilities in internal pages.
++   * load.
+    */
+ 
+-  if (scope == EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_NEXT_LOAD)
+-    view->just_registered_message_handlers = TRUE;
++  view->message_handlers_to_register |= handler;
++}
++
++static void
++register_message_handler (EphyWebView               *view,
++                          EphyWebViewMessageHandler  handler)
++{
++  WebKitUserContentManager *ucm = webkit_web_view_get_user_content_manager (WEBKIT_WEB_VIEW (view));
+ 
+-  if (view->message_handlers_to_unregister & handler)
++  if (view->registered_message_handlers & handler)
+     return;
+ 
++  view->registered_message_handlers |= handler;
++
+   switch (handler) {
+     case EPHY_WEB_VIEW_TLS_ERROR_PAGE_MESSAGE_HANDLER:
+       webkit_user_content_manager_register_script_message_handler (ucm, "tlsErrorPage", NULL);
+@@ -1394,8 +1398,27 @@ ephy_web_view_register_message_handler (EphyWebView                    *view,
+                                view, 0);
+       break;
+   }
++}
++
++static void
++register_pending_message_handlers (EphyWebView *view)
++{
++  if (view->message_handlers_to_register & EPHY_WEB_VIEW_TLS_ERROR_PAGE_MESSAGE_HANDLER)
++    register_message_handler (view, EPHY_WEB_VIEW_TLS_ERROR_PAGE_MESSAGE_HANDLER);
++
++  if (view->message_handlers_to_register & EPHY_WEB_VIEW_RELOAD_PAGE_MESSAGE_HANDLER)
++    register_message_handler (view, EPHY_WEB_VIEW_RELOAD_PAGE_MESSAGE_HANDLER);
++
++  if (view->message_handlers_to_register & EPHY_WEB_VIEW_ABOUT_APPS_MESSAGE_HANDLER)
++    register_message_handler (view, EPHY_WEB_VIEW_ABOUT_APPS_MESSAGE_HANDLER);
+ 
+-  view->message_handlers_to_unregister |= handler;
++  view->message_handlers_to_register = 0;
++}
++
++static void
++unregister_pending_message_handlers (EphyWebView *view)
++{
++  view->message_handlers_to_register = 0;
+ }
+ 
+ static void
+@@ -1403,22 +1426,22 @@ unregister_message_handlers (EphyWebView *view)
+ {
+   WebKitUserContentManager *ucm = webkit_web_view_get_user_content_manager (WEBKIT_WEB_VIEW (view));
+ 
+-  if (view->message_handlers_to_unregister & EPHY_WEB_VIEW_TLS_ERROR_PAGE_MESSAGE_HANDLER) {
++  if (view->registered_message_handlers & EPHY_WEB_VIEW_TLS_ERROR_PAGE_MESSAGE_HANDLER) {
+     webkit_user_content_manager_unregister_script_message_handler (ucm, "tlsErrorPage", NULL);
+     g_signal_handlers_disconnect_by_func (ucm, tls_error_page_message_received_cb, view);
+   }
+ 
+-  if (view->message_handlers_to_unregister & EPHY_WEB_VIEW_RELOAD_PAGE_MESSAGE_HANDLER) {
++  if (view->registered_message_handlers & EPHY_WEB_VIEW_RELOAD_PAGE_MESSAGE_HANDLER) {
+     webkit_user_content_manager_unregister_script_message_handler (ucm, "reloadPage", NULL);
+     g_signal_handlers_disconnect_by_func (ucm, reload_page_message_received_cb, view);
+   }
+ 
+-  if (view->message_handlers_to_unregister & EPHY_WEB_VIEW_ABOUT_APPS_MESSAGE_HANDLER) {
++  if (view->registered_message_handlers & EPHY_WEB_VIEW_ABOUT_APPS_MESSAGE_HANDLER) {
+     webkit_user_content_manager_unregister_script_message_handler (ucm, "aboutApps", NULL);
+     g_signal_handlers_disconnect_by_func (ucm, about_apps_message_received_cb, view);
+   }
+ 
+-  view->message_handlers_to_unregister = 0;
++  view->registered_message_handlers = 0;
+ }
+ 
+ static int
+@@ -1592,11 +1615,6 @@ load_changed_cb (WebKitWebView   *web_view,
+       }
+ 
+       ephy_web_view_set_loading_message (view, NULL);
+-
+-      if (view->just_registered_message_handlers)
+-        view->just_registered_message_handlers = FALSE;
+-      else if (view->message_handlers_to_unregister)
+-        unregister_message_handlers (view);
+       break;
+     }
+     case WEBKIT_LOAD_REDIRECTED:
+@@ -1638,11 +1656,27 @@ load_changed_cb (WebKitWebView   *web_view,
+       else
+         view->error_page = EPHY_WEB_VIEW_ERROR_PAGE_NONE;
+ 
+-      /* Zoom level. */
++      unregister_message_handlers (view);
++      register_pending_message_handlers (view);
++
+       restore_zoom_level (view, uri);
+       break;
+     }
+     case WEBKIT_LOAD_FINISHED:
++      /* If the load was canceled before WEBKIT_LOAD_COMMITTED, we must avoid
++       * improper message handler registration on next WEBKIT_LOAD_COMMITTED, so
++       * we need to unregister here.
++       *
++       * But if the load has just failed, we may be about to start a subsequent
++       * load to display an error page, in which case we must not unregister.
++       *
++       * Confusing: although view->loading_error_page is set to FALSE on
++       * WEBKIT_LOAD_COMMITTED, above, it will get set to TRUE later on. Error
++       * pages are loaded in load_failed_cb().
++       */
++      if (!view->loading_error_page)
++        unregister_pending_message_handlers (view);
++
+       ephy_web_view_unset_loading_message (view);
+ 
+       /* Ensure we load the icon for this web view, if available. */
+@@ -2277,7 +2311,9 @@ ephy_web_view_load_error_page (EphyWebView          *view,
+                    button_accesskey, button_label);
+ #pragma GCC diagnostic pop
+ 
+-  ephy_web_view_register_message_handler (view, EPHY_WEB_VIEW_RELOAD_PAGE_MESSAGE_HANDLER, EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_NEXT_LOAD);
++  ephy_web_view_register_message_handler_for_next_load (view, EPHY_WEB_VIEW_RELOAD_PAGE_MESSAGE_HANDLER);
++  if (page == EPHY_WEB_VIEW_ERROR_INVALID_TLS_CERTIFICATE)
++    ephy_web_view_register_message_handler_for_next_load (view, EPHY_WEB_VIEW_TLS_ERROR_PAGE_MESSAGE_HANDLER);
+ 
+   /* Make our history backend ignore the next page load, since it will be an error page. */
+   ephy_web_view_freeze_history (view);
+@@ -2353,8 +2389,6 @@ load_failed_with_tls_error_cb (WebKitWebView        *web_view,
+   g_clear_object (&view->certificate);
+   g_clear_pointer (&view->tls_error_failing_uri, g_free);
+ 
+-  ephy_web_view_register_message_handler (view, EPHY_WEB_VIEW_TLS_ERROR_PAGE_MESSAGE_HANDLER, EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_NEXT_LOAD);
+-
+   view->certificate = g_object_ref (certificate);
+   view->tls_errors = errors;
+   view->tls_error_failing_uri = g_strdup (uri);
+diff --git a/embed/ephy-web-view.h b/embed/ephy-web-view.h
+index b718832ff..ef98b63fa 100644
+--- a/embed/ephy-web-view.h
++++ b/embed/ephy-web-view.h
+@@ -83,11 +83,6 @@ typedef enum {
+   EPHY_WEB_VIEW_ABOUT_APPS_MESSAGE_HANDLER = 1 << 2,
+ } EphyWebViewMessageHandler;
+ 
+-typedef enum {
+-  EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_CURRENT_PAGE,
+-  EPHY_WEB_VIEW_REGISTER_MESSAGE_HANDLER_FOR_NEXT_LOAD
+-} EphyWebViewMessageHandlerScope;
+-
+ GtkWidget *                ephy_web_view_new                      (void);
+ GtkWidget                 *ephy_web_view_new_with_related_view    (WebKitWebView             *related_view);
+ void                       ephy_web_view_load_request             (EphyWebView               *view,
+@@ -187,9 +182,8 @@ char                      *ephy_web_view_get_web_app_manifest_url_finish (EphyWe
+                                                                           GAsyncResult  *result,
+                                                                           GError       **error);
+ 
+-void                       ephy_web_view_register_message_handler (EphyWebView                    *view,
+-                                                                   EphyWebViewMessageHandler       handler,
+-                                                                   EphyWebViewMessageHandlerScope  scope);
++void                       ephy_web_view_register_message_handler_for_next_load (EphyWebView               *view,
++                                                                                 EphyWebViewMessageHandler  handler);
+ 
+ void ephy_web_view_autofill                                       (EphyWebView               *view,
+                                                                    const char                *selector,
+-- 
+2.43.0
+
-- 
2.43.0

