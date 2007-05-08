Message-ID: <46406B0E.5040104@s5r6.in-berlin.de>
Date: Tue, 08 May 2007 14:20:30 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 04/10] Convert card_rwsem to a regular mutex.
References: <11785844193341-git-send-email-krh@redhat.com>	<11785844243307-git-send-email-krh@redhat.com>	<11785844252147-git-send-email-krh@redhat.com>
	<11785844253359-git-send-email-krh@redhat.com>
In-Reply-To: <11785844253359-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> -static DECLARE_RWSEM(card_rwsem);
> +static DEFINE_MUTEX(card_mutex);

When you sent the patch which replaced subsys.rwsem, I actually wanted
to follow up with a mutex conversion.  But then something more
interesting came up and I left it alone.  It's not in a hot path, so it
won't make a noticeable difference.
-- 
Stefan Richter
-=====-=-=== -=-= -=---
http://arcgraph.de/sr/



