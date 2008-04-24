Message-ID: <4810E05F.1000609@s5r6.in-berlin.de>
Date: Thu, 24 Apr 2008 21:32:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: why does ieee1394 depend on BROKEN?
References: <alpine.LFD.1.10.0804241448030.17179@localhost.localdomain>
In-Reply-To: <alpine.LFD.1.10.0804241448030.17179@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Robert P. J. Day" <rpjday@crashcourse.ca>
Cc: linux1394-devel@lists.sourceforge.net

Robert P. J. Day wrote:
>   i'm just curious about this in drivers/ieee1394/Kconfig:
> 
> =====
> menu "IEEE 1394 (FireWire) support"
>         depends on PCI || BROKEN     <--- ???

"PCI || BROKEN" means "hide this menu on systems which have no PCI, 
unless the user wants his build BROKEN".

Actually, the midlayer of the firewire stack, the currently only one 
highlevel driver of the firewire stack, and the highlevel drivers of the 
ieee1394 stack do not depend on PCI, and the midlayer of the ieee1394 
stack can be trivially converted to the generic DMA API to also not 
depend on PCI.  There is even an out-of-tree low-level-driver for a 
FireWire controller which AFAIR is not a PCI driver/ chip.

However, since all commonly available FireWire controllers are PCI or 
PCIe chips (and even used in embedded systems nowadays), and all in-tree 
low-level ieee1394/ firewire drivers are PCI drivers, it does not make 
sense to show this menu on platforms which don't have PCI.

The above quoted dependency was added by commit
eeca7a36a86db8bfc1945dd7f6f0c22a6b66b31d
"[S390] Kconfig: refine depends statements."
-- 
Stefan Richter
-=====-==--- -=-- ==---
http://arcgraph.de/sr/



