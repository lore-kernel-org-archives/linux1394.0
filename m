From: Thorsten Lingk <TLingk@gmx.de>
Subject: Re: Fwd: Re: Firewire hard disk offlines unexpectedly
Date: Wed, 20 Apr 2011 00:53:42 +0200
References: <4DAD9B33.5030201@vdsvossk.de>
In-Reply-To: <4DAD9B33.5030201@vdsvossk.de>
MIME-Version: 1.0
Message-Id: <201104200053.43116.TLingk@gmx.de>
Content-Type: Text/Plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net


> (full quote for the mailinglist)
> 
> On Apr 19 Thorsten Lingk wrote:
> > Am 18.04.2011 16:30, schrieb Stefan Richter:
> > > On Apr 18 Thorsten Lingk wrote:
> > >> The following problem has been found on OpenSuse 11.4. It has been
> > >> originally posted on
> > >> https://bugzilla.novell.com/show_bug.cgi?id=682779
> > >> 
> > >> I have a Western Digital WDH1Q10000E MyBook Studio eSATA/USB/FireW
> > >> harddisk connected to my machine using the drive's IEEE 1394b port
> > >> and a IEEE1394b firewire adapter. The disk is of 1TB size and there
> > >> is one ext3 partition on it.
> > > 
> > > [...]
> > > 
> > >> I found some error messages in the kernel log, saying that the drive
> > > 
> > >> offlined:
> > > [...]
> > > 
> > >> I didn't see this behaviour on OpenSuse 11.0 so I'm rather sure that
> > >> this is not caused by a hardware defect.
> > > 
> > > What kernel do you have according to "uname -r", or better yet how is
> > > the kernel RPM called precisely?  Distrowatch.com says openSUSE is on
> > > kernel 2.6.37.1, but I would like to have a look into the kernel
> > > source RPM which corresponds to your installed kernel.
> > 
> > uname -r gives the following output:
> > 2.6.37.1-1.2-desktop
> 
> OK.  I only found a kernel-source-2.6.37.1-1.2.2.src.rpm as a source
> RPM that looks like matching your kernel.  From scrolling through the
> names of patches in this RPM, it looks like being the same as vanilla
> 2.6.37.1 as far as basic FireWire functionality is concerned.
> 
> > > 2.6.37 and 2.6.37.y are kernels though in which known problems of
> > > firewire-ohci/-core with some 1394b controllers which looked similar to
> > > your issue have been fixed.
> > > 
> > > What FireWire controller do you have according to "lspci -nn"?  Do you
> > > know the vendor and model designation of the controller?
> > 
> > 04:00.0 PCI bridge [0604]: Texas Instruments XIO2000(A)/XIO2200(A) PCI
> > Express-to-PCI Bridge [104c:8231] (rev 02) 05:02.0 FireWire (IEEE 1394)
> > [0c00]: Texas Instruments TSB82AA2 IEEE-1394b Link Layer Controller
> > [104c:8025] (rev 01)
> 
> IME all TSB82AA2 based cards are broken --- mostly because card vendors
> put outdated Texas Instruments 1394b PHY chips on them for no apparent
> reason.  Those outdated chips come with a list of some pretty severe
> errata that ultimately mean that they cannot be used reliably in 1394b
> "beta" mode.  Chip designations of these buggy phy chips are
> TSB81BA3...TSB81BA3C.
> 
> I have (had) four TSB82AA2 based cards; some had issues right from the
> start, one mostly worked for quite some time but gave out later.  These
> issues that I observed were independent of whether the older ohci1394 or
> the newer firewire-ohci was at the helm.  (I used two of the cards already
> long before the newer firewire drivers were submitted.)
> 
> Since you didn't observe problems before when you ran older kernels, your
> card is probably (still?) OK though, at least when used together with
> this WD MyDisk.  The TSB81BA3 bugs somewhat depend on what other phys are
> connected.

Well, I removed the firewire card from the PC and had a look at it. There are 
three chips of major importance on it:

XIO2000: A PCIe to PCI brigde chip
TSB82AA2: A fw800 ohci linklayer controler with PCI interface
TSB81BA3: fw800 physical layer chip

