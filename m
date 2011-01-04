Date: Tue, 4 Jan 2011 09:04:08 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: flush AT contexts after bus reset -
	addendum
Message-ID: <20110104090408.283065bc@stein>
In-Reply-To: <20110103215303.GC10810@redhat.com>
References: <4D0625F2.4080508@ladisch.de> <20101213192621.53602727@stein>
	<4D072365.7090907@ladisch.de> <20101214204204.18b6de2b@stein>
	<1293198015.25617.1412105065@webmail.messagingengine.com>
	<20110101151540.7537faea@stein> <20110103215303.GC10810@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jarod@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 03 Jarod Wilson wrote:
> On Sat, Jan 01, 2011 at 03:15:40PM +0100, Stefan Richter wrote:
> > Add comments
> >   - on why bus_reset_tasklet flushes AT queues,
> >   - that commit 76f73ca1b291 can possibly be reverted now.
> > 
> > Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> Acked-by: Jarod Wilson <jarod@redhat.com>

I will start to test the revert on my JMB381 and other controllers
after the next merge with Linus.
-- 
Stefan Richter
-=====-==-== ---= --=--
http://arcgraph.de/sr/



