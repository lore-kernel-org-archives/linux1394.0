From: Ben Collins <bcollins@debian.org>
Subject: Re: Prepare for the worst...API breakage coming
Message-ID: <20030209011137.GB2522@phunnypharm.org>
References: <20030208074152.GC704@phunnypharm.org> <1044723976.769.25.camel@kino.dennedy.org> <20030208193638.A26189@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030208193638.A26189@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  8 17:13:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Sat, Feb 08, 2003 at 07:36:39PM -0500, Dan Maas wrote:
> > > I am centralizing all the ioctl's in an ieee1394-ioctl.h header to
> > > make it easy to access. I am trying a patched libdc1394 with
> > > video1394 (backported PCI DMA routines for 2.4 aswell). Once I
> > > commit this, everyone can catch up. I want to make sure Linus and
> > > Marcelo approve the ioctl base I have first.
> 
> OK. Dan, let's make sure to change the API version of dv1394, so old
> software doesn't just break mysteriously. And, let's add a check to
> print a warning if some program tries to call the "old" ioctls...
> 
> Ben, is there a way to detect calls to the "old" ioctls and forward
> them to the new ones? I don't mind kernel 2.5 and rawiso breaking, but
> I had really hoped that the kernel 2.4 dv1394 API would not
> change. I'd hate to have users find their software broken after an
> innocuous kernel upgrade... IMHO going from 2.4.20 to 2.4.21 or
> whatever should not break user-space, regardless of how important the
> change might seem.

Well, you could patch it up after I do the upgrade. Newer ioctl's have
_IOC_ inserted into the name, so if you wanted, you could keep the old
names around for compatibility.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



