From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-ID: <20030602184949.A9325@morpheus>
References: <20030517220248.4c40f965.billfink@mindspring.com> <1053351323.3223.15.camel@ha008> <20030519103448.0192a933.billfink@mindspring.com> <1053368532.5253.3.camel@ha008> <20030519204226.2888ba66.billfink@mindspring.com> <1053401870.3558.5.camel@ha008> <20030601005019.49b4a0fc.billfink@mindspring.com> <20030601011818.52941cea.billfink@mindspring.com>
Mime-Version: 1.0
In-Reply-To: <20030601011818.52941cea.billfink@mindspring.com>; from billfink@mindspring.com on Sun, Jun 01, 2003 at 01:18:18AM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun  2 15:50:11 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: dan@dennedy.org, linux1394-devel@lists.sourceforge.net

* Bill Fink (billfink@mindspring.com) wrote:
> > After some further investigation, I've developed a patch for dv1394.c
> > that fixes the endianness issues with recent SVN releases (anything
> > after version 739).  The attached patch is against version 945, and
> > xine now works fine once more with playing "live" DV streams on my
> > dual 500 MHz G4 PPC system.

Thanks for tracking this down. Great work!

I will test this just to make sure x86 still works, then apply your
patch.

Dan




