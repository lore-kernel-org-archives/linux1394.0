From: dsw@cse.unsw.edu.au (Darren Williams)
Subject: Re: sbp2 problem with 2.6.4 kernel mounting ipod (VIA nehemiah) (workaround)
Message-ID: <20040330110927.GB9322@cse.unsw.EDU.AU>
References: <1080624667.24407.1.camel@piper.home.net>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="61jdw2sOBCFtR2d/"
Content-Disposition: inline
In-Reply-To: <1080624667.24407.1.camel@piper.home.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 30 03:10:03 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: IEEE 1394 <linux1394-devel@lists.sourceforge.net>

--61jdw2sOBCFtR2d/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi All

The attached is how an iPod can be safely removed from a 2.6.x kernel

Sorry Donald for the spam:(

Darren

On Tue, 30 Mar 2004, Donald Page wrote:

> Vincent Creusillet wrote:
> 
> >>Doesn't work for me on Mandrake 10 - I'm still left with the OK to
> >>disconnect screen and the big tick. dmesg gives the following:
> >>
> >>  
> >>
> >it happens to me too at times.. just reboot the ipod again, and you're 
> >good to go..
> 
> Not sure what you mean - I can disconnect and it will reboot back to
> play mode. But forcing a reboot while connected still returns me to the
> OK to disconnect screen.
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: IBM Linux Tutorials
> Free Linux tutorial presented by Daniel Robbins, President and CEO of
> GenToo technologies. Learn everything from fundamentals to system
> administration.http://ads.osdn.com/?ad_id=1470&alloc_id=3638&op=click
> _______________________________________________
> mailing list Linux1394-user@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-user
--------------------------------------------------
Darren Williams <dsw AT gelato.unsw.edu.au>
Gelato@UNSW <www.gelato.unsw.edu.au>
--------------------------------------------------

--61jdw2sOBCFtR2d/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="iPod-mount.txt"

iPod has been registered and mounted.
To deregister and unmount

[root@supernova darren]# umount /mnt/iPod/
[root@supernova darren]# echo 1 > /sys/bus/ieee1394/devices/fw-host0/000a270002589bdb/000a270002589bdb-0/ignore_driver
Mar 30 20:31:20 supernova kernel: ieee1394: sbp2: Logged out of SBP-2 device
Mar 30 20:31:20 supernova /sbin/hotplug: no runnable /etc/hotplug/scsi_device.agent is installed
Mar 30 20:31:20 supernova /sbin/hotplug: no runnable /etc/hotplug/block.agent is installed
Mar 30 20:31:20 supernova last message repeated 2 times
Mar 30 20:31:20 supernova /sbin/hotplug: no runnable /etc/hotplug/scsi.agent is installed
Mar 30 20:31:20 supernova /sbin/hotplug: no runnable /etc/hotplug/scsi_host.agent is installed

OK to remove tick is displayed.
Remove iPod from cradle

[root@supernova darren]# echo 0 > /sys/bus/ieee1394/devices/fw-host0/000a270002589bdb/000a270002589bdb-0/ignore_driver
Insert iPod back on cradle
Mar 30 20:32:11 supernova kernel: scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
Mar 30 20:32:11 supernova /sbin/hotplug: no runnable /etc/hotplug/scsi_host.agent is installed
Mar 30 20:32:12 supernova kernel: ieee1394: sbp2: Logged into SBP-2 device
Mar 30 20:32:12 supernova kernel: ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
Mar 30 20:32:12 supernova kernel:   Vendor: Apple     Model: iPod              Rev: 1.50
Mar 30 20:32:12 supernova kernel:   Type:   Direct-Access                      ANSI SCSI revision: 02
Mar 30 20:32:12 supernova kernel: SCSI device sda: 78126048 512-byte hdwr sectors (40001 MB)
Mar 30 20:32:12 supernova kernel: sda: test WP failed, assume Write Enabled
Mar 30 20:32:12 supernova /sbin/hotplug: no runnable /etc/hotplug/scsi.agent is installed
Mar 30 20:32:12 supernova kernel: sda: asking for cache data failed
Mar 30 20:32:12 supernova kernel: sda: assuming drive cache: write through
Mar 30 20:32:12 supernova /sbin/hotplug: no runnable /etc/hotplug/block.agent is installed
Mar 30 20:32:15 supernova kernel:  sda: sda1 sda2
Mar 30 20:32:15 supernova /sbin/hotplug: no runnable /etc/hotplug/block.agent is installed
Mar 30 20:32:15 supernova /sbin/hotplug: no runnable /etc/hotplug/block.agent is installed
Mar 30 20:32:15 supernova kernel: Attached scsi removable disk sda at scsi2, channel 0, id 0, lun 0
Mar 30 20:32:15 supernova /sbin/hotplug: no runnable /etc/hotplug/scsi_device.agent is installed

The iPod is mountable
[root@supernova darren]# mount /mnt/iPod/
[root@supernova darren]# ls /mnt/iPod/
Calendars  Contacts  iPod_Control  Notes  Recordings




--61jdw2sOBCFtR2d/--



