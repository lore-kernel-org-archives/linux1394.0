Message-ID: <20040316155252.89728.qmail@web40403.mail.yahoo.com>
From: Todd <to_dd@yahoo.com>
Subject: Re: troubles moving ieee1394 from PC to embedded platform
In-Reply-To: <20040316130210.GM7711@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 16 07:53:56 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Ben,

Thanks for your reply to my post.  I have tried your
advice and used the /branches/linux-2.4/tarball on the
PPC.  The process resulted in a few unresolved symbols
for the ieee1394 driver.  Is there an additional step
I need to take to have an error-free update ??

best regards,
Todd

bash-2.05# depmod -a
depmod: *** Unresolved symbols in
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o

bash-2.05# modprobe video1394
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o:
unresolved symbol list_move_tail
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o:
unresolved symbol BUG_ON
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o:
unresolved symbol vmalloc_to_page
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o:
insmod
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o
failed
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o:
insmod video1394 failed
bash-2.05#


I included the steps I took below:

downloaded tarball from
http://www.linux1394.org/viewcvs/ieee1394/branches/linux-2.4/
deleted all files from
/opt/timesys/linux/4.0/gesppc2/src/2.4.18-timesys-4.0/kernel/drivers/ieee1394
copied branches/linux-2.4/ files to ../iee1394
# make mrproper
# cp config.1394 .config
# make menuconfig
   <M> IEEE 1394 (FireWire) support (EXPERIMENTAL)
   --- Device Drivers
   ---   Texas Instruments PCILynx requires I2C
bit-banging
   <M>   OHCI-1394 support
   --- Protocol Drivers
   <M>   OHCI-1394 Video support
   < >   Ethernet over 1394
   <M>   OHCI-DV I/O support
   <M>   Raw IEEE1394 I/O support
   <M>   IEC61883-1 Plug support
   <M>     IEC61883-6 (Audio transmission) support
   [*] Excessive debugging output
   [ ] OUI Database built-in (NEW)
# make dep
# make clean
# make pImage
# make modules
# make modules_install

=============================

copy the modules generated to the rootfilesystem
directory mounted via NFS on the target:
cp /lib/modules/2.4.18-timesys-4.0.452 
/opt/timesys/linux/4.0/gesppc2/rfs/lib/modules/2.4.18-timesys-4.0.452

on target:
Linux rivoletto 2.4.18-timesys-4.0.452 #1 Tue Mar 16
09:55:38 EST 2004 ppc unknn
bash-2.05# depmod -a
depmod: *** Unresolved symbols in
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o

bash-2.05# modprobe video1394
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o:
unresolved symbol list_move_tail
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o:
unresolved symbol BUG_ON
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o:
unresolved symbol vmalloc_to_page
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o:
insmod
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o
failed
/lib/modules/2.4.18-timesys-4.0.452/kernel/drivers/ieee1394/ieee1394.o:
insmod video1394 failed
bash-2.05#


--- Ben Collins <bcollins@debian.org> wrote:
> > board, running Timesys (2.4.18-14), but am having
> 
> Why not take the same drivers/ieee1394 subdir and
> use it on both? Or,
> use the latest branches/linux-2.4 code on the PPC.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> WatchGuard - http://www.watchguard.com/
> 
> 
>
-------------------------------------------------------
> This SF.Net email is sponsored by: IBM Linux
> Tutorials
> Free Linux tutorial presented by Daniel Robbins,
> President and CEO of
> GenToo technologies. Learn everything from
> fundamentals to system
>
administration.http://ads.osdn.com/?ad_id=1470&alloc_id=3638&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
>
https://lists.sourceforge.net/lists/listinfo/linux1394-devel


__________________________________
Do you Yahoo!?
Yahoo! Mail - More reliable, more storage, less spam
http://mail.yahoo.com



