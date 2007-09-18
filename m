Message-ID: <46F01BB8.5030500@s5r6.in-berlin.de>
Date: Tue, 18 Sep 2007 20:40:56 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: fs_initcall_sync in PCI drivers? (was Re: Fixed problems running
	the OHCI 1394 code on Toshiba notebook)
References: <46EFED66.8000802@freenet.de> <1190127660.6712.106.camel@cunning>
In-Reply-To: <1190127660.6712.106.camel@cunning>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <ben.collins@ubuntu.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, Andi Kleen <ak@suse.de>, Frank <fgn123@freenet.de>

Ben Collins wrote:
> Thanks for the report. CC'ing linux1394-devel to get more comments on
> this.

(Adding also Cc: Andi and LKML.)

> On Tue, 2007-09-18 at 15:23 +0000, Frank wrote:
>>   
>>  Dear Mr. Collins,
>>
>>  I'm running Linux on a Toshiba Satellite 5100-503 notebook with a 
>>  Texas Instruments TSB43AB22/A FireWire-Controller.
>>
>>  Running the OHCI1394-driver to connect my WD-Harddrive with the code built
>>  into the kernel didn't work for me though building the 1394-code as a module worked
>>  perfectly.
>>
>>  I found two error messages in my kernel-log:
>>  a) PCI: Device 0000:02:07.0 not available because of resource collisions
>>  b) ohci1394: Failed to enable OHCI hardware.
>>
>> ( 0000:02:07.0 is the TI 1394-Controller )
>>
>> I figured out that the OHCI-driver's init-function ohci1394_init() in ohci1394.c is 
>> the problem because the driver is called BEFORE the pci-system has allocated the
>> IOMEM-resources for the 1394-controller. Changing fs_initcall(ohci1394_init)
>> to fs_initcall_sync(ohci1394_init) fixed the problem.
>>
>> My understanding of the fs_initcall_sync - function is not yet complete but I do
>> know that the ohci1394_init-function must not be called before the 1394-controller
>> has been assigned it's resources / the pci-system has been completely initialized 
>> and it look's like syncing the fs_initcall pretty much does it.
>>
>> Your's, Frank.

We changed ohci1394's initialization in Linux 2.6.19(-rc1) from a normal
module_init (i.e. device_initcall if statically linked) to an
fs_initcall in order to facilitate remote debugging via FireWire:

http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=8df4083c5291b3647e0381d3c69ab2196f5dd3b7

I vote for reverting that change entirely, unless somebody can assure
that fs_initcall_sync is really safe for PCI drivers.
-- 
Stefan Richter
-=====-=-=== =--= =--=-
http://arcgraph.de/sr/



