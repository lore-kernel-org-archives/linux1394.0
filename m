Message-ID: <45CD9505.10205@s5r6.in-berlin.de>
Date: Sat, 10 Feb 2007 10:48:53 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Problem with the Ricoh chipset and freebob
References: <e2d049c50702092246s6095516by73089f302035460c@mail.gmail.com>
In-Reply-To: <e2d049c50702092246s6095516by73089f302035460c@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arthur Moore <arthur.moore@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Arthur Moore wrote:
> I have a brand new dell laptop with the Ricoh chipset firewire
> controller. While using freebob, it will die, and I get the following
> message from dmesg:
> 
>> ohci1394: fw-host0: Unrecoverable error!
>> ohci1394: fw-host0: Iso Xmit 0 Context died: ctrl[60649806] cmdptr[f000e2c3]

FWIW, the "event" part of the ctrl bitfield means "evt_descriptor_read =
An unrecoverable error occurred while the Host Controller was reading a
descriptor block."

> This halts all firewire audio (I'm using the Presonus Firepod). The
> Freebob developers said I should head over here to get some
> information on this. Does anyone know what's going on here?

The Ricoh chip is known to fail in audio transmission, but so far we
don't know why or if there are any countermeasures.

Since this could be a driver bug, please add your report to
http://bugzilla.kernel.org/.
-- 
Stefan Richter
-=====-=-=== --=- -=-=-
http://arcgraph.de/sr/



