Subject: ohci1394: no interrupt on iso receive
From: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Message-Id: <1086252123.5459.14.camel@HI260045.de.bosch.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  3 01:43:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

i've running into trouble using ohci1394 driver to receive iso packet.

I've compile with debugging on to see interrupts and so on...

First, async packets are working and generating interrupts. To test iso
receive i use dumpiso, it enables all channels and i send a iso packet
using a firespy hardware snooper. The packet is sent but the card does
not generate an interrupt. The strange thing is,  Shortly after i close
dumpiso, the card generates one isorx interrupt!!! Here is the dmesg
output:

--snip---
ohci1394: fw-host0: Listening enabled on channel 1
...
ohci1394: fw-host0: Listening enabled on channel 63
ohci1394: fw-host0: Listening disabled on channel 1
...
ohci1394: fw-host0: Listening disabled on channel 63
ohci1394: fw-host0: IntEvent: 00000080
ohci1394: fw-host0: Freeing dma_rcv_ctx 0
ohci1394: fw-host0: ISO receive legacy context deactivated
--- snip ---

System Information:
Kernel 2.6.4-54.4 with full debug enabled (SuSE 9.1)
loaded modules: ieee1394 ohci1394 raw1394
chip: Texas Instruments TSB82AA2


Bye, thanx for all suggestions!




