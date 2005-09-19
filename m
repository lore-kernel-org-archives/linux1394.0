Message-ID: <432F0EFA.7080303@nomadics.com>
From: Virgil Smith <virgil@nomadics.com>
MIME-Version: 1.0
Subject: A Curiosity: What invokes sbp2_handle_status_write?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 19 12:20:15 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 <linux1394-devel@lists.sourceforge.net>

sbp2.c registers this as an address range write callback handler via 
hpsb_register_addrspace, but the associated address 
(SBP2_STATUS_FIFO_ADDRESS) falls within the "Physical" request range for 
OHCI (as it is configured in ohci1394.c) which means that writes to this 
region won't be reported by the ohci host controller through interrupts, 
nor will entries be made in the async request "dma context programs".

So I don't see how this routine would ever run if phys_dma is set for 
ohci1394.c (its not clear to me that it would consistently run if 
phys_dma is NOT set, but I'm trying to work that out).

Also, if this routine never runs in the current code configuration, what 
would be the result if it DID run?






