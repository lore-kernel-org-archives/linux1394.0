Message-ID: <468F6352.7080908@s5r6.in-berlin.de>
Date: Sat, 07 Jul 2007 11:56:34 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: new stack
References: <468F389D.2010406@ai.sri.com>
In-Reply-To: <468F389D.2010406@ai.sri.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Kurt Konolige wrote:
> Ok, I have someone using one of my devices on Fedora Core 7, which seems 
> to use the new FW stack (fw_core, fw_ohci).  raw1394 access seems to 
> work fine, but the video1394 ioctl's don't work against /dev/fw1.  Is 
> video1394 gone from the new stack?  Is the replacement to run through 
> libdc1394?

None of the ABIs of the old stack (raw1394 read/write, raw1394 ioctl,
video1394, dv1394) have been implemented in the new stack.  There is
only one new ioctl-based ABI.  But Kristian extended libraw1394 (most of
it) and the as yet unreleased libdc1394 v2 to also access his new
ABI.^1^2  That's why Fedora's libraw1394 continues to work with fw-core.

I may be stating the obvious now, but there are no plans to implement
the video1394 and dv1394 ABIs in the new stack.  It would go against one
major point behind the new driver stack:  Keep it lean for lower support
burden in the long run, regarding kernel side and userspace side.

So what options do direct users of video1394 have?

  - Use a kernel other than Fedora 7's default, with video1394 enabled.
    There is a snag:  We want to remove video1394 (together with all of
    the old driver stack) from the mainline kernel in a yet to be
    determined future release.  (Unless the new driver stack turns out
    to be a failure of catastrophic proportions during the next months,
    which I don't expect.)

  - Port to libdc1394's v2 API and/or libraw1394's API.

  - Port to fw-core's ABI.^3

  - Wait for (or help with) implementation of a libjuju or libraw1394
    extension which exposes the new fw-core ABI features which go beyond
    the scope of the present libraw1394 API.

  - Implement a video1394 compatibility driver for the new stack.  But
    whether such a new driver would be acceptable for inclusion into
    mainline Linux is very questionable.  If it could be done without an
    in-kernel API mess like the current ohci1394 APIs and without
    excessive amounts of code, one might think about reintroducing this
    legacy ABI.

Change or removal of kernel--userspace ABIs is something which is very
rarely done.  But in my opinion, replacing 3 or 4 more or less
specialized ABIs by a single universal ABI is something worth doing in
the long run.  Of course it's easy for me to say; I don't have own
investments in the old ABIs.


^1) git clone git://people.freedesktop.org/~krh/libraw1394
    cd libraw1394/
    git merge origin/juju

^2) svn co https://libdc1394.svn.sourceforge.net/svnroot/libdc1394
    cd libdc1394/trunk/libdc1394/

^3) Some documentation is available in the kernel header file
http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=blob;f=include/linux/firewire-cdev.h
    and of course there are Kristian's extensions to libraw1394 and
    libdc1394 to look at.  There are also some bits of sample code at
    http://gitweb.freedesktop.org/?p=users/krh/juju.git;a=tree;f=test
    but these are not up to date.
-- 
Stefan Richter
-=====-=-=== -=== --===
http://arcgraph.de/sr/



