Message-ID: <32897.10.0.0.148.1096727354.squirrel@10.0.0.148>
Subject: Can a firewire device write to local memory?
From: "Brian Wagener" <brian@forceconstant.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct  2 07:34:24 2004
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I am writing some firewire code to control a custom camera type device
using libraw1394.  It has a register named IMAGE_WRITE_DATA_ADDRESS, which
from what I understand from reading the docs for it, is where you can put
a local memory pointer, then the ieee1394 device will automatically store
data there, but I didn't know that this could even be done with firewire. 
If you think it is possible what kind of address do you think should be
put there?  Below is the snippets from the documentation I have about this
feature.

"Image data can be sent to a host computer via the 1394 interface.  The
data is sent via a series of asynchronous block write transactions into
the node address space of the host computer.  The camera is informed as to
where the data through the use of the IMAGE_WRITE_DATA_ADDRESS"

"The IMAGE_WRITE_DATA_ADDRESS occupies 64 bits, The first 32-bits are the
high part of the address, and the last 32-bits are the low part"

And here is a snippet of the code I am using to set this value.

  uint32 lnWriteAddress[2];
  lnWriteAddress[0] = ( (uint32)mpImageBuffer & 0xFFFF0000 ) >> 16 ;
  lnWriteAddress[1] = (uint32)mpImageBuffer & 0xFFFF ;

  mcFirewireBus.Write(mnMyFirewireNode,
                      IMAGE_WRITE_ADDRESS_REGISTER,
                      sizeof(lnWriteAddress),
                      (uint8 *)lnWriteAddress);



Thanks,
Brian




