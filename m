Message-Id: <200302010141.h111ewAu012745@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: linux1394.org website updates
In-Reply-To: <1043957863.14162.147.camel@kino.dennedy.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 31 17:42:02 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

On 30 Jan, Dan Dennedy wrote:
> review the new information about Cardbus and the various modules and let
> me know about errors or important missing information.

sbp2.html

: After loading/compiling scsi support and loading the sbp2
: module, one must choose a high-level SCSI driver to work with
: the particular device: sd_mod (disk), st (tape), sr_mod
: (CD-ROM), and sg (generic/disc burner/scanner).

This is true, yet maybe misleading.
[Kernel compilation] Users have to remember to select high-level
SCSI drivers if they configure their own kernel from scratch.
Kernels provided by Linux distributors will already contain these
drivers (probably as loadable kernel modules).
[Usage] Todays (even yesterdays) Linux installations auto-load
the correct high-level drivers as soon as a respective device is
accessed.
(But how can this be said in one sentence? :)

The SBP-2 driver is supported only as a loadable kernel module.
(Is this still true?)

: Currently, the SBP-2 driver registers with the SCSI stack
: "before" detecting SBP-2 devices on the IEEE-1394 bus. This
: means that we miss the initial SCSI bus scan.

Shouldn't this read: Currently, the SBP-2 driver will catch any
attached SBP-2 devices during the initial scsi bus scan (when the
driver is first loaded).

: The easiest way to add/detect new SBP-2 devices is to run the
: shell script rescan-scsi-bus.sh.

After a SBP-2 was disconnected, run 'rescan-scsi-bus.sh -r' or
unload the sbp2 driver.

Suggestions for more word on the load parameters:

: sbp2_max_speed
:     Force max speed allowed. (2 = 400mb, 1 = 200mb, 0 = 100mb. default = 2)
      Reduce it to work around bad controllers, bad cables, etc.

: sbp2_serialize_io
:     Serialize all I/O coming down from the scsi drivers.
:     (0 = deserialized, 1 = serialized, default = 0)
      Turn on serialization for debugging, for some buggy SBP-2
      devices, or to work around problems in newer sbp2
      revisions.

(Is it really a bug in sbp2, e.g. that in 2.4.20? Or do the
packet pool optimizations in the newer revisions just reveal
latent bugs in IDE bridges that behaved perfectly well with
sbp2 in e.g. 2.4.19?)

: sbp2_max_sectors
:     Change max sectors per I/O supported (default = 255)
      The default value is safe for older SBP-2 bridges. Can be
      raised with most bridges for a little performance gain.

(At least I think so; is there actually a performance penalty
with the default value?)

: sbp2_exclusive_login
:    Set to zero if you'd like to allow multiple hosts the ability
:    to log in at the same time. Sbp2 device must support this,
:    and you must know what you're doing (default = 1) (e.g. insmod
:    sbp2 sbp2_serialize_io = 1)
(reordering and correction)
     (default = 1) Set to zero if you'd like to allow multiple hosts
     the ability to log in at the same time, i.e. modprobe sbp2
     sbp2_exclusive_login=0. Sbp2 device must support this, and you
     must know what you're doing. Useful for clustered storage systems.

(addition)
sbp2_force_inquiry_hack
     Force SCSI inquiry hack (default = 0)
     Try sbp2_force_inquiry_hack=1 if the sbp2 driver cannot
     login into a device. Give notice to linux1394-devel if you
     find a device that requires this.
     

video1394.html

: Kernels configured to use 1GB RAM or more cause video1394 to fail.
(from Damien Douxchamps)
Workaround: Boot with kernel parameter 'mem=896M', or disable
high memory support.


cardbus.html

Carbus -> CardBus (title and heading)

: You need [...]
:     *  and a patch for pcmcia-cs (download from below).

How far below? :)

For use with linux1394 rev 494...536 (e.g. kernel 2.4.19):
<a href="...">pcmcia-cs-3.1.33-ieee1394.diff.bz2</a>
For use with linux1394 rev 537+ (e.g. kernel 2.4.29):
<a href="...">pcmcia-cs-3.2.1_ieee1394-537.diff.bz2</a>

I would be interested to hear from notebook users with broken
CardBus kernel-support if kernel 2.4.20 is the definitive cure
and thus obsoletes 1394 drivers for pcmcia-cs.


Dan, thanks for the work on the website.
-- 
Stefan Richter
-=====-=--== --=- ----=
http://arcgraph.de/sr/




