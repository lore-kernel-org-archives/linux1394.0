From: Hans Loehr <Hans.Loehr@informatik.stud.uni-erlangen.de>
Subject: problem with sbp2 (linux2.6, prolific pl3507)
Message-ID: <20040926174453.GA15946@fuckup.fhome.de>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="0qt3EE9wi45a2ZFX"
Content-Disposition: inline
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 26 10:54:24 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel list <linux1394-devel@lists.sourceforge.net>

--0qt3EE9wi45a2ZFX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi,
as I posted yesterday on the linux1394-user list, I'm experiencing
problems with sbp2 under various linux 2.6 kernels, when I'm trying to
use an external hd with my iBook (original mail attached).

Stefan suggested that I might try it with a 2.4 kernel and post my
results here, which I'm doing now: with linux 2.4.27 it seems to work
fine (thanks Stefan!).

I loaded ohci1394, then sbp2, then sd_mod and then I ran
rescan-scsi-bus.sh; here are the msgs I'm seeing:

  ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
  ohci1394_0: Unexpected PCI resource length of 1000!
  ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[40]  MMIO=[f5000000-f50007ff] 
          Max Packet=[2048]
  SCSI subsystem driver Revision: 1.00
  sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>
  scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
  blk: queue c894f594, I/O limit 4095Mb (mask 0xffffffff)
  ieee1394: sbp2: Logged into SBP-2 device
  scsi singledevice 0 0 0 0
  blk: queue c894fe94, I/O limit 4095Mb (mask 0xffffffff)
    Vendor: WDC WD12  Model: 00BB-00DWA0       Rev:
    Type:   Direct-Access                      ANSI SCSI revision: 06
  blk: queue c84860b4, I/O limit 4095Mb (mask 0xffffffff)
  Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
  SCSI device sda: 234441648 512-byte hdwr sectors (120034 MB)
   /dev/scsi/host0/bus0/target0/lun0: p1 p2 p3
  scsi singledevice 0 0 1 0
...

Then the partitions on the disk can then be mounted without any 
problems.
(my problems with 2.6 are described in the attached mail...)

cu!
-- 
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *
*  Hans Loehr   *  Hans.Loehr@informatik.stud.uni-erlangen.de   *
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *

--0qt3EE9wi45a2ZFX
Content-Type: message/rfc822
Content-Disposition: inline

X-From_: linux1394-user-admin@lists.sourceforge.net  Sat Sep 25 21:11:51 2004
Return-Path: <linux1394-user-admin@lists.sourceforge.net>
From: Hans Loehr <Hans.Loehr@informatik.stud.uni-erlangen.de>
To: linux1394-user@lists.sourceforge.net
Subject: problem with ext hd (prolific pl3507)
Message-Id: <20040925190545.GZ15946@fuckup.fhome.de>
Mime-Version: 1.0
User-Agent: Mutt/1.3.28i
X-Operating-System: Linux fuckup 2.4.24-sparc64 sparc64
X-Paranoia: just because you're paranoid doesn't mean they aren't out to get you
	See http://spamassassin.org/tag/ for more details.
	Report problems to http://sf.net/tracker/?func=add&group_id=1&atid=200001
	0.0 SF_CHICKENPOX_SLASH    BODY: Text interparsed with /
	0.0 SF_CHICKENPOX_MINUS    BODY: Text interparsed with -
	0.0 SF_CHICKENPOX_AT       BODY: Text interparsed with @
	0.0 SF_CHICKENPOX_APOSTROPHE BODY: Text interparsed with '
	0.0 SF_CHICKENPOX_PERIOD   BODY: Text interparsed with .
	0.0 SF_CHICKENPOX_UNDERSCORE BODY: Text interparsed with _
Sender: linux1394-user-admin@lists.sourceforge.net
Errors-To: linux1394-user-admin@lists.sourceforge.net
X-BeenThere: linux1394-user@lists.sourceforge.net
X-Mailman-Version: 2.0.9-sf.net
Precedence: bulk
List-Unsubscribe: <https://lists.sourceforge.net/lists/listinfo/linux1394-user>,
	<mailto:linux1394-user-request@lists.sourceforge.net?subject=unsubscribe>
List-Id: Linux IEEE 1394 user discussion list <linux1394-user.lists.sourceforge.net>
List-Post: <mailto:linux1394-user@lists.sourceforge.net>
List-Help: <mailto:linux1394-user-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux1394-user>,
	<mailto:linux1394-user-request@lists.sourceforge.net?subject=subscribe>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum=linux1394-user>
X-Original-Date: Sat, 25 Sep 2004 21:05:45 +0200
Date: Sat, 25 Sep 2004 21:05:45 +0200
X-Virus-Scanned: by amavisd-new-20030616 (RRZE) on max72.rrze.uni-erlangen.de
X-Spam-Score: 0.1 (/)
X-Spam-DCC: rrze-dcc:max6 1202; Body=1 Fuz1=1 Fuz2=1
X-Spam-Checker-Version: SpamAssassin 2.64-rrze_33 (2004-01-11) on max6.rrze.uni-erlangen.de
X-Spam-Status: No, hits=-0.0 required=5.0 tests=AWL,J_CHICKENPOX_34 autolearn=no
X-Spam-Relays-untrusted: [ ip=66.35.250.206 rdns=sc8-sf-list1.sourceforge.net helo= by=max72.rrze.uni-erlangen.de ident= ] [ ip=10.3.1.12 rdns=sc8-sf-mx2-b.sourceforge.net helo=sc8-sf-mx2.sourceforge.net by=sc8-sf-list1.sourceforge.net ident= ] [ ip=192.109.102.92 rdns=fuckup.fhome.de helo=fuckup.fhome.de by=sc8-sf-mx2.sourceforge.net ident=mail ]
X-Spam-RBL: 
X-Spam-Relays-trusted: [ ip=131.188.3.69 rdns=localhost helo= by=max72.rrze.uni-erlangen.de ident= ] [ ip=131.188.3.69 rdns=max72.rrze.uni-erlangen.de helo=max72.rrze.uni-erlangen.de by=localhost ident= ]
X-Spam-Eval: ham 
X-Spam-RRZE-Info: Diese Mail wurde einer automatischen Spam-Analyse unterzogen,
 siehe: http://www.rrze.uni-erlangen.de/dienste/e-mail/spam-analyse/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi,
