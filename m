From: Ben Collins <bcollins@debian.org>
Subject: Re: What happened to raw1394_iso_xmit_init?!?!
Message-ID: <20030228170509.GZ21100@phunnypharm.org>
References: <3E5EA4BB.7020507@keyww.com> <20030228010432.A26467@morpheus> <3E5F917C.5090407@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E5F917C.5090407@keyww.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 09:07:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

On Fri, Feb 28, 2003 at 08:42:36AM -0800, Travis Griggs wrote:
> Dan Maas wrote:
> >* Travis Griggs (tgriggs@keyww.com) wrote:
> > > I recently updated to the latest 1394 stuff (803 of the ieee 2.4 branch;
> > > 103 of libraw). All of multisend, howdysend, satsend are now failing
> > > this function:
> > > raw1394_iso_xmit_init: Inappropriate ioctl for device
> >
> >libraw has not been back-ported to the linux-2.4 branch yet. It's next
> >on my to-do list.
> >
> >Until I get the back-port going, you'll have to continue to use the
> >SVN trunk. Which probably means kernel 2.5 for recent revs of the
> >trunk - it's getting harder and harder to get it to work on 2.4.x.
> 
> How come (it's getting harder)? This seems contrary. I'd think that a 
> stable kernel would offer a stable platform to do development on. 
> Instead, we have both kernel and 1394 in flux. Which makes it hard to 
> ever get the 1394 framework "out" for general use.
> 
> Sigh. So, do I dare give myself up to the 2.5 kernel world? Is it 
> relatively stable these days?

Linux-2.4 is stable and our system on it is also stable. You are trying
to mix things it looks like. Our trunk is designated as following 2.5.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



