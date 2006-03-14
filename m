Message-ID: <4416B19F.7040601@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>
In-Reply-To: <m33bhll3k9.fsf_-_@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 14 04:07:02 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathieu Chouquet-Stringer <ml2news@free.fr>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

Mathieu Chouquet-Stringer wrote:
> As I'm looking at a broken SBP-2 device that incorrectly reports its
> size (FWIW it's an ipod),

I wonder why we did not get any other report of this kind before, at
least not for iPods. Could this be a regression with later Linux
versions? Post 2.6.12 or post 2.6.13 perhaps? Would you be willing to
test 2.6.12 for us?

> I would like to create a patch ala
> usb/storage/unusual_devs.h to flag this device and have a check in
> sbp2scsi_slave_configure that does a sdev->fix_capacity = 1; if
> necesarry (I looked at drivers/usb/storage/scsiglue.c to see where they
> apply this tweak).
> 
> So I'm asking maintainers, what would be the best way knowing that this
> list of broken devices is probably going to grow over time...

Adding a conditional sdev->fix_capacity = 1; to
sbp2scsi_slave_configure() is certainly the way to go.

BTW, the Linux SCSI people hoped to convince Linux distributors to
migrate the various SCSI device blacklists into userspace. It is
possible to fed blacklist flags into module parameters of scsi_mod and
its sysfs interface. However this approach has to shortcomings: It does
not allow for model-specific inquiry command workarounds (the
fix_capacity workaround is not affected by this problem), and nobody
else besides the Linux SCSI subsystem maintainers seemed interested in
moving those blacklists into userspace so far.

> I notice at the beginning of sbp2.c, we have an array that contains a
> list of devices that requires the inquiry hack. So the question is, should
> I extend this array (sbp2_broken_inquiry_list), should I create a new one
> in sbp2.c (with some defines in sbp2.h) or should I create in some external
> .h file?

This array should be the place to stick broken devices of any kind into.
I already posted a patch which extends this array to cover all other
known device bugs:
http://marc.theaimsgroup.com/?l=linux1394-devel&m=114065678722190
You can get this patch and its prerequisites also here:
http://me.in-berlin.de/~s5r6/linux1394/

> Last but not least, what should I be matching against? vendor_id, model_id
> and version? (I'm a little bit confused with guids, specifiers,
> vendor/model ids, ...)

That's impossible to answer safely without a very broad survey over
broken and non-broken devices. The existing array only matches against
firmware_revision & 0xffff00 which is a pretty good indicator for bridge
chips. This is probably not how we want to detect the iPod.
usb/storage/unusual_devs.h matches against a vendor ID for Apple and
four different model IDs for USB iPod revisions. It appears from a
comment in there that all USB equipped iPods are affected, but this is
no conclusive evidence for the FireWire equipped iPod revisions.

To stay on the safe side we should perhaps match vendor_id and model_id
first and see later if we have to add more model_ids. vendor_id alone is
not enough since Apple sells other SBP-2 targets too, notably all
Macintosh PCs and portables with FireWire port. These do not feature the
READ_CAPACITY bug, or at least did older Linux releases not stumble over
anything like this with Macs in target disk mode.

Of course that would require to expand sbp2's device matching routines.
For the iPod problem, I suggest we fetch
	ud->vendor_id ? ud->vendor_id : ud->ne->vendor_id
and ud->model_id. The list of broken devices should then perhaps be
extended to an array of something like a
struct sbp2_match_breakage {
	u32 vendor_id;
	u32 model_id;
	u32 firmware_revision;
	unsigned match_flags;
	unsigned workaround_flags;
};
Will you be prepare a patch, preferrably against my above mentioned
patch? Or just post your iPod's model_id and wait for me to put a patch
together...
-- 
Stefan Richter
-=====-=-==- --== -==-=
http://arcgraph.de/sr/



