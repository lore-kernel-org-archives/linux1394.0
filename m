From: a.neundorf-work@gmx.net
MIME-Version: 1.0
Subject: new rawiso: I found my two missing iso packets...
Message-ID: <29873.1057318094@www35.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul  4 04:29:12 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, 
 
I'm working with a firewire camera, which doesn't transmit a continous
stream, 
but a block (a photo) of data. Therefor I need to receive *all* iso packets.
Under 
certain circumstances it happens reproducable, that the last two packets are

missing (I'm expecting 1091 packets each 2940 data bytes + 8 byte firewire 
header). 
Now I found them ! :-) 
When noticing that the last packets are missing, I forced a call to 
ohci_iso_recv_bufferfill_task().  
The loop inside exits here: 
 
if (rescount != 0) { 
    DBGMSG(recv->ohci->id, "iso_recv_bufferfill_task() stat:0x%08X", 
im->status); 
     /* the card is still writing to this block we can't touch it until it's
done */ 
      break; 
} 
 
The status is 0x845101D0, i.e. 3632 bytes of the 4096 byte large buffer are 
already filled (in dma_block 1141). This is one complete 2948 byte packet
and 
the last 684 bytes of the previous packet. 
 
The dma_blocks were filled like this (using the dbgmsg() from above): 
 
block_dma 1140: 0x845108D8 -> 2264 byte free-> the complete packet #1089 
which is the last one received in my app 
 
block_dma 1141: 0x84510D54 -> 3412 byte free-> the last 684 byte of packet 
#1090, the first 2264 byte of packet #1090 are filled in block 1140 
 
block_dma 1141: 0x845101D0 -> 464 byte free -> the 2948 byte of packet 
#1091 were filled in behind the packet #1090 
 
Then ohci_iso_recv_bufferfill_parse() is called. This terminates at the
following 
condition: 
 
/* stop parsing once we arrive at block_dma (i.e. don't get ahead of DMA) */

if (this_block == recv->block_dma) { 
   DBGMSG(0, "iso_recv_bufferfill_parse() 1 block: %d",this_block); 
   break; 
} 
 
This means that because this_block==block_dma, packets #1090 and #1091 
are not processed, although they are already completely in the buffer. 
I need a way to get them into userspace, if not automatically, then
on-demand, 
I know when there are packets missing and they could be hanging there. 
 
But one strange thing I don't understand: the described problem appears when
I 
receive 4 photos, each 1091 packets, from the camera. It does not happen 
when I receive 1,2 or 3 photos. 
Then the blocks fill like this and I receive *all* packets: 
 
block_dma 1568: 0x84510B74 -> 2932 byte free 
 
block_dma 1569: 0x84510FF0 -> 4080 byte free 
 
block_dma 1570: 0x845108E8 -> 2280 byte free 
 
Actually I wonder why I receive all packets in this case. 
 
Maybe somebody has an idea ? 
 
Bye 
Alex 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++

Jetzt ein- oder umsteigen und USB-Speicheruhr als Prämie sichern!




