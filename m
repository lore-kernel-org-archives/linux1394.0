Date: Wed, 25 May 2011 00:19:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: libraw1394
Message-ID: <20110525001928.561d03e0@stein>
In-Reply-To: <4DDBF3BD.5010102@ladisch.de>
References: <4ddbb5db.49c9e60a.09b7.ffffd418SMTPIN_ADDED@mx.google.com>
	<BANLkTi=0iR79AS2j23exyo=7C8bDWPmehw@mail.gmail.com>
	<4DDBF3BD.5010102@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: lorenzogrespan@users.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On May 24 Clemens Ladisch wrote:
> > On Tue, May 24, 2011 at 6:42 AM,  <lorenzogrespan@users.sourceforge.net> wrote:
> >> The software that comes with the device (no source code!)
> >> requires the kernel module raw1394, which as you certainly
> >> know has recently been removed.
> 
> It's possible that the software was linked statically to avoid
> compatibility problems with different distrubutions.  In that case,
> you might be able to convince them to just recompile it with a newer
> libraw1394, which would be compatible with all kernels.
> Does "ldd theprogram" show any shared libraries?

By the way, raw1394 was never meant to be accessed by anything else than
libraw1394 --- at least that's how I understand the intent of the original
raw1394 developers.  I may be wrong; and either way it doesn't really
matter to the problem at hand.  But the nature of the raw1394 ABI makes it
rather likely that raw1394 clients do in fact use libraw1394 instead of
attempting to use the (undocumented) raw1394 ABI directly.

*If* somebody distributes a program which is linked against libraw1394,
then the license of libraw1394 = LGPL legally requires that the receiver of
the program can re-link the program against a changed (e.g. updated, but
link-time compatible) version of the library.  This too is just my
understanding which may be totally wrong; better check the FSF documenation
on the LGPL before you rely on that.

Furthermore, if you rather want to go the reverse-engineering route, a
possible alternative to the LD_PRELOAD route might be to replace the
proprietary software entirely by an own input driver (implemented in
userspace or kernelspace, depending on what is easier --- probably
userspace).

In case that you are going to write userspace software, regardless whether
it is a replacement or an LD_PRELOAD adapter, you can use libraw1394 or
the <linux/firewire-cdev.h> ioctl ABI, as Dan already hinted.  The latter
ABI notably makes device discovery (and re-discovery after bus reset)
easier than libraw1394.
-- 
Stefan Richter
-=====-==-== -=-= ==---
http://arcgraph.de/sr/



