From: Bill Fink <billfink@mindspring.com>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-Id: <20030602191652.3a07c685.billfink@mindspring.com>
In-Reply-To: <20030602184949.A9325@morpheus>
References: <20030517220248.4c40f965.billfink@mindspring.com>
	<1053351323.3223.15.camel@ha008>
	<20030519103448.0192a933.billfink@mindspring.com>
	<1053368532.5253.3.camel@ha008>
	<20030519204226.2888ba66.billfink@mindspring.com>
	<1053401870.3558.5.camel@ha008>
	<20030601005019.49b4a0fc.billfink@mindspring.com>
	<20030601011818.52941cea.billfink@mindspring.com>
	<20030602184949.A9325@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun  2 16:18:03 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: dan@dennedy.org, linux1394-devel@lists.sourceforge.net

Hi Dan,

On Mon, 2 Jun 2003, Dan Maas wrote:

> * Bill Fink (billfink@mindspring.com) wrote:
> > > After some further investigation, I've developed a patch for dv1394.c
> > > that fixes the endianness issues with recent SVN releases (anything
> > > after version 739).  The attached patch is against version 945, and
> > > xine now works fine once more with playing "live" DV streams on my
> > > dual 500 MHz G4 PPC system.
> 
> Thanks for tracking this down. Great work!
> 
> I will test this just to make sure x86 still works, then apply your
> patch.

Since le16_to_cpu, le32_to_cpu, and cpu_to_le32 should all be noops
on x86, the old and new code should be totally equivalent on x86,
as hopefully your testing will verify (I didn't have an x86 machine
to use for testing).

						-Bill



