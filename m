Message-ID: <20040625141123.44185.qmail@web20107.mail.yahoo.com>
From: Jayateerth Fouzdar <fjayateerth@yahoo.com>
Subject: Re: Doubts over IEEE1394 Node addressing Mechanism
In-Reply-To: <20040622142456.GB32620@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 25 07:12:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi,
Thanks for your kind response,
The reason I asked below question was that,I wanted to
know, whether can shared memory model be implemented
across different PCs networked with IEEE1394b PCI host
adapters, so that Memory in One PC Process can be
accessed by a process in another PC.

One more issue is in your previous mails you have
advised to move to 2.6.5 or higher versions of the
kernel. Currently Iam working 2.6.3 and stuck up due
to some un-avoidable reasons!can u inform me where i
can get the exact differences between drivers for
2.6.3 and 2.6.5 what exactly are the important issues
for which i have to move to higher kernel versions

regards,
Jayateerth


--- Ben Collins <bcollins@debian.org> wrote:
> On Tue, Jun 22, 2004 at 06:42:03AM -0700, Jayateerth
> Fouzdar wrote:
> > Hi,
> > 
> > In IEEE1394 bus, each node has addressable space
> of 16
> > Tera Bytes (48 bits offset). But my IEEE1394 host
> PCI
> > card adapter card has only 4KB of buffer for each
> > Asynchronous and Isochronous Transactions. When I
> read
> > or write at locations greater than this address
> where
> > the operations will be performed.
> > If I want to read/write from another node greater
> than
> > the address given above, how IEEE1394 bus will
> handle
> > it or how should I take care of it in software?
> > 
> > I would be very thankful if some one can help me
> on
> > above issues.
> 
> Not sure what you mean. The buffer is just to take
> in packets, and
> doesn't have anything to do with addressable space.
> Each packet can be
> as large as 4kb.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> WatchGuard - http://www.watchguard.com/
> 



		
__________________________________
Do you Yahoo!?
New and Improved Yahoo! Mail - Send 10MB messages!
http://promotions.yahoo.com/new_mail 



