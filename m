Message-ID: <46435CC2.2060909@s5r6.in-berlin.de>
Date: Thu, 10 May 2007 19:56:18 +0200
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
> On Thu, May 10, 2007 at 07:26:56PM +0200, Stefan Richter wrote:
>>   - The drivers still live in drivers/firewire/, i.e. have not been put
>>     into mainline's drivers/ieee1394/.
> 
> I don't quite like that.  Then again git handles renames pretty nicely
> and I hope we'll just shift the new drivers in place when the old code
> goes away completely to give people a seamless migration.

There were some comments in this and past reviews pro and contra the
directory split.  For me, it was easier to deal with patch handling that
way since the stack went into -mm, but once the stack is in Linus' tree,
my work will probably be easier anyway.
-- 
Stefan Richter
-=====-=-=== -=-= -=-=-
http://arcgraph.de/sr/



