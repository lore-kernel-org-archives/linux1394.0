Message-ID: <20040617142820.40613.qmail@web20128.mail.yahoo.com>
From: Jayateerth Fouzdar <fjayateerth@yahoo.com>
Subject: Fwd: Re: IP over 1394b
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 17 07:29:30 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kberg@pobox.com
Cc: linux1394-devel@lists.sourceforge.net

Hi Steve,

Thanks for your valuable suggestion.
When i tried to recompile the linux 2.6.3 kernel with
new version of drivers  (Linux1394 SVN Repository,
Revision 1227 ), there were around 4to5 warnings while
building the modules..like
"In function 'hpsb_alloc_host' 
Warning implicit declaration of function
'bitmap_zero'"

Then when I tried to do modprobe raw1394 or eth1394 i
got following error:
WARNING: Error inseritng ieee1394, nknown symbol in
module or unknown parameters
FATAL :Error Inserting module raw1394/eth1394,
unknown Symbol in module or unknown parameter.

When I saw dmesg i could see lot of messages like..

ieee1394: Unknown symbol bitmap_zero
ieee1394: Unknown symbol pci_dma_sync_sg_for_device
ieee1394: Unknown symbol pci_dma_sync_sg_for_cpu
ohci1394: Unknown symbol hpsb_iso_wake
ohci1394: Unknown symbol hpsb_packet_received
ohci1394: Unknown symbol dma_prog_region_free
ohci1394: Unknown symbol hpsb_add_host
ohci1394: Unknown symbol dma_region_sync_for_device
ohci1394: Unknown symbol dma_prog_region_init
ohci1394: Unknown symbol dma_prog_region_alloc
ohci1394: Unknown symbol dma_region_offset_to_bus...

I folloed the following steps to recompile the driver:
1. replaced existing ieee1394 folder in
/usr/src/linux.xx/drivers/ with newly downloaded files
from trunk.tar.gz

2. rebuilt the modules from top of the kernel source
tree by using
---make dep
---make modules
---make modules_install

Are the Steps I followed OK?
Please let me know if iam going wrong anywhere in the
process of upgrading the drivers.

Thanking you in advance...

Jai




--- Steve Kinneberg <kberg@pobox.com> wrote:
> Subject: Re: IP over 1394b
> From: Steve Kinneberg <kberg@pobox.com>
> To: Jayateerth Fouzdar <fjayateerth@yahoo.com>
> CC: linux1394-devel@lists.sourceforge.net
> Date: Wed, 16 Jun 2004 08:43:33 -0700
> 
> Jai,
> There is a thread with the subject "Help required on
> IP over 1394"
> between Sreehari Babu and myself on the Linux1394
> Users list that covers
> this exact issue.
> 
> The summary is that eth1394 for kernels older than
> 2.6.4 is considered
> obsolete.  Either use a newer kernel or the latest
> code in the
> Subversion repository (linked from
> www.linux1394.org).  Significant
> changes were merged in around the 2.6.3-2.6.4 time
> frame for eth1394.
> 
> Also, there is a known problem with eth1394 and
> 1394b chipsets.  I don't
> have a 1394b card myself, so I'm waiting to hear
> back from Sreehari on a
> test hack I sent him.  If it works for him, I'll put
> a cleaned up
> variation in Subversion.
> 
> On Wed, 2004-06-16 at 07:40, Jayateerth Fouzdar
> wrote:
> > Hi,
> > Iam having problems with IP over 1394(eth1394).
> When I
> > installed the cards everything seems to work
> properly.
> > The OS has recognised the card. Even gscanbus
> works.
> > But when I try to connect two PCs both having
> > configuration given below,and try Ping, it is not
> > working, even socket programs are not working.
> ping
> > does not give any error (like destination not
> > reachable) and tries indefinatley. 
> > 
> > SYSTEM CONFIGURATION:
> > ---------------------
> > Linux Kernel: 2.6.3
> > IEEE1394 : IEEE1394b ohci PCI adapter card
> > System: intel P4 with 40GB harddisk
> > OS : Redhat Linux 9.0 kernel replaced with 2.6.3
> > Drivers: Comes along with kernel
> (ieee1394,ohci1394   
> > and eth1394)
> > 
> > If any one can help me to understand what is
> happening
> > i will be very greatful.
> > 
> > Does eth1394 support 1394b??
> > Thanks,
> > Jai
> > 
> > 
> > 		
> > __________________________________
> > Do you Yahoo!?
> > Yahoo! Mail - You care about security. So do we.
> > http://promotions.yahoo.com/new_mail
> > 
> > 
> >
>
-------------------------------------------------------
> > This SF.Net email is sponsored by The 2004
> JavaOne(SM) Conference
> > Learn from the experts at JavaOne(SM), Sun's
> Worldwide Java Developer
> > Conference, June 28 - July 1 at the Moscone Center
> in San Francisco, CA
> > REGISTER AND SAVE! http://java.sun.com/javaone/sf
> Priority Code NWMGYKND
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> >
>
https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> -- 
> Steve Kinneberg
> 
> 



	
		
__________________________________
Do you Yahoo!?
New and Improved Yahoo! Mail - 100MB free storage!
http://promotions.yahoo.com/new_mail 



