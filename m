Subject: RE: sbp2 on Linux
From: Graeme Wilford <G.Wilford@eim.surrey.ac.uk>
In-Reply-To: <OLEAJILPACPICKCLJJHCOEKGDIAA.jamesg@uroam.com>
References: <OLEAJILPACPICKCLJJHCOEKGDIAA.jamesg@uroam.com>
Message-Id: <1061389023.8391.55.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 21 22:21:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jamesg@uroam.com, bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

James, Ben, firewire developers,

I've been testing all new ieee1394 code as it comes out and still only
get ~9Mb/s from hdparm and about 6-7Mb through an ext3 filesystem. I
also now have a new problem - sbp2 command aborts.

[Under XP, I get 19-26Mb/s through an NTFS filesystem with built-in
firewire drivers (unless I warm-boot from linux - see message below for
details). I also have access to a MacOS X 10.2 box under which the
bridge/disk works fine with built-in drivers, although I don't have any
throughput figures.]

Now some new info -

Aug 17 10:56:46 localhost kernel: Linux version 2.4.22-rc2-dis7 (root@localhost.localdomain) (gcc version 3.2.2 20030222 (Red Hat Linux 3.2.2-5)) #2 Fri Aug 15 22:29:43 BST 2003
Aug 17 10:56:49 localhost kernel: ohci1394: $Rev: 1010 $ Ben Collins <bcollins@debian.org>
Aug 17 10:56:49 localhost kernel: ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[11]  MMIO=[faffd800-faffdfff]  Max Packet=[2048]
Aug 17 10:58:53 localhost kernel: sbp2: $Rev: 1010 $ Ben Collins <bcollins@debian.org>
Aug 17 10:58:53 localhost kernel: scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
Aug 17 10:58:53 localhost kernel: ieee1394: sbp2: Logged into SBP-2 device
Aug 17 10:58:53 localhost kernel: ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
Aug 17 11:19:37 localhost kernel: ieee1394: sbp2: aborting sbp2 command
Aug 17 11:19:37 localhost kernel: Write (10) 00 00 00 dd 47 00 00 f8 00
Aug 17 12:11:06 localhost kernel: ieee1394: sbp2: aborting sbp2 command
Aug 17 12:11:06 localhost kernel: Write (10) 00 00 00 f3 d7 00 00 08 00
Aug 17 12:11:56 localhost kernel: ieee1394: sbp2: aborting sbp2 command
Aug 17 12:11:56 localhost kernel: Write (10) 00 00 00 f8 87 00 00 08 00
Aug 17 12:12:29 localhost kernel: ieee1394: sbp2: aborting sbp2 command
Aug 17 12:12:29 localhost kernel: Write (10) 00 00 00 f9 47 00 00 08 00
Aug 17 12:13:00 localhost kernel: ieee1394: sbp2: aborting sbp2 command
Aug 17 12:13:00 localhost kernel: Write (10) 00 00 00 f9 97 00 00 08 00
Aug 17 18:25:55 localhost kernel: ieee1394: sbp2: aborting sbp2 command
Aug 17 18:25:55 localhost kernel: Read (10) 00 00 71 c0 9f 00 00 28 00
Aug 17 18:27:30 localhost kernel: ieee1394: sbp2: aborting sbp2 command
Aug 17 18:27:30 localhost kernel: Read (10) 00 03 0a f1 97 00 00 28 00
Aug 17 18:27:40 localhost kernel: ieee1394: sbp2: aborting sbp2 command
Aug 17 18:27:40 localhost kernel: Test Unit Ready 00 00 00 00 00
Aug 17 18:27:40 localhost kernel: ieee1394: sbp2: reset requested
Aug 17 18:27:40 localhost kernel: ieee1394: sbp2: Generating sbp2 fetch agent reset

I've been seeing sbp2 command aborts (both read and write) with > 2.4.20
kernels for some time now and checked/replaced all internal and external
connectors/cables with no improvement. Then I tried booting a RedHat
2.4.20 kernel and the aborts vanished completely.

The most recent kernel which exhibits this problem is 2.4.22-rc2 which
contained the latest ieee1394 2.4 CVS branch when I checked. The old
'working' kernel contained rev 707 of the sbp2 code and rev 693 of the
ohci1394 code. To check if it was kernel rather than driver related, I
ported all of the older iee1394 code into the 2.4.22-rc2 tree. This also
worked without giving me aborted sbp2 commands:

