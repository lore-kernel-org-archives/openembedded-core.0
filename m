Received: from gate.crashing.org (gate.crashing.org [63.228.1.57])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6696.1797456030907777157
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 13:20:31 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: kernel.crashing.org, ip: 63.228.1.57, mailfrom: mark.hatle@kernel.crashing.org)
Received: from kernel.crashing.org (70-99-78-136.nuveramail.net [70.99.78.136] (may be forged))
	by gate.crashing.org (8.18.1/8.18.1/Debian-2) with ESMTP id 6BGLKQL7984896;
	Wed, 16 Dec 2026 15:20:26 -0600
Received: from [192.168.2.97] ([192.168.2.97])
	by kernel.crashing.org (8.14.7/8.14.7) with ESMTP id 6BGLKQto019134;
	Wed, 16 Dec 2026 15:20:26 -0600
Message-ID: <57502577-c79e-4e94-b789-985690a9289f@kernel.crashing.org>
Date: Wed, 16 Dec 2026 15:20:26 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH] multilib: Move ALL_MULTILIB_PACKAGE_ARCHS to
 BaseConfig event
To: richard.purdie@linuxfoundation.org,
        openembedded-core@lists.openembedded.org
References: <20261216211714.1372082-1-richard.purdie@linuxfoundation.org>
Content-Language: en-US
From: Mark Hatle <mark.hatle@kernel.crashing.org>
In-Reply-To: <20261216211714.1372082-1-richard.purdie@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 21:20:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253121

Reviewed-by: Mark Hatle <mark.hatle@kernel.crashing.org>

Big improvement for my pathological workflow!

--Mark

On 12/16/26 3:17 PM, Richard Purdie via openembedded-core wrote:
> Mark Hatle reported performance issues with large numbers of multilibs which were
> traced to the ALL_MULTILIB_PACKAGE_ARCHS setting, which has some horrible data store
> manipulations.
> 
> The value here is set to one value which should be valid for all mutlilibs so we
> only need to do this once. It has to be done before the tune changing but it can be
> done once in the BaseConfig event.
> 
> Mark reports a parse time change of 17m11s -> 3m23s with his configs, so this is a
> significant improvement and this is likely the scaling problem we've known we had but
> had struggled to track down.
> 
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> ---
>   meta/classes/multilib.bbclass        | 3 ---
>   meta/classes/multilib_global.bbclass | 4 ++++
>   2 files changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/meta/classes/multilib.bbclass b/meta/classes/multilib.bbclass
> index b2017b7f3d3..ee276837f3c 100644
> --- a/meta/classes/multilib.bbclass
> +++ b/meta/classes/multilib.bbclass
> @@ -93,9 +93,6 @@ python multilib_virtclass_handler () {
>               if not re.match(need_host, this_host):
>                   raise bb.parse.SkipRecipe("incompatible with host %s (not in COMPATIBLE_HOST)" % this_host)
>   
> -    # Expand this since this won't work correctly once we set a multilib into place
> -    d.setVar("ALL_MULTILIB_PACKAGE_ARCHS", d.getVar("ALL_MULTILIB_PACKAGE_ARCHS"))
> -
>       override = ":virtclass-multilib-" + variant
>   
>       skip_msg = d.getVarFlag('SKIP_RECIPE', d.getVar('PN'))
> diff --git a/meta/classes/multilib_global.bbclass b/meta/classes/multilib_global.bbclass
> index d936dfe7878..068262469bb 100644
> --- a/meta/classes/multilib_global.bbclass
> +++ b/meta/classes/multilib_global.bbclass
> @@ -176,6 +176,10 @@ def preferred_ml_updates(d):
>               extras.append(translate_provide(p, a1) + "->" + translate_provide(p, a2))
>       d.appendVar("SIGGEN_EXCLUDE_SAFE_RECIPE_DEPS", " " + " ".join(extras))
>   
> +    # Expand this since this won't work correctly once we set a multilib into place
> +    d.setVar("ALL_MULTILIB_PACKAGE_ARCHS", d.getVar("ALL_MULTILIB_PACKAGE_ARCHS"))
> +
> +
>   python multilib_virtclass_handler_vendor () {
>       for v in d.getVar("MULTILIB_VARIANTS").split():
>           if d.getVar("TARGET_VENDOR:virtclass-multilib-" + v, False) is None:
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253120): https://lists.openembedded.org/g/openembedded-core/message/253120
> Mute This Topic: https://lists.openembedded.org/mt/122799117/3616948
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [mark.hatle@kernel.crashing.org]
> -=-=-=-=-=-=-=-=-=-=-=-
> 
