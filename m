Message-ID: <47EADC4E.4050101@s5r6.in-berlin.de>
Date: Thu, 27 Mar 2008 00:29:18 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Use struct context for AR
References: <59ad55d30803251156l36e15ef9tc06653d7b7d893dd@mail.gmail.com>
In-Reply-To: <59ad55d30803251156l36e15ef9tc06653d7b7d893dd@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> Here's a patch I had sitting in my kernel tree on my laptop.  It's a
> small rewrite of the AR logic to use the struct context descriptor
> logic for AR also.  It's probably not up to date with the recent
> kernel tree, but I wanted to send out the patch since there's some
> discussion going on about changing/fixing the current AR logic.

I'll keep it around for later inspiration.

This code lacks dma_sync_single_for_cpu though.
-- 
Stefan Richter
-=====-==--- --== ==-==
http://arcgraph.de/sr/



