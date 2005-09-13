Message-ID: <4326E477.3060907@Nomadics.com>
From: Virgil Smith <Virgil@Nomadics.com>
MIME-Version: 1.0
Subject: ohci.c phys_dma Disable Bug 
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 13 07:41:00 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

In the following snippet (lines 2523 - 2534 of ohci.c, taken from 2.6.13 
kernel sources) the else clause fails to disable physical dma transfers 
from the host controller.  Writing to "Set" registers in the OHCI sets 
the specified bits in the register, it does NOT clear any bits in the 
register.

====== snippet ======
/* Turn on phys dma reception.
*
* TODO: Enable some sort of filtering management.
*/
if (phys_dma) {
    reg_write(ohci,OHCI1394_PhyReqFilterHiSet, 0xffffffff);
    reg_write(ohci,OHCI1394_PhyReqFilterLoSet, 0xffffffff);
    reg_write(ohci,OHCI1394_PhyUpperBound, 0xffff0000);
} else {
    reg_write(ohci,OHCI1394_PhyReqFilterHiSet, 0x00000000);
    reg_write(ohci,OHCI1394_PhyReqFilterLoSet, 0x00000000);
}
====== END snippet ======

The else clause should read....

} else {
    reg_write(ohci,OHCI1394_PhyReqFilterHiClear, 0xffffffff);
    reg_write(ohci,OHCI1394_PhyReqFilterLoClear, 0xffffffff);
}

Because the PhyReqFilterHi/Lo registers initialize to 0 on power up (at 
least that's my interpretation of the spec) this bug <might> only be 
expressed if someone unloads the module and then manages to reload it 
with the phys_dma module parameter cleared.  However, it seems pretty 
clear that the code does not actually do what was intended, and actually 
clearing out the filter mask would be a good thing (bus resets do not 
clear the "all" bit in the register, which if set overrides the other bits).




