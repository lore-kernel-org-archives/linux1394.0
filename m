From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: Cycle master patch
Message-Id: <LCEIIHMNDMMNBIKJGOEKIEDODEAA.mattp@lsil.com>
MIME-Version: 1.0
In-reply-to: <3DBBEFD7.5000802@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 15:12:01 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>, Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Well....you can make a basic packet snooper with PCILynx.  But, because of
the PCI bus in there, you always run into latency issues and missed events
(like multiple bus resets, FireSnooper doesn't miss these).  The nifty
architecture is to be able to tell what state the PHY is at every step of
the way.  I know that the Data I/O can do that (they utilize test modes in
the IBM PHY to do it), but you'll never get that from PCILynx.

Another issue with using PCILynx is CRCs.  You can never send a packet that
has a CRC error.  The Link won't do it.

The absolute trick analyzer will be the one that doesn't actually have a
PHY, just the ability to tap the signals on TPA/TPB without participating in
1394 transactions.  This would require a custom PHY analog block that
nobody's really willing to build.  The FireSnooper and Data I/Os are the
closest to getting to that architecture.

/***********************
Matt Pujol
CoreWare Product Marketing
USB and 1394 CoreWare Technologies
Consumer Custom Solutions Division

LSI Logic
2001 Danfield Court
Fort Collins, Co 80525
970-206-5816
970-206-5116 fax
matt.pujol@lsil.com
***********************/

-----Original Message-----
From: Manfred Weihs [mailto:weihs@ict.tuwien.ac.at]
Sent: Sunday, October 27, 2002 6:53 AM
To: Kristian Hogsberg
Cc: Matt Pujol; linux1394-devel
Subject: Re: Cycle master patch


Kristian Hogsberg wrote:
> I didn't find the thread you're referring to, but did browse the
> archives a bit

Probably you did not find it, because the discussion was before the
switch to sourceforge (which happened IIRC somewhere in 2000). So you
should have a look at the old mailing list archives at
http://eclipt.uni-klu.ac.at/pipermail/linux1394/

>>If you really want to make a decent bus analyzer, you really have to shell
>>out the bucks for a custom link architecture.
>
>
> Could you elaborate on this?  Do you mean a dedicated hardware
> solution like the firesnooper?  Are you saying you cant build a decent
> pcilynx based bus analyzer, if so, why?

That is exactly the question I wanted to ask. I always thought that it
is possible to write a bus analyzer using my pcilynx cards.
(Unfortunately I had not the time to do that :-( ). Why should that be
impossible?

Manfred




