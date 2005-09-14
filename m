Message-ID: <4328BE9B.8010403@Nomadics.com>
From: Virgil Smith <Virgil@Nomadics.com>
MIME-Version: 1.0
Subject: phys_dma and ditching that other OS Boot
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 14 17:23:44 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Recently I posted a request that the following else clause in ohci.c ...

if (phys_dma) {
   reg_write(ohci,OHCI1394_PhyReqFilterHiSet, 0xffffffff);
   reg_write(ohci,OHCI1394_PhyReqFilterLoSet, 0xffffffff);
   reg_write(ohci,OHCI1394_PhyUpperBound, 0xffff0000);
} else {
   reg_write(ohci,OHCI1394_PhyReqFilterHiSet, 0x00000000);
   reg_write(ohci,OHCI1394_PhyReqFilterLoSet, 0x00000000);
}

be changed to...

} else {
   reg_write(ohci,OHCI1394_PhyReqFilterHiClear, 0xffffffff);
   reg_write(ohci,OHCI1394_PhyReqFilterLoClear, 0xffffffff);
}

I'd like to amend that to...

} else {
   reg_write(ohci,OHCI1394_PhyReqFilterHiClear, 0xffffffff);
   reg_write(ohci,OHCI1394_PhyReqFilterLoClear, 0xffffffff);
   reg_write(ohci,OHCI1394_PhyUpperBound, 0x00010000);
}

While I expect that most people run with the phys_dma module parameter 
set to 1/true (the default), for anyone who does not this particular bug 
would be most distressing since the ohci driver would fail to configure 
the host controller to NOT do "physical" transfers.  Specifically it 
fails to configure the controller one way or another.  Bugs like this 
are likely the reason for problem reports stating that "it doesn't work 
unless I boot Windows first" or "it doesn't work if I boot this kernel 
without powering the machine off first".  So in the spirit of "ditching 
that other OS", here's one bugfix.   I encourage everybody to dig 
through the code for more ;-)

The reason for setting the PhyUpperBound to 0x00010000 is that when I 
left it at 0xffffffff my host controller didn't perform "posted writes" 
(or notify the driver of anything at all) even though the PhyReqFilter 
was cleared out.  In other words stopping the "physical unit" didn't 
free up any address range for "posted writes" with the "async unit".  
I'd suggest setting the PhyUpperBound to 0 so that the entire address 
range could actually function, but the ohci docs state that when the 
PhyUpperBound register is set to 0 the operating "Physical Upper Bound" 
is effectively 0x0001_00000_0000.  So, I'm assuming that value is a 
minimum and suggesting that minimum.

I'll leave the explanation for why <I> was disabling phys_dma for 
another post.




