Message-Id: <200307281855.h6SIsxnr008756@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sleep support
In-Reply-To: <1059410572.16601.29.camel@lxws8.ad.newisys.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 28 11:56:10 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net, nall@themountaingoats.net

On 28 Jul, Jon Nall wrote to linux1394-user:
> i'm trying to add sleep support to the linux1394 drivers (specifically
> sbp2) on my Apple TiBook. i've had some success, but would like to hear
> what the developers have to say about what's needed for proper
> sleep/wake behavior.

(This fits into linux1394-devel. I suggest to delete linux1394-user
from Cc in follow-ups.)

> to date, i've added sleep hooks into ohci1394.c which will properly
> power the FW chipset down/up on sleep/wake. this fixes a kernel oops
> when rmmod'ing ohci1394 after sleeping. 

If I do this here on x86 with a CardBus adapter, ohci1394 can be
unloaded without oops:

Jul 28 20:21:17 york kernel: ieee1394: Host removed: Node[00:1023]  GUID[00d0f5200800613d]  [Linux OHCI-1394]
Jul 28 20:21:17 york kernel: ohci1394_0: Runaway loop while stopping context: ...
Jul 28 20:21:17 york last message repeated 3 times

This is Linux 2.4 with APM, without ACPI, ohci1394 rev. 939.
It was already possible before ohci1394_pci_driver.resume was
added, IIRC.

The ohci1394_pci_driver.resume stub did not change the fact that
the 1394 subsystem becomes unresponsive after a suspend-resume-
cycle. E.g. nodes added afterwards are not recognized, and nodes
that were removed during suspend mode are still there according
to the nodemgr.

I don't know if my particular card imposes a hardware limitation
with regard to suspend/resume, though.

> however, i feel sure there is more needed than just powering the port
> on/off and disabling/enabling interrupts. i'd really appreciate some
> guidance on how to handle sleep in the sbp2 driver. it seems i need to
> disconnect the drive with sbp2_disconnect(), but i'm unsure at what
> level in the stack i should be causing that function to be called.
> 
> also, what should happen if a drive is mounted a the machine is put to
> sleep?

Perhaps you should look what is done in other SCSI low level
drivers and in IDE drivers (if there is anything more power
management related stuff than that what belongs into ohci1394).
Additionally, the 1394 bus topology changes at the moment the
host is suspended and when it resumes, hence sbp2 has to attempt
to reconnect to all drives, obviously.

I wonder if sbp2_disconnect is needed or if it is desirable at all.
-- 
Stefan Richter
-=====-=--== -=== ===--
http://arcgraph.de/sr/




