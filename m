Message-ID: <438CB8E8.7080105@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fwd: Dropped ISO Packets
References: <CEDAB32C-F6D3-4B3B-AB9A-6A4B0194D1C7@cs.yorku.ca> <5F27E623-B7E8-42FE-A091-34D1FF64B0A1@cs.yorku.ca>
In-Reply-To: <5F27E623-B7E8-42FE-A091-34D1FF64B0A1@cs.yorku.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 29 12:27:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Andrew Hogue <hogue@cs.yorku.ca>

Andrew Hogue wrote:
> Yes, I understand why it would drop the packets, however this causes  a 
> huge problem for me.
> I'm doing research in computer vision and require that the cameras  
> record constantly at 30fps for at least 1 hour.  I cannot
> have any slow downs or glitches in the image capture.
> 
> On my other PC, it works perfectly but it seems to only have this  
> problem on my SlimPRO board.  I'm using the onboard firewire (since  
> there are no PCI slots on the board) which is why I can't just change  
> the PCI slot.
> 
> It seems that the VGA controller, one of the uhci usb's and the 1394  
> device are all on the same interrupt.
> 
> Any ideas as to how to change this?  I've tried using noapic as a  
> kernel option, but this breaks other things.

I don't know how to do that, but you could
  - ask at another list (Where is PCI discussed? linux-kernel?)
  - check the IO subsystem, DMA should be enabled
  - don't load the USB driver, or hack it so that it is not bound to
    the controller which shares the interrupt (don't ask me how)
  - set the machine up to run without frame buffer, i.e. only with text
    console or perhaps even headless
  - try to lower the latency of the system (enable kernel preemption,
    try deadline IO scheduler and other IO schedulers)
  - Are there still low-latency patches around?

But it seems you have hard realtime requirements. Consider to switch to 
an OS with hard realtime capability.
-- 
Stefan Richter
-=====-=-=-= =-== ===-=
http://arcgraph.de/sr/



