Message-ID: <4606DB62.5010303@s5r6.in-berlin.de>
Date: Sun, 25 Mar 2007 22:28:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH update] ieee1394: remove usage of skb_queue as packet queue
References: <tkrat.be8814c580bba408@s5r6.in-berlin.de>
	<tkrat.52f77dab7b393a68@s5r6.in-berlin.de>
In-Reply-To: <tkrat.52f77dab7b393a68@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
>   - Add check for header size in raw1394.  The old code relied on
>     payload memory being appended directly after header memory.  This
>     assumption could break in the future.

This supersedes the patch "ieee1394: raw1394: prevent buffer overflow on
RAW1394_REQ_ASYNC_SEND". There was no buffer overflow, only a dependence
on details of hpsb_alloc_packet.
-- 
Stefan Richter
-=====-=-=== --== ==--=
http://arcgraph.de/sr/



