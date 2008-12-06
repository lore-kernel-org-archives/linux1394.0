From: Frans Pop <elendil@planet.nl>
Subject: Re: ohci1394: "irq 19: nobody cared" during resume from suspend to ram
Date: Sat, 6 Dec 2008 14:37:24 +0100
References: <200812061316.38460.elendil@planet.nl>
	<493A79FE.1050403@s5r6.in-berlin.de>
In-Reply-To: <493A79FE.1050403@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200812061437.25977.elendil@planet.nl>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "Rafael J. Wysocki" <rjw@sisk.pl>, linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

On Saturday 06 December 2008, Stefan Richter wrote:
> drivers/ieee1394/ohci1394.c and drivers/firewire/fw-ohci.c are
> different beasts.  Your dmesg shows the former to be active.  Please
> check.

Oops. Thanks for the correction.

That actually makes more sense as ohci1394.c currently does not call 
free_irq during suspend. I'll see if I can come up with something for 
that driver.



