Received: from naesa05.arrow.com (naesa05.arrow.com [216.150.161.26])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47662.1797849605706559073
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:40:06 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@einfochips.com header.s=NAESA-Selector1 header.b=ZLEWgluW;
 spf=pass (domain: einfochips.com, ip: 216.150.161.26, mailfrom: parth.kansara@einfochips.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=17455;
  q=dns/txt; s=NAESA-Selector1; t=1797849605;
  x=1829385605;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ktziRj3+6Kq9OVtJenTsfzBTRMwPWNTNtkiVNAZu23s=;
  b=ZLEWgluW22nqKE0pUlFKmHWApZlf36amL5bci7s2m0N/ero2HWvH27W3
   Bwr0TWje2E7uJuZ8kgl/OIgZtenSZyOA5n57Sc89c42J2oj2tdq90emzc
   E8030sE67KNz2+wKs3DjUQCWqal0g1IUYYDND2ehZ/05pS6+QqeaX0DSp
   uCt1IxZtJNeg43r2dLA3edoEO7/YzxAme0EMvZVIMvRkJ6aymkQMe8GrN
   Hrb7vq7vUhXz6A4zZ6fUAWhN7TPKFdHdx9aW5HdWrSsxNxdtxrctU6ErJ
   XmsiJq3esET/MNGc3Zlaji4tzQsPFqFuUsRGP1DODXdmLNnYXD8EQKCtH
   Q==;
X-CSE-ConnectionGUID: Pt6zw7aYT029L/DbQlgenQ==
X-CSE-MsgGUID: LdC3wPiUTsarOUb6Y3zNJQ==
X-IronPort-AV: E=Sophos;i="6.29,118,1794898800"; 
   d="scan'208";a="71626700"
Received: from unknown (HELO AHMCPU2478.ap.corp.arrow.com) ([10.126.18.101])
  by naesa05out.arrow.com with ESMTP; 21 Dec 2026 03:40:03 -0700
From: Parth Kansara <parth.kansara@einfochips.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH] epiphany: Fix for CVE-2026-115683
Date: Mon, 21 Dec 2026 16:10:02 +0530
Message-ID: <20261221104002.1353905-1-parth.kansara@einfochips.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 10:40:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253452
Content-Type: text/plain; charset="utf-8"

Pick the patch from [1], also referenced in the NVD report [2].

[1] https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2245
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-115683

Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
---
 meta/recipes-gnome/epiphany/epiphany_50.6.bb  |   2 +
 .../epiphany/files/CVE-2026-115683_p1.patch   | 260 ++++++++++++++++++
 .../epiphany/files/CVE-2026-115683_p2.patch   | 113 ++++++++
 3 files changed, 375 insertions(+)
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-115683_p1.patch
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-115683_p2.patch

