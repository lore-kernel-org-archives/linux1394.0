From: Bill Fink <billfink@mindspring.com>
Subject: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-Id: <20030517220248.4c40f965.billfink@mindspring.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 17 19:03:10 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux IEEE1394 Developers <linux1394-devel@lists.sourceforge.net>

I decided to try out the latest 2.4 ieee1394 code, so pulled down
a tarball today of branches/linux-2.4 and built it, and then discovered
that xine no longer works with the new dv1394 driver for viewing
"live" DV streams.  I used to be able to do this by:

	xine -p /dev/ieee1394/dv/host0/NTSC/in#demux:rawdv

But with the new dv1394 driver xine doen't get any input.

I also tried:

	cat /dev/ieee1394/dv/host0/NTSC/in > foo.dv

This produced no output.  Doing an strace on the cat gives:

open("/dev/ieee1394/dv/host0/NTSC/in", O_RDONLY|O_LARGEFILE) = 3
fstat64(3, {st_mode=S_IFCHR|0600, st_rdev=makedev(171, 32), ...}) = 0
brk(0x10016000)                         = 0x10016000
read(3,

And it just sits forever at the "read(3,".

I tried dvgrab and that still works fine.  On the plus side, I can
now rmmod dv1394 without crashing the kernel.

If it would help, I could send a diff between the working (from a
2.4.20-ben10 kernel) and broken versions.

						-Thanks

						-Bill



