Message-ID: <3EE1074B.10605@cs.unc.edu>
From: Justin Hensley <hensley@cs.unc.edu>
MIME-Version: 1.0
Subject: DMA to a specific address.
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  6 14:28:05 2003
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

I posed a similar question to this a little while ago.

I have an nForce2 motherboard, and I want to DMA video straight from 
firewire to texture memory.  It seems like this should be possible with 
an nForce motherboard, since the the video card memory is shared with 
the main memory.  Nvidia has an API for allocating video memory.  I'd 
like to tell the video1394 subsystem to use the address that I get from 
the nvidia API. 

Is this possible?  Would I have to change much? Any ideas where to start?

-j




