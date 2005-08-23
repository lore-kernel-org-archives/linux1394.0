From: Dan Maas <dmaas@maasdigital.com>
Subject: the dreaded sbp2 abort message / file corruption
Message-ID: <20050823161247.A22493@server.foo>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 23 13:14:16 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi guys - It's been a while...

I have been happily using the sbp2 driver for quite some time
now. However, on a recently-built dual Opteron system with kernel
2.6.12.3 (SMP/64-bit), I've been seeing "sbp2 aborting command" errors
of the following form:

Aug 22 01:17:18 render005 kernel: ieee1394: sbp2: aborting sbp2 command
Aug 22 01:17:18 render005 kernel: scsi4 : destination target 0, lun 0
Aug 22 01:17:18 render005 kernel:         command: cdb[0]=0x2a: 2a 00 1a 84 14 45 00 00 80 00

The worst part is, these errors seem to be associated with silent file
data corruption! In dumping about 200GB of data to a FAT-formatted
Western Digital FireWire drive, maybe 5-10MB of the data gets
corrupted. This is a "showstopper" for my situation... I can't think
of a way to verify the disk contents that doesn't involve a complete,
uncached readback of all the data - which would be far too slow for my
application. (it's already taking many hours to write the data, and
doubling that time would be unacceptable).

At the moment I have fallen back to kernel 2.4.28-pre3 on an older
Pentium 4 system, which seems not to cause corruption.

Do you have any suggestions for how to start debugging this problem?

The fact that the corruption is silent is much more worrying than its
mere presence. I could pretty easily have my application re-write the
affected data IF it could be notified of any errors by the write() or
sync() system calls. However, it seems that the corruption occurs
during lazy flushing of dirty filesystem buffers long AFTER my
application has exited, so there is no way to pick up the error, other
than checking the kernel log for "sbp2 abort" messages.

(Judging from various mailing lists it sounds like there is some, er,
turmoil in the SCSI<->SBP2 interaction in kernel 2.6. Should I just
wait until that is fixed?)

Regards,
Dan



