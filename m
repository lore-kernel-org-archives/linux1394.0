From: <syzygy@pubnix.org>
Subject: sbp2/1394 problem on AXP (Alpha)
Message-ID: <Pine.GSO.4.05.10403162347590.10056-100000@emdub.pubnix.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 16 22:09:05 2004
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have an old Alpha (running 2.4.23 -- sorry its not the latest, it
takes eons to compile on a 100mhz alpha) which seems to have a terrible
time with an sbp2 drive on a generic ohci card.  It can read just fine,
but even copying a small (<10 meg) file seems to cause write errors, scsi
resets etc.

Mar 17 00:11:59 nile kernel: Test Unit Ready 00 00 00 00 00
Mar 17 00:11:59 nile kernel: Write (10) 00 07 e5 7d e0 00 00 f8 00
Mar 17 00:12:09 nile kernel: Test Unit Ready 00 00 00 00 00
<repeat a bunch>
Mar 17 00:12:34 nile last message repeated 2 times
Mar 17 00:12:34 nile kernel: scsi: device set offline - not ready or
command retry failed after bus reset: host 1 channel 0 id 0 lun 0
<repeat a bunch>
Mar 17 00:13:45 nile kernel: SCSI disk error : host 1 channel 0 id 0 lun 0
return code = 50000
Mar 17 00:13:45 nile kernel:  I/O error: dev 08:10, sector 132480480
Mar 17 00:13:45 nile kernel:  I/O error: dev 08:10, sector 132480488
Mar 17 00:13:45 nile kernel:  I/O error: dev 08:10, sector 132480728
<repeat a bunch, different sectors>

and then the drive would no longer be recognized by the kernel.
(attempting to access the scsi device would give me a no such device).
The firewire drives activity light would also be stuck on.  The only way I
found to get it responding again was a rmmod sbp2, firewire bus reset with
gscanbus, modprobe sbp2, rescan scsi bus.

This would ONLY happen if I tried to WRITE something to the drive.  I've
read about a Gig so far w/o any problems.

This drive has been used on an P3-1Ghz and it worked just fine.

I am suspecting that something is a miss in a variable size or byte
order...  but not knowing the code, nor really having experiance with
cross platform driver issues, I would be starting from scratch.
Hints tips, pointers...  or is my machine just deciding to go psycho.

If this has been answered I appoligize.  Searching for hits with the word
"alpha" in it really don't work that well.

Keith Baker	
Life is a sexually transmitted disease with 100% mortality. 




