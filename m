Message-ID: <427BACAE.8010606@dennedy.org>
From: Dan Dennedy <dan@dennedy.org>
MIME-Version: 1.0
Subject: Re: Cycle seconds
References: <c840e15f86e5ddd6f076fcc9611d7c09@key.net>
In-Reply-To: <c840e15f86e5ddd6f076fcc9611d7c09@key.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  6 10:52:24 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Travis Griggs wrote:
 > One of the nice things about the isochronous firewire bus is the built
 > in time stamping via the cycle count. I use it quite a bit to coordinate
 > data recv'ed with data xmit'ed. Which works well as long as any of the
 > differences in timing are less than a second. But if there more than a
 > second, then it gets kinda hard. IIRC, there's a 3 bit cycle seconds
 > somewhere in the packet. Is there anyway to get access to this in an
 > isoch callback. I think I asked about this a long time ago, I've
 > searched the archives as well as google, but am not turning anything up.

An iso packet contains a 16bit timestamp trailer. It contains the 13 
bits of the cycle counter (8KHz) and therefore only has 3 bits for 
representing seconds. This is already supplied in the callback. In 
ohci1394.c, ohci_iso_recv_bufferfill_parse():

	/* parse timestamp */
	cycle = p[recv->dma_offset+0] | (p[recv->dma_offset+1]<<8);
	cycle &= 0x1FFF;

In ohci_iso_xmit_task():
	/* parse cycle */
	cycle = le32_to_cpu(cmd->output_last.status) & 0x1FFF;

Try removing the maskings from those operations. The goal of the design 
here was to do the iso header/trailer parsing and provide discrete 
values to the user, but I suppose Dan Maas did not want to add another 
item to the callbacks' parameter lists.