I'm trying to use an external ieee1394 disk (with a prolific pl3507
chipset) with an Apple iBook with linux kernel 2.6.8.1 (hotplug 
enabled (I also tried it without hotplug - didn't work either)) 
and the latest ieee1394 driver from linux1394.org. 
Unfortunately, I'm not able to get it working :-(.
Here is what I'm experiencing:

the module ohci1394 complains a little:
  ohci1394: fw-host0: Unexpected PCI resource length of 1000!

but otherwise it seems to work...
  
  ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[40]  
      MMIO=[f5000000-f50007ff]  Max Packet=[2048]

after the initial ieee1394 bus reset, I see lots of the following:
  
  ohci1394: fw-host0: IntEvent: 00000020
  ohci1394: fw-host0: Got RSPkt interrupt status=0x00008451
  ohci1394: fw-host0: Single packet rcv'd
  ohci1394: fw-host0: Packet received from node 0 
      ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=44
  ohci1394: fw-host0: Inserting packet for node 0-00:1023, 
      tlabel=13, tcode=0x4, speed=2
  ohci1394: fw-host0: Waking transmit DMA ctx=0
  ohci1394: fw-host0: IntEvent: 00000001
  ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008012
  ohci1394: fw-host0: Packet sent to node 0 
      tcode=0x4 tLabel=0x0D ack=0x12 spd=0 data=0x00000000 ctx=0

... then I load sbp2 (I tried it with and without serialize_io=1):

  sbp2: $Rev$ Ben Collins <bcollins@debian.org>
  ieee1394: sbp2: Driver forced to serialize I/O (serialize_io = 1)
  scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices

so far, so good - but from now on (at least) it doesn't seem to work
correctly. I get many of these messages:

  Test Unit Ready 00 00 00 00 00 
  ieee1394: send packet 400: ffc0f500 ffc1ffff f0010024 0000000f
  ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=61,
      tcode=0x0, speed=2
  ohci1394: fw-host0: Waking transmit DMA ctx=0
  ohci1394: fw-host0: IntEvent: 00000001
  ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
  ohci1394: fw-host0: Packet sent to node 0 tcode=0x0 tLabel=0x3D 
      ack=0x11 spd=0 data=0x0F000000 ctx=0
  ieee1394: sbp2: reset requested
  ieee1394: sbp2: Generating sbp2 fetch agent reset
  ieee1394: send packet 400: ffc0f900 ffc1ffff f0010024 0000000f
  ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=62,
      tcode=0x0, speed=2
  ohci1394: fw-host0: Waking transmit DMA ctx=0
  ohci1394: fw-host0: IntEvent: 00000001
  ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
  ohci1394: fw-host0: Packet sent to node 0 tcode=0x0 tLabel=0x3E 
      ack=0x11 spd=0 data=0x0F000000 ctx=0
  ieee1394: send packet 400: ffc0fd10 ffc1ffff f0010028 00080000
  ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=63,
      tcode=0x1, speed=2
  ohci1394: fw-host0: Waking transmit DMA ctx=0
  ohci1394: fw-host0: IntEvent: 00000001
  ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
  ohci1394: fw-host0: Packet sent to node 0 tcode=0x1 tLabel=0x3F 
      ack=0x11 spd=0 dataLength=8 ctx=0
  ieee1394: sbp2: aborting sbp2 command
  
and finally, I get something like this:

  scsi: Device offlined - not ready after error recovery: 
      host 1 channel 0 id 0 lun 0
  SCSI error : <1 0 0 0> return code = 0x50000
  end_request: I/O error, dev sda, sector 0
  Buffer I/O error on device sda, logical block 0
  scsi1 (0:0): rejecting I/O to offline device
  Buffer I/O error on device sda, logical block 0
   unable to read partition table
  Attached scsi disk sda at scsi1, channel 0, id 0, lun 0

I tried loading modules, unplugging and plugging the disk and
running rescan-scsi-bus.sh in different orders - without any 
success :-(.
Any ideas, how I could investigate this issue further?

I have no idea what the problem might be - I'd appreciate any
suggestions!
(Does anyone know, what the SCSI error 0x50000 means?)

Thanks for your patience!
  Hans

-- 
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *
*  Hans Loehr   *  Hans.Loehr@informatik.stud.uni-erlangen.de   *
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *


-------------------------------------------------------
This SF.Net email is sponsored by: YOU BE THE JUDGE. Be one of 170
Project Admins to receive an Apple iPod Mini FREE for your judgement on
who ports your project to Linux PPC the best. Sponsored by IBM.
Deadline: Sept. 24. Go here: http://sf.net/ppc_contest.php
_______________________________________________
mailing list Linux1394-user@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-user

--0qt3EE9wi45a2ZFX--



