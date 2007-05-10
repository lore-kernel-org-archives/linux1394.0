Message-ID: <46435EF5.5010306@s5r6.in-berlin.de>
Date: Thu, 10 May 2007 20:05:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [git pull] New firewire stack (updated)
References: <4637A29F.6070302@redhat.com>
	<tkrat.b635518ff171071d@s5r6.in-berlin.de>
	<20070510173850.GA31826@infradead.org>
In-Reply-To: <20070510173850.GA31826@infradead.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Hellwig <hch@infradead.org>
Cc: Bill Fink <billfink@mindspring.com>, Kristian H?gsberg <krh@redhat.com>, Linus Torvalds <torvalds@linux-foundation.org>, John Stoffel <john@stoffel.org>, linux-kernel@vger.kernel.org, Adrian Bunk <bunk@stusta.de>, Gene Heskett <gene.heskett@gmail.com>, Pekka Enberg <penberg@cs.helsinki.fi>, Jonathan Woithe <jwoithe@localhost>, Olaf Hering <olh@suse.de>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, Sam Ravnborg <sam@ravnborg.org>

Christoph Hellwig wrote:
> ACK from me.  I still have some comments but none of them is a merge
> blocker.

I put one small fix that Kristian sent on hold (const char * vs char *
for shostt->proc_name) to let a related patch go to scsi-misc first.
So this open item is my fault, not his. :-)
-- 
Stefan Richter
-=====-=-=== -=-= -=-=-
http://arcgraph.de/sr/



