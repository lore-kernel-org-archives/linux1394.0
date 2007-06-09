Message-ID: <466AD80C.6060802@s5r6.in-berlin.de>
Date: Sat, 09 Jun 2007 18:40:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix pci resume to not pass in a __be32 config rom.
References: <11810860252987-git-send-email-krh@redhat.com>
In-Reply-To: <11810860252987-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> The ohci_enable() function shared between pci_probe and pci_resume
> takes a host endian config rom, but ohci->config_rom is __be32.  This
> sets up the config rom in the wrong endian on little endian machine,
> specifically, BusOptions will be initialized to a 0 max receive size.
> 
> This patch changes the way we reuse the config rom so that we avoid
> this problem.

I tested it with APM suspend-to-ram and a VIA VT6306 based 1394a CardBus
card now.

Suspend and resume work if fw-ohci alone or both fw-ohci and fw-sbp2 are
loaded and *nothing is connected* during suspend.  I can use an SBP-2
disk after resume.  So that's an improvement from before the patch.

I also can suspend and resume with a 1394a SBP-2 disk connected during
suspend (Momobay FX-3A with TI StorageLynx bridge), and the disk is
accessible after resume.  There was no new "Attached scsi disk..."
message after resume, i.e. the SCSI stack didn't notice that fw-sbp2 had
to log in again after resume.

It's also no problem to have a linkless 1394a hub connected during a
suspend/resume cycle.

If I replug the disk from the card into the hub while the notebook is
asleep, the fw-core will destroy the old firewire unit on resume and
create a new one into which fw-sbp2 logs in; i.e. the old SCSI device is
destryed and a new SCSI device is created.

During one of the tests, pci_set_power_state failed with -EINVAL.  IIRC
the controller was not brought back again at resume because of the
non-zero return of pci_suspend.  Alas I didn't take not if reloading
fw-ohci fixed it or if I also had to eject and insert the card again.

However, there is one bigger problem:

With a 1394b SBP-2 disk connected at suspend (MacPower Icecube+ with
OXUF 922 bridge), the kernel will lock up
  - right after resume if fw-sbp2 was loaded before suspend
  - or immediately when fw-sbp2 is modprobed after resume.
I couldn't get a panic message.  It seems to lock up instantaneously
when fw-sbp2 gets to work.  But it might actually have happend after
there was already SCSI access to the disk, because the bridge did at
least spin up the HDD in one test which I did after the bridge had the
HDD spun down.  (The panic also occurs if the HDD was already spinning.
It also occurs if the disk sits behind a hub.)

There is no problem if I use the 1394b disk with fw-sbp2, unplug it,
suspend, resume, plug it back in again, and start using it again with
fw-sbp2.

There is also no problem if I have the 1394b disk plugged in the hub,
use it with fw-sbp2, suspend, replug it into the card, and resume.
(That's obviously because due to the topology change, the old SCSI
device will be destroyed right after resume and a new SCSI device will
be created.)
-- 
Stefan Richter
-=====-=-=== -==- -=--=
http://arcgraph.de/sr/