All chips seem to be by TI.

To verify your theory, I reinstalled the controller and booted OpenSuse 11.0 
and started the readout test and let it run for some minutes. I did not 
encounter any problem at all. Not even a single suspicious entry in the kernel 
log. I think this indicates, that the hardware itself is not broken/buggy. 
Otherwise, I would expect problems on Opensuse 11.0 as well.

One thing for completeness: My OpenSuse 11.0 installation is x86 architecture, 
while OpenSuse 11.4 is x86_64.

Are the TSB81BA3 bugs confirmed by TI? In the past I realized that firewire 
problems are often related to cables of minor quality and/or bad PCB layout 
that could often be found on cheap controllers. 

> 
> > > Could you test the following (as root):
> > > # echo 2 > /sys/module/firewire_ohci/parameters/debug
> > > Then plug in/ switch on the disk.
> > > # e2fsck -n /dev/sdh1
> > > This is a read-only check, to avoid further corruption. Or you could
> > > simply run "dd if=/dev/sdh of=/dev/null" or a similar massive read
> > > test.
> > > 
> > > Then post the resulting log here.
> > 
> > Apr 19 08:55:10 linux-lpy0 kernel: [  531.231321] firewire_ohci: 2
> > selfIDs, generation 3, local node ID ffc1 Apr 19 08:55:10 linux-lpy0
> > kernel: [  531.231326] firewire_ohci: selfID 0: 807fc466, phy 0 [-p-]
> > beta gc=63 -3W Li Apr 19 08:55:10 linux-lpy0 kernel: [  531.231329]
> > firewire_ohci: selfID 0: 817fcc74, phy 1 [-c-] beta gc=63 -3W Lc Apr 19
> > 08:55:10 linux-lpy0 kernel: [  531.231353] firewire_core: phy config:
> > card 1, new root=ffc1, gap_count=5 Apr 19 08:55:10 linux-lpy0 kernel: [ 
> > 531.231438] firewire_ohci: 2 selfIDs, generation 4, local node ID ffc1
> > Apr 19 08:55:10 linux-lpy0 kernel: [  531.231441] firewire_ohci: selfID
> > 0: 8045c464, phy 0 [-p-] beta gc=5 -3W L Apr 19 08:55:10 linux-lpy0
> > kernel: [  531.231444] firewire_ohci: selfID 0: 8145cc76, phy 1 [-c-]
> > beta gc=5 -3W Lci Apr 19 08:55:10 linux-lpy0 kernel: [  531.449534]
> > firewire_ohci: 2 selfIDs, generation 5, local node ID ffc1 Apr 19
> > 08:55:10 linux-lpy0 kernel: [  531.449537] firewire_ohci: selfID 0:
> > 807fc466, phy 0 [-p-] beta gc=63 -3W Li Apr 19 08:55:10 linux-lpy0
> > kernel: [  531.449540] firewire_ohci: selfID 0: 817fcc74, phy 1 [-c-]
> > beta gc=63 -3W Lc Apr 19 08:55:10 linux-lpy0 kernel: [  531.449556]
> > firewire_core: phy config: card 1, new root=ffc1, gap_count=5 Apr 19
> > 08:55:10 linux-lpy0 kernel: [  531.449603] firewire_ohci: 2 selfIDs,
> > generation 6, local node ID ffc1 Apr 19 08:55:10 linux-lpy0 kernel: [ 
> > 531.449606] firewire_ohci: selfID 0: 8045c464, phy 0 [-p-] beta gc=5 -3W
> > L Apr 19 08:55:10 linux-lpy0 kernel: [  531.449608] firewire_ohci:
> > selfID 0: 8145cc76, phy 1 [-c-] beta gc=5 -3W Lci Apr 19 08:55:10
> > linux-lpy0 kernel: [  531.798610] scsi12 : SBP-2 IEEE-1394 Apr 19
> > 08:55:10 linux-lpy0 kernel: [  531.804501] scsi13 : SBP-2 IEEE-1394 Apr
> > 19 08:55:10 linux-lpy0 kernel: [  531.804604] firewire_core: created
> > device fw3: GUID xxxxxxxxxxxxxxxx, S800 Apr 19 08:55:11 linux-lpy0
> > kernel: [  532.671075] firewire_sbp2: fw3.0: logged in to LUN 0000 (0
> > retries) Apr 19 08:55:11 linux-lpy0 kernel: [  532.688127] scsi
> > 12:0:0:0: Direct-Access     WD       My Book          1028 PQ: 0 ANSI: 4
> > Apr 19 08:55:11 linux-lpy0 kernel: [  532.688363] sd 12:0:0:0: Attached
> > scsi generic sg9 type 0 Apr 19 08:55:11 linux-lpy0 kernel: [ 
> > 532.695315] sd 12:0:0:0: [sdh] 1953525168 512-byte logical blocks: (1.00
> > TB/931 GiB) Apr 19 08:55:11 linux-lpy0 kernel: [  532.699636] sd
> > 12:0:0:0: [sdh] Write Protect is off Apr 19 08:55:11 linux-lpy0 kernel:
> > [  532.699642] sd 12:0:0:0: [sdh] Mode Sense: 10 00 00 00 Apr 19
> > 08:55:11 linux-lpy0 kernel: [  532.701963] sd 12:0:0:0: [sdh] Cache data
> > unavailable Apr 19 08:55:11 linux-lpy0 kernel: [  532.701968] sd
> > 12:0:0:0: [sdh] Assuming drive cache: write through Apr 19 08:55:11
> > linux-lpy0 kernel: [  532.713084] sd 12:0:0:0: [sdh] Cache data
> > unavailable Apr 19 08:55:11 linux-lpy0 kernel: [  532.713088] sd
> > 12:0:0:0: [sdh] Assuming drive cache: write through Apr 19 08:55:11
> > linux-lpy0 kernel: [  532.729670]  sdh: sdh1
> > Apr 19 08:55:11 linux-lpy0 kernel: [  532.762447] sd 12:0:0:0: [sdh]
> > Cache data unavailable Apr 19 08:55:11 linux-lpy0 kernel: [  532.762452]
> > sd 12:0:0:0: [sdh] Assuming drive cache: write through Apr 19 08:55:11
> > linux-lpy0 kernel: [  532.762455] sd 12:0:0:0: [sdh] Attached SCSI disk
> > Apr 19 08:55:14 linux-lpy0 kernel: [  535.157930] firewire_sbp2: fw3.1:
> > logged in to LUN 0001 (0 retries) Apr 19 08:55:14 linux-lpy0 kernel: [ 
> > 535.296751] scsi 13:0:0:1: Enclosure         WD       My Book Device    
> >    PQ: 0 ANSI: 4 Apr 19 08:55:14 linux-lpy0 kernel: [  535.296952] scsi
> > 13:0:0:1: Attached scsi generic sg10 type 13 Apr 19 08:55:14 linux-lpy0
> > kernel: [  535.304487] ses 13:0:0:1: Attached Enclosure device Apr 19
> > 08:57:11 linux-lpy0 su: (to root) thorsten on /dev/pts/0
> > Apr 19 08:57:20 linux-lpy0 kernel: [  661.728080] firewire_sbp2: fw3.0:
> > sbp2_scsi_abort Apr 19 08:57:20 linux-lpy0 kernel: [  661.756427] sd
> > 12:0:0:0: Device offlined - not ready after error recovery Apr 19
> > 08:57:20 linux-lpy0 kernel: [  661.756440] sd 12:0:0:0: [sdh] Unhandled
> > error code Apr 19 08:57:20 linux-lpy0 kernel: [  661.756443] sd
> > 12:0:0:0: [sdh] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK Apr
> > 19 08:57:20 linux-lpy0 kernel: [  661.756446] sd 12:0:0:0: [sdh] CDB:
> > Read(10): 28 00 00 2e 84 e0 00 01 00 00 Apr 19 08:57:20 linux-lpy0
> > kernel: [  661.756454] end_request: I/O error, dev sdh, sector 3048672
> 
> Hmm.  It is still not conclusive what happens here.  firewire-sbp2
> obviously did not receive SCSI transaction completion status before the
> deadline that the kernel's SCSI subsystem set.
> 
> Perhaps there was a bus reset which was not followed up by a "self ID
> complete" event.  (That event is necessary to resume operation after bus
> reset, and it would have been logged by firewire-ohci's debug=2 option.)
> 
> Or there is something wrong with the asynchronous request reception DMA
> between TSB82AA2 and firewire-ohci.
> 
> Or the FireWire firmware on the MyBook locked up and just did not send
> status. --- Such a lockup would not not be linked to the switch from older
> ieee1394 drivers to newer firewire drivers BTW but could rather be caused
> by a component in the newer distro (e.g. a hal or udev helper) sending some
> new unexpected requests to the firmware.
> 
> > Apr 19 08:57:20 linux-lpy0 kernel: [  661.756458] Buffer I/O error on
> > device sdh, logical block 381084 Apr 19 08:57:20 linux-lpy0 kernel: [ 
> > 661.756488] Buffer I/O error on device sdh, logical block 381085 Apr 19
> > 08:57:20 linux-lpy0 kernel: [  661.756491] Buffer I/O error on device
> > sdh, logical block 381086 Apr 19 08:57:20 linux-lpy0 kernel: [ 
> > 661.756493] Buffer I/O error on device sdh, logical block 381087 Apr 19
> > 08:57:20 linux-lpy0 kernel: [  661.756496] Buffer I/O error on device
> > sdh, logical block 381088 Apr 19 08:57:20 linux-lpy0 kernel: [ 
> > 661.756498] Buffer I/O error on device sdh, logical block 381089 Apr 19
> > 08:57:20 linux-lpy0 kernel: [  661.756501] Buffer I/O error on device
> > sdh, logical block 381090 Apr 19 08:57:20 linux-lpy0 kernel: [ 
> > 661.756503] Buffer I/O error on device sdh, logical block 381091 Apr 19
> > 08:57:20 linux-lpy0 kernel: [  661.756506] Buffer I/O error on device
> > sdh, logical block 381092 Apr 19 08:57:20 linux-lpy0 kernel: [ 
> > 661.756526] sd 12:0:0:0: rejecting I/O to offline device Apr 19 08:57:20
> > linux-lpy0 kernel: [  661.756536] sd 12:0:0:0: rejecting I/O to offline
> > device Apr 19 08:57:20 linux-lpy0 kernel: [  661.756547] sd 12:0:0:0:
> > [sdh] Unhandled error code Apr 19 08:57:20 linux-lpy0 kernel: [ 
> > 661.756549] sd 12:0:0:0: [sdh] Result: hostbyte=DID_NO_CONNECT
> > driverbyte=DRIVER_OK Apr 19 08:57:20 linux-lpy0 kernel: [  661.756552]
> > sd 12:0:0:0: [sdh] CDB: Read(10): 28 00 00 2e 85 e0 00 01 00 00 Apr 19
> > 08:57:20 linux-lpy0 kernel: [  661.756558] end_request: I/O error, dev
> > sdh, sector 3048928
> > 
> > > Also please try whether the disk still operates stable over USB 2 or
> > > eSATA, whatever you have available.
> > 
> > I tried to read out the disk using USB2 but since this is a very time
> > consuming task, I manually stopped it after about 10 minutes. Until then
> > this ran flawlessly. The same procedure stopped after a few seconds when
> > run with firewire.
> 
> OK.
> 
> Could you run another test with even more debug logging:
> 
> # modprobe -r firewire-ohci
> # modprobe firewire-ohci debug=15
> 
> Then plug in/ switch on the disk and perform a read test.  Expect lots and
> lots of messages in the kernel log until failure.  If the log becomes
> larger than about 100 kB, upload it to the Novell bugzilla and post a link
> here; otherwise just post it as plain-text attachment to the mailinglist.
> Thanks,

I have uploaded the log to

https://bugzilla.novell.com/attachment.cgi?id=425755

(The file is about 10Mb, so I zipped it.)





