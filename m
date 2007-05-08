Message-ID: <464069A4.9000406@s5r6.in-berlin.de>
Date: Tue, 08 May 2007 14:14:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 03/10] Clean up comment style.
References: <11785844193341-git-send-email-krh@redhat.com>
	<11785844243307-git-send-email-krh@redhat.com>
	<11785844252147-git-send-email-krh@redhat.com>
In-Reply-To: <11785844252147-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> --- a/drivers/firewire/fw-sbp2.c
> +++ b/drivers/firewire/fw-sbp2.c
...
> -/* The basic structure of this driver is based the old storage driver,
> +/*
> + * The basic structure of this driver is based the old storage driver,
                                                ^^^
>   * drivers/ieee1394/sbp2.c, originally written by
>   *     James Goodwin <jamesg@filanet.com>

I will use this opportunity to insert an "on" there.

BTW, I considered to send patches for the more trivial issues from the
review in, but then I figured we would just step on each other's toes.
-- 
Stefan Richter
-=====-=-=== -=-= -=---
http://arcgraph.de/sr/