diff --git a/meta/recipes-gnome/epiphany/epiphany_50.6.bb b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
index ad0fad1a65..5e9e1f9ec1 100644
--- a/meta/recipes-gnome/epiphany/epiphany_50.6.bb
+++ b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
@@ -30,6 +30,8 @@ SRC_URI += "\
            file://0002-help-meson.build-disable-the-use-of-yelp.patch \
            file://migrator.patch \
            file://distributor.patch \
+           file://CVE-2026-115683_p1.patch \
+           file://CVE-2026-115683_p2.patch \
            "
 SRC_URI[archive.sha256sum] = "458222a8694cfc914e7a2d6de9879067001a8d65e00a907d96112059c67ad446"
 
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-115683_p1.patch b/meta/recipes-gnome/epiphany/files/CVE-2026-115683_p1.patch
new file mode 100644
index 0000000000..cb7597e085
--- /dev/null
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-115683_p1.patch
@@ -0,0 +1,260 @@
+From fccb1a324129cad09f8b402c0ea795614fa90da1 Mon Sep 17 00:00:00 2001
+From: Michael Catanzaro <mcatanzaro@gnome.org>
+Date: Wed, 21 Oct 2026 18:20:41 -0500
+Subject: [PATCH 1/2] web-view: register main world message handlers when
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
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-115683_p2.patch b/meta/recipes-gnome/epiphany/files/CVE-2026-115683_p2.patch
new file mode 100644
index 0000000000..7945fb60d0
--- /dev/null
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-115683_p2.patch
@@ -0,0 +1,113 @@
+From c10edb63c124e242798751fc8f15555ab34b0797 Mon Sep 17 00:00:00 2001
+From: Michael Catanzaro <mcatanzaro@gnome.org>
+Date: Thu, 22 Oct 2026 15:07:35 -0500
+Subject: [PATCH 2/2] web-view: remove unnecessary user_data parameter
+
+ephy_web_view_load_error_page() is not an async function. It does
+nothing with its user data parameter. There is nothing *to* be done with
+it. Accordingly, none of the callers pass anything. It's just a
+completely unused NULL pointer parameter, for no reason.
+
+CVE: CVE-2026-115683
+Upstream-Status: Backport [https://github.com/GNOME/epiphany/commit/3a6b9216b75d913c496f5a81809382744cf46633]
+
+Part-of: <https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2245>
+(cherry picked from commit 3a6b9216b75d913c496f5a81809382744cf46633)
+Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
+---
+ embed/ephy-web-view.c | 14 ++++++--------
+ embed/ephy-web-view.h |  3 +--
+ src/ephy-session.c    |  2 +-
+ 3 files changed, 8 insertions(+), 11 deletions(-)
+
+diff --git a/embed/ephy-web-view.c b/embed/ephy-web-view.c
+index 2d35f8f70..c910a6ee0 100644
+--- a/embed/ephy-web-view.c
++++ b/embed/ephy-web-view.c
+@@ -793,7 +793,7 @@ process_terminated_cb (EphyWebView                       *web_view,
+ 
+   if (widget && !ephy_embed_has_load_pending (EPHY_EMBED (widget))) {
+     ephy_web_view_load_error_page (web_view, ephy_web_view_get_address (web_view),
+-                                   error_page, NULL, NULL);
++                                   error_page, NULL);
+   }
+ }
+ 
+@@ -2149,7 +2149,6 @@ format_no_such_file_error_page (EphyWebView  *view,
+  * @uri: uri that caused the failure
+  * @page: one of #EphyWebViewErrorPage
+  * @error: a GError to inspect, or %NULL
+- * @user_data: a pointer to additional data
+  *
+  * Loads an error page appropriate for @page in @view.
+  *
+@@ -2158,8 +2157,7 @@ void
+ ephy_web_view_load_error_page (EphyWebView          *view,
+                                const char           *uri,
+                                EphyWebViewErrorPage  page,
+-                               GError               *error,
+-                               gpointer              user_data)
++                               GError               *error)
+ {
+   g_autoptr (GBytes) html_file = NULL;
+   g_autoptr (GString) html = g_string_new (NULL);
+@@ -2336,9 +2334,9 @@ load_failed_cb (WebKitWebView   *web_view,
+       error->domain != WEBKIT_NETWORK_ERROR &&
+       error->domain != WEBKIT_POLICY_ERROR) {
+     if (view->address && g_str_has_prefix (view->address, "file:"))
+-      ephy_web_view_load_error_page (view, uri, EPHY_WEB_VIEW_ERROR_NO_SUCH_FILE, error, NULL);
++      ephy_web_view_load_error_page (view, uri, EPHY_WEB_VIEW_ERROR_NO_SUCH_FILE, error);
+     else
+-      ephy_web_view_load_error_page (view, uri, EPHY_WEB_VIEW_ERROR_PAGE_NETWORK_ERROR, error, NULL);
++      ephy_web_view_load_error_page (view, uri, EPHY_WEB_VIEW_ERROR_PAGE_NETWORK_ERROR, error);
+     return TRUE;
+   }
+ 
+@@ -2351,7 +2349,7 @@ load_failed_cb (WebKitWebView   *web_view,
+     case WEBKIT_POLICY_ERROR_CANNOT_SHOW_MIME_TYPE:
+     case WEBKIT_POLICY_ERROR_CANNOT_SHOW_URI:
+     case WEBKIT_POLICY_ERROR_CANNOT_USE_RESTRICTED_PORT:
+-      ephy_web_view_load_error_page (view, uri, EPHY_WEB_VIEW_ERROR_PAGE_NETWORK_ERROR, error, NULL);
++      ephy_web_view_load_error_page (view, uri, EPHY_WEB_VIEW_ERROR_PAGE_NETWORK_ERROR, error);
+       return TRUE;
+     case WEBKIT_NETWORK_ERROR_CANCELLED: {
+       if (!view->typed_address) {
+@@ -2393,7 +2391,7 @@ load_failed_with_tls_error_cb (WebKitWebView        *web_view,
+   view->tls_errors = errors;
+   view->tls_error_failing_uri = g_strdup (uri);
+   ephy_web_view_load_error_page (EPHY_WEB_VIEW (web_view), uri,
+-                                 EPHY_WEB_VIEW_ERROR_INVALID_TLS_CERTIFICATE, NULL, NULL);
++                                 EPHY_WEB_VIEW_ERROR_INVALID_TLS_CERTIFICATE, NULL);
+ 
+   return TRUE;
+ }
+diff --git a/embed/ephy-web-view.h b/embed/ephy-web-view.h
+index ef98b63fa..7f364f0b0 100644
+--- a/embed/ephy-web-view.h
++++ b/embed/ephy-web-view.h
+@@ -128,8 +128,7 @@ EphyWebViewErrorPage       ephy_web_view_get_error_page           (EphyWebView
+ void                       ephy_web_view_load_error_page          (EphyWebView               *view,
+                                                                    const char                *uri,
+                                                                    EphyWebViewErrorPage       page,
+-                                                                   GError                    *error,
+-                                                                   gpointer                   user_data);
++                                                                   GError                    *error);
+ void                       ephy_web_view_get_best_web_app_icon    (EphyWebView               *view,
+                                                                    GCancellable              *cancellable,
+                                                                    GAsyncReadyCallback        callback,
+diff --git a/src/ephy-session.c b/src/ephy-session.c
+index 84763d722..de9110c2e 100644
+--- a/src/ephy-session.c
++++ b/src/ephy-session.c
+@@ -1034,7 +1034,7 @@ confirm_before_recover (EphyWindow *window,
+                                    EPHY_NEW_TAB_APPEND_LAST);
+ 
+   ephy_web_view_load_error_page (ephy_embed_get_web_view (embed), url,
+-                                 EPHY_WEB_VIEW_ERROR_PAGE_CRASH, NULL, NULL);
++                                 EPHY_WEB_VIEW_ERROR_PAGE_CRASH, NULL);
+ }
+ 
+ typedef struct {
+-- 
+2.43.0
+
-- 
2.43.0

