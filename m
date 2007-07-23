Message-ID: <46A49172.2060200@s5r6.in-berlin.de>
Date: Mon, 23 Jul 2007 13:30:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [BUG] firewire: mass-storage i/o-problems
References: <200707222332.12270.andreas.messer@stud-mail.uni-wuerzburg.de>
	<46A3E973.6090701@s5r6.in-berlin.de>
	<200707231007.50565.andreas.messer@stud-mail.uni-wuerzburg.de>
In-Reply-To: <200707231007.50565.andreas.messer@stud-mail.uni-wuerzburg.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Messer <andreas.messer@stud-mail.uni-wuerzburg.de>
Cc: Manuel Lauss <mano@roarinelk.homelinux.net>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Andreas Messer wrote:
> On Monday, 23. Juli 2007 01:34 Stefan Richter wrote:
>> Are you sure the FireWire controller is from VIA?  Check with lscpi.
>> The NVidia nForce2 chipset has an own FireWire controller, and that one
>> is only "supported" by a gross hack in ohci1394 and at the moment
>> unsupported in firewire-ohci.
...
> The first System, where harddisc don't work at all with the new stack: 
> Nvidia NForce2 Ultra Chipset; 1GB RAM; XP-M 2600; FW-Controller is
> PCI addon card; lspci says Via

OK, if it's an add-on card, then you surely got the right information
from lspci.  I tested 3 different VIA controllers, they all worked for me.

> Vanilla Kernel 2.6.22, apic, Preempt, Dynamic Tics. hmm something else 
> interesting?

I haven't tested dyntics yet, should do so eventually.
-- 
Stefan Richter
-=====-=-=== -=== =-===
http://arcgraph.de/sr/



