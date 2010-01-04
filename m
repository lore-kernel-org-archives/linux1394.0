Message-ID: <4B424924.1090408@s5r6.in-berlin.de>
Date: Mon, 04 Jan 2010 21:01:40 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 14981] New: Kernel 2.6.32 defeats external FireWire disk
	power management
References: <bug-14981-4803@http.bugzilla.kernel.org/>	<4B41AF13.4020207@s5r6.in-berlin.de>
	<20100104125744.63932bba.billfink@mindspring.com>
In-Reply-To: <20100104125744.63932bba.billfink@mindspring.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Bill Fink <billfink@mindspring.com>, bugzilla-daemon@bugzilla.kernel.org

Bill Fink wrote:
> Not as a fix, but a possible workaround:
> 
> I have the following in my /etc/rc.local file to cause my external
> Firewire disk to spin down on inactivity:
> 
> /usr/local/sbin/autospindown sdb 3600 300 &
[...]
> (I don't remember where I got it from)

A variant of this script is for example listed here:
http://www.nslu2-linux.org/wiki/FAQ/SpinDownUSBHarddisks

[...]
> 		sdparm --command=stop -f /dev/$disk > /dev/null 2>&1

Some firmwares expect a variation of the stop command (more precisely,
of the Start Stop Unit command with start bit off):

		sg_start --stop --pc=3 /dev/$disk > /dev/null 2>&1

Otherwise they don't stop (Prolific PL-3507) or worse, hang later (TI
StorageLynx).  On many distributions, sg_start is part of a package
called sg3_utils.  --pc=2 may work for spin-down too.  The default would
be --pc=0 which is accepted by spec-compliant firmwares.

------------------

Timothy,

there is one more thing which you should check and report please:
$ cat /sys/class/block/${the_proper_device_name}/removable

Do this
  a) when the disk is attached at FireWire and
  b) when it is attached at USB.

(The "removable" flag is populated according to a flag in a SCSI
device's Inquiry response.  Its meaning is not whether the drive can be
disconnected, but whether the medium can be pulled out of the drive. If
--- and only if --- this flag is on, the sd driver module issues a
Prevent Allow Medium Removal command with a "prohibit medium removal"
bit to the disk whenever the disk device is opened, e.g. by mount.)
-- 
Stefan Richter
-=====-==-=- ---= --=--
http://arcgraph.de/sr/



