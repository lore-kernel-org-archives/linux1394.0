From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2: initial bus scan gone
Message-ID: <20030427163621.GY2774@phunnypharm.org>
References: <200304270030.h3R0TxVO012036@hirsch.in-berlin.de> <20030427013934.GV2774@phunnypharm.org> <20030427115603.5575cb8d.billfink@mindspring.com>
Mime-Version: 1.0
In-Reply-To: <20030427115603.5575cb8d.billfink@mindspring.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 27 09:55:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

> Also, from my personal experience and following the ieee1394 user and
> devel mailing lists, it doesn't seem that there are any significant
> stability problems with the sbp2 driver.

Using the old sbp2:

 - Load ohci1394
 - Load sbp2
 - Unload ohci1394
 - ls /proc/scsi/sbp2

Instant crash. There's a dozen other combinations, some of which include
devfs.

> I think a better course would have been a kernel compile time option
> to disable the initial SCSI bus scan for anyone who might want to do
> so, but with the default being to perform the scan.

I didn't just disable the scan. I rewrote the order and logic of how
sbp2 initializes itself with the scsi layer and ieee1394 layer. The old
logic:

load sbp2

	register scsi host template

		scsi detect callback registered with ieee1394 layer highlevel/protocol

			ieee1394 layer calls add_host callbacks, registering scsi hosts

			ieee1394 layer calls ud probe callbacks, registering scsi devices

		scsi scan occurs

That worked nicely, except that when you cannot now just plain remove a
scsi host, for instance when you unload ohci1394. So in this case if you
did unload ohci1394, the scsi host template is still in place (because
sbp2 loaded it only once, and unloads it on module exit) and the
scsi-host pointer allocated for the ohci1394 card is also still there.

Calling scsi_unregister() does not fix this since the proc/devfs/device
entries are not removed in that case.

So now we create a host template for each scsi device. Like this:


load sbp2

	register with ieee1394 layer highlevel/protocol

		ieee1394 layer calls add_host callbacks, registering a
		template/host for each one

			scsi detect callback

			scsi scan

		ieee1394 layer calls ud probe callbacks, registering
		scsi devices


You can see the scsi scan occurs before the devices are registered.

Please do not suggest how to do this. If you think you know enough,
create a patch that does not crash.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



