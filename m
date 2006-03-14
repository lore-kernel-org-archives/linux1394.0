Message-ID: <4416E41B.4010909@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain> <4416B19F.7040601@s5r6.in-berlin.de>
In-Reply-To: <4416B19F.7040601@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 14 07:46:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathieu Chouquet-Stringer <ml2news@free.fr>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

I wrote:
> Mathieu Chouquet-Stringer wrote:
>>I would like to create a patch ala
>>usb/storage/unusual_devs.h to flag this device and have a check in
>>sbp2scsi_slave_configure that does a sdev->fix_capacity = 1; if
>>necesarry (I looked at drivers/usb/storage/scsiglue.c to see where they
>>apply this tweak).

> Adding a conditional sdev->fix_capacity = 1; to
> sbp2scsi_slave_configure() is certainly the way to go.
> 
> BTW, the Linux SCSI people hoped to convince Linux distributors to
> migrate the various SCSI device blacklists into userspace.

PS: Another theoretical option would be 
drivers/scsi/scsi_devinfo.c::scsi_static_device_list[]. However the 
revision string therein is ignored, therefore it would be unusable if a 
broken and a non-broken device have the same vendor and model string.

The scsi_static_device_list[] is not suitable for most other known 
broken SBP-2 devices anyway. The list relies on inquiry data, therefore 
it is usually not possible to detect bridge chip types with it, nor is 
it possible to work around inquiry related device bugs.
-- 
Stefan Richter
-=====-=-==- --== -===-
http://arcgraph.de/sr/



