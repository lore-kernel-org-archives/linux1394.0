From: Andreas Koch <koch@esa.informatik.tu-darmstadt.de>
Subject: Re: Port in docking station fails, internal one is OK
Message-ID: <20050603214429.GB23004@erebor.esa.informatik.tu-darmstadt.de>
References: <20050602224427.GB11064@erebor.esa.informatik.tu-darmstadt.de> <42A0B136.7070300@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42A0B136.7070300@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  3 14:44:43 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Jun 03, 2005 at 09:36:22PM +0200, Stefan Richter wrote:
> Andreas Koch wrote:
> >	ohci1394: fw-host0: Runaway loop while stopping context: ...
> 
> Such errors have been seen in the past on PCs that had problems with PCI 
> resources. This is a hint that it might indeed be an issue with the bus 
> bridge which would be out of ohci1394's hands, but I am absolutely not 
> sure about it.

I looked into this more closely, and indeed, the PCI Express-to-PCI
bridge in the docking station is not memory-mapped correctly:

PCI: Cannot allocate resource region 7 of bridge 0000:02:00.0
PCI: Cannot allocate resource region 8 of bridge 0000:02:00.0

Config space accesses work (thus the devices are visible), but all
normal accesses fail (reads return 0xff).

The good news is that fixing this single problem will most likely
enable all peripherals in the dock (USB and FireWire).  The bad news
is that I have no idea yet on how to resolve this conflict :-((

Anyway, the ohci1394 driver is innocent here.

Many thanks for your help,
  Andreas Koch


> -- 
> Stefan Richter
> -=====-=-=-= -==- ---==
> http://arcgraph.de/sr/



