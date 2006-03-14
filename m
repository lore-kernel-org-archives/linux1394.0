Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>
	<4416B19F.7040601@s5r6.in-berlin.de>
From: Mathieu Chouquet-Stringer <ml2news@free.fr>
In-Reply-To: <4416B19F.7040601@s5r6.in-berlin.de>
Message-ID: <m3irqhxjw1.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 14 05:00:11 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

stefanr@s5r6.in-berlin.de (Stefan Richter) writes:
> I wonder why we did not get any other report of this kind before, at
> least not for iPods. Could this be a regression with later Linux
> versions? Post 2.6.12 or post 2.6.13 perhaps? Would you be willing to
> test 2.6.12 for us?

That's doable as I just can't really remember how long ago it broke
down... I'll keep you posted.
 
> Adding a conditional sdev->fix_capacity = 1; to
> sbp2scsi_slave_configure() is certainly the way to go.

That's what I figured out...
 
> [...]
> This array should be the place to stick broken devices of any kind into.
> I already posted a patch which extends this array to cover all other
> known device bugs:
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=114065678722190
> You can get this patch and its prerequisites also here:
> http://me.in-berlin.de/~s5r6/linux1394/

Nice that's what I had in mind (especially the sbp2_breakage_list array): I
started working a patch that adds a SBP2_FIX_CAPACITY...

> That's impossible to answer safely without a very broad survey over
> broken and non-broken devices. The existing array only matches against
> firmware_revision & 0xffff00 which is a pretty good indicator for bridge
> chips. This is probably not how we want to detect the iPod.
> usb/storage/unusual_devs.h matches against a vendor ID for Apple and
> four different model IDs for USB iPod revisions. It appears from a
> comment in there that all USB equipped iPods are affected, but this is
> no conclusive evidence for the FireWire equipped iPod revisions.

Correct.
 
> To stay on the safe side we should perhaps match vendor_id and model_id
> first and see later if we have to add more model_ids. vendor_id alone is
> not enough since Apple sells other SBP-2 targets too, notably all
> Macintosh PCs and portables with FireWire port. These do not feature the
> READ_CAPACITY bug, or at least did older Linux releases not stumble over
> anything like this with Macs in target disk mode.

That would make sense I was just wondering how I would be able to match my
device by just using the firmware_revision... ;-)
 
> Of course that would require to expand sbp2's device matching routines.
> For the iPod problem, I suggest we fetch
> 	ud->vendor_id ? ud->vendor_id : ud->ne->vendor_id
> and ud->model_id. The list of broken devices should then perhaps be
> extended to an array of something like a
> struct sbp2_match_breakage {
> 	u32 vendor_id;
> 	u32 model_id;
> 	u32 firmware_revision;
> 	unsigned match_flags;
> 	unsigned workaround_flags;
> };

One question: what would you store and how would you use match_flags? The
same thing / same way the USB people use it?

> Will you be prepare a patch, preferrably against my above mentioned
> patch? Or just post your iPod's model_id and wait for me to put a patch
> together...

I'll patch my kernel with yours and I'll cook something up for you.

-- 
Mathieu Chouquet-Stringer



