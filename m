Subject: [RFC] Broken SBP-2 devices
From: Mathieu Chouquet-Stringer <ml2news@free.fr>
In-Reply-To: <4415D9BE.8070400@s5r6.in-berlin.de>
Message-ID: <m33bhll3k9.fsf_-_@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 14 02:34:10 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org

        Hello,

As I'm looking at a broken SBP-2 device that incorrectly reports its
size (FWIW it's an ipod), I would like to create a patch ala
usb/storage/unusual_devs.h to flag this device and have a check in
sbp2scsi_slave_configure that does a sdev->fix_capacity = 1; if
necesarry (I looked at drivers/usb/storage/scsiglue.c to see where they
apply this tweak).

So I'm asking maintainers, what would be the best way knowing that this
list of broken devices is probably going to grow over time...

I notice at the beginning of sbp2.c, we have an array that contains a
list of devices that requires the inquiry hack. So the question is, should
I extend this array (sbp2_broken_inquiry_list), should I create a new one
in sbp2.c (with some defines in sbp2.h) or should I create in some external
.h file?

Last but not least, what should I be matching against? vendor_id, model_id
and version? (I'm a little bit confused with guids, specifiers,
vendor/model ids, ...)

Cheers,

-- 
Mathieu Chouquet-Stringer



