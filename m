From: Bill Fink <billfink@mindspring.com>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-Id: <20030601005019.49b4a0fc.billfink@mindspring.com>
In-Reply-To: <1053401870.3558.5.camel@ha008>
References: <20030517220248.4c40f965.billfink@mindspring.com>
	<1053351323.3223.15.camel@ha008>
	<20030519103448.0192a933.billfink@mindspring.com>
	<1053368532.5253.3.camel@ha008>
	<20030519204226.2888ba66.billfink@mindspring.com>
	<1053401870.3558.5.camel@ha008>
Mime-Version: 1.0
Content-Type: multipart/mixed;
 boundary="Multipart_Sun__1_Jun_2003_00:50:19_-0400_102a5f30"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 31 21:51:05 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

--Multipart_Sun__1_Jun_2003_00:50:19_-0400_102a5f30
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi Dan,

On 19 May 2003, Dan Dennedy wrote:

> > The weird thing is, that when you originally got the PPCs to work by
> > byte swapping the DMA programs, the sparcs seemed to work fine either
> > with or without the byte swapping, so I'm not sure they're a good
> > test of any endianness issues.
> 
> yes, I recall something along those lines too. I have an iMac DV too,
> that I once started to install Linux on, but failed to get X working.
> Then, I reinstalled MacOS, and I gave it to the kids, but they don't
> like it too much. So, I'll take it back and try again. This is supposed
> to help with tacking dvgrab+Kino endian issues too...

After some further investigation, I've developed a patch for dv1394.c
that fixes the endianness issues with recent SVN releases (anything
after version 739).  The attached patch is against version 945, and
xine now works fine once more with playing "live" DV streams on my
dual 500 MHz G4 PPC system.

There were two separate endianness bugs.  One involved the xferstatus
and the other involved next_dma.  I also moved the irq_printk for the
xferStatus/resCount to before the if statement checking the xferstatus,
as it is more useful there in case there is a bad xferstatus (such as
I encountered because of the endianness bug).

Hopefully someone will commit this to SVN.

						-Thanks

						-Bill

--Multipart_Sun__1_Jun_2003_00:50:19_-0400_102a5f30--



