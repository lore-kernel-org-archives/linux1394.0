From: Ben Collins <bcollins@debian.org>
Subject: Re: raw1394.h issues
Message-ID: <20021220015149.GN504@hopper.phunnypharm.org>
References: <20021216014950.A28799@morpheus> <20021216022600.A28893@morpheus> <3E010C23.3030003@ict.tuwien.ac.at> <20021219183721.A5019@morpheus> <1040345570.2663.354.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1040345570.2663.354.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 19 17:54:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Dan Maas <dmaas@maasdigital.com>, Manfred Weihs <weihs@ict.tuwien.ac.at>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, Dec 19, 2002 at 04:52:49PM -0800, Steve Kinneberg wrote:
> On Thu, 2002-12-19 at 15:37, Dan Maas wrote:
> > 
> > > That makes sense. There is only one big disadvantage I see. Now it is 
> > > very easy to use developments versions of linux1394 by just replacing 
> > > /usr/src/linux/drivers/ieee1394 with what you checkout from svn. I the 
> > > files are spread over several directories within the kernel source tree, 
> > > it is much more complicated to maintain this (just doing "svn up" in 
> > > /usr/src/linux/drivers/ieee1394 would not be enough then).
> > 
> > Yes, I understand... I do enjoy the simplicity of replacing
> > drivers/ieee1394... It's partly kernel's fault - there should be a way
> > to distribute user-visible API headers in different directories, just
> > like it's possible to distribute kernel configuration options. (or
> > maybe Linus likes it this way, to discourage people from changing the
> > user API too often :). 
> > 
> 
> Would there be anything wrong with having a symlink in include/linux/
> that points to drivers/ieee1394/raw1394.h?  It'd be a way of having the
> best of both worlds.  Or am I missing something that is blatantly
> obvious to everyone else and I should just go home and get some rest?

Linux source tree contains no symlinks.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