Aug 17 22:42:32 localhost kernel: Linux version 2.4.22-rc2-dis7 (root@localhost.localdomain) (gcc version 3.2.2 20030222 (Red Hat Linux 3.2.2-5)) #5 Sun Aug 17 20:19:14 BST 2003
Aug 17 22:42:35 localhost kernel: ohci1394: $Rev: 693 $ Ben Collins <bcollins@debian.org>
Aug 17 22:42:35 localhost kernel: ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[11]  MMIO=[faffd800-faffdfff]  Max Packet=[2048]
Aug 17 22:42:35 localhost kernel: ieee1394: SelfID completion called outside of bus reset!
Aug 17 22:45:36 localhost kernel: ieee1394: sbp2: Logged into SBP-2 device
Aug 17 22:45:36 localhost kernel: ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [2048]
Aug 17 22:45:36 localhost kernel: scsi0 : IEEE-1394 SBP-2 protocol driver (host: ohci1394)
Aug 17 22:45:36 localhost kernel: $Rev: 707 $ James Goodwin <jamesg@filanet.com>
Aug 17 22:45:36 localhost kernel: SBP-2 module load options:
Aug 17 22:45:36 localhost kernel: - Max speed supported: S400
Aug 17 22:45:36 localhost kernel: - Max sectors per I/O supported: 1024
Aug 17 22:45:36 localhost kernel: - Max outstanding commands supported: 64
Aug 17 22:45:36 localhost kernel: - Max outstanding commands per lun supported: 1
Aug 17 22:45:36 localhost kernel: - Serialized I/O (debug): no
Aug 17 22:45:36 localhost kernel: - Exclusive login: yes
Aug 17 22:45:36 localhost kernel:   Vendor: IC35L060  Model: AVER07-0          Rev: 0.01
Aug 17 22:45:36 localhost kernel:   Type:   Direct-Access                      ANSI SCSI revision: 02
Aug 17 22:45:36 localhost kernel: Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
Aug 17 22:45:36 localhost kernel: SCSI device sda: 120103200 512-byte hdwr sectors (61493 MB)
Aug 17 22:45:36 localhost kernel:  sda: sda1

I still have poor throughput (as I have always had with all linux
drivers) but I also get stalls and aborted commands with anything above
the 693/707 combo above.

Any ideas?

Thanks in advance,
Wilf.

On Wed, 2003-05-14 at 18:32, James Goodwin wrote:
> Hi Graeme,
> 
> You might want to send this to the linux1394-dev reflector for additional
> ideas (http://sourceforge.net/mail/?group_id=2252).
> 
> I can only think of two possibilities here:
> 
> - 1394 gap count optimization: Gap count optimization is something the bus
> manager is supposed to do based on the 1394 topology in order to increase
> async performance. Windows XP does this, but the Linux 1394 drivers do not
> yet currently do this optimization. In some cases, I've seen a performance
> difference of 20 or 30%. You're difference is high for this, but maybe
> because of this sbp2 chipset. I'm not sure if anyone's working on adding gap
> count optimization to the linux1394 drivers, but it would be well worth
> while adding.
> 
> - Some sort of proprietary setup: I can't think of anything related to the
> sbp2 standard, but perhaps there are some proprietary commands/settings
> necessary for this particular sbp2 chipset? I wouldn't expect the built-in
> Windows XP drivers to do anything proprietary, however. Did you have to
> install any software on XP for this box, or just using the built-in drivers?
> 
> It also might be worth turning on some debug output (near the top of
> sbp2.c), or dumping the 1394 proc files, to make sure we've determined the
> proper max speed and max packet size from the drive. If for some reason the
> drive reports incorrect speed/packet size settings, this can result in a
> very big performance decrease.
> 
> Well, just some ideas.
> 
> Cheers,
> --James
> 
> > -----Original Message-----
> > From: Graeme Wilford [mailto:G.Wilford@eim.surrey.ac.uk]
> > Sent: Tuesday, May 13, 2003 3:16 AM
> > To: jamesg@filanet.com
> > Subject: sbp2 on Linux
> >
> >
> > James,
> >
> > I've recently obtained a firewire enclosure containing an ieee1394-ATAPI
> > bridge based on the GL711FW chipset.
> >
> > http://www.genesyslogic.com/GL711.htm
> >
> > Thanks to your great work, this is supported by the ieee1394 drivers in
> > the RedHat 2.4.20-9 kernel. However I noticed a speed problem...
> >
> > With various HDD - latest gen 40, 60 and 160Gb drives, I only get
> > ~10Mb/s out of the disk. This is with phys_dma and it doesn't really
> > change if I crank up the sectors per I/O or commands per lun. Sometimes
> > when I power up the drive I consistently get 9.5Mb/s, other times I
> > consistently get 11Mb/s with the same settings.
> >
> > Using the same hardware -
> >
> > http://www.ee.surrey.ac.uk/Personal/G.Wilford/Inspiron8500/
> >
> > Win XP achieves 19Mb/s writes and 26Mb/s reads through an NTFS
> > filesystem on the disk.
> >
> > However (and this is the interesting bit!), if I warm-boot XP after
> > using the disk with Linux, it only gets 7Mb/s read and 9Mb/s write which
> > is equivalent to the linux speeds. If I then power-cycle the bridge/disk
> > enclosure under XP, the speed returns to the 19-26Mb/s.
> >
> > I don't see the same behaviour in reverse, ie. booting XP and then Linux
> > does not get me fast throughput under Linux.
> >
> > The bridge supports all of the PIO, DMA and UDMA modes to ATA100 and is
> > also ATAPI-6 compliant.
> >
> > Could it be that the bridge needs some kind of prod (which XP is
> > providing) to negotiate a decent transfer mode with the disk or could
> > the ieee1394 chipset be running below S400?
> >
> > Do you have an ideas or could you help me to debug this?
> > Any efforts appreciated.
> >
> > Cheers,
> > Wilf.
> > --
> > Graeme Wilford <G.Wilford@eim.surrey.ac.uk>
-- 
Graeme Wilford <G.Wilford@eim.surrey.ac.uk>




