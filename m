Message-ID: <501905F4.9000205@ladisch.de>
Date: Wed, 01 Aug 2012 12:33:24 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: OHCI GUIDs via module parameters
References: <5018BD53.4070708@gatzka.org>
In-Reply-To: <5018BD53.4070708@gatzka.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

Stephan Gatzka wrote:
> Our hardware guys decided not to solder an external EEPROM on the PCB
> to store the GUIDs for the OHCI chip.

Many motherboards do the same, and then initialize the GUID in the BIOS.

> To get the GUIDs into the OHCI we patched the OHCI driver to support
> a module parameter with a list of GUIDs to use.

There's nothing about this in the OHCI spec; this is very hardware
dependent and won't work with other controller chips.  (Out of
curiousity: which controller are you using?)

(And since you mention a list: how do you specify which GUID applies
to which controller?)

> What I'm asking for is if there is a chance to get such a patch into
> mainline.

The only requirement for this function is that it is done before the
actual driver initialization, so it doesn't need to be in the OHCI
driver itself.

A better place would be something like a PCI quirk.  Is your hardware
so embedded that it has machine-specific bootup code somewhere?


Regards,
Clemens



