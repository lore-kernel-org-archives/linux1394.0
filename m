Message-ID: <452FFF41.3000702@s5r6.in-berlin.de>
Date: Fri, 13 Oct 2006 23:04:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: HOWTO implement 800mb iso support ?
References: <20061013093154.229250@gmx.net>
In-Reply-To: <20061013093154.229250@gmx.net>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Alexander Neundorf wrote:
> is 800mbit currently supported for isochronous receiving/sending ?
> (AFAIK it isn't, please correct me if I'm wrong).

I think the speed itself is supported, but I may be wrong either.

> At 800 mbit the packets can be bigger than 4KB. I remember vaguely
> that the 4 Kb correspond to the page size.

Ohci1394 currently requires packet size including headers <= PAGE_SIZE.
IIRC this is already an issue with maximum-sized isochronous packets at
S400 on architectures with PAGE_SIZE == 4096. It is also an issue with
asynchronous packets at S800, except for the physical request unit which
does not involve ohci1394's receive DMAs or transmit DMAs. Eth1394 and
sbp2 both have workarounds for this limitation, i.e. they avoid packets
that are too large for ohci1394's buffers.

> I might have some time in the next weeks to work on this.
> So, can somebody give me some pointers what needs to be done to
> implement 800mbit iso support in the drivers ?
> For instance which files are affected, which problems are to expect
> etc.

I think it is solely a problem in ohci1394. But there may be issues
lurking in higher levels which turn up only after ohci1394 is extended
to support larger packets.

Alas I can't give further advice on ohci1394's limitations. Have a look
at how it accesses its buffers.
-- 
Stefan Richter
-=====-=-==- =-=- -==-=
http://arcgraph.de/sr/



