From: Ben Collins <bcollins@debian.org>
Subject: Re: disable one 1394 adapter?
Message-ID: <20040310171855.GM16853@phunnypharm.org>
References: <404DE1D3.9050201@controlnet.com> <1078934564.1767.5.camel@marksmusic.myvnc.com>
Mime-Version: 1.0
In-Reply-To: <1078934564.1767.5.camel@marksmusic.myvnc.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 10 09:53:11 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@comcast.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, Mar 10, 2004 at 08:02:45AM -0800, Mark Knecht wrote:
> On Tue, 2004-03-09 at 07:25, Mark Knecht wrote:
> > Hi,
> >     In a system with two 1394 adapters, how can I tell the driver stack 
> > to just ignore a specific one of them?
> > 
> > Thanks,
> > Mark
> > 
> 
> Is there no one to respond to this question? 
> 
> This machine is using 5-7% CPU time dealing with bad interrupts coming
> from a Sound Blaster 1394 port that is supposedly OHCI but the Linux
> stack doesn't handle correctly. I'd really like to find a way to tell
> the 1394 stack jsut to not use the card.
> 
> I'm on a 2.4.25 kernel.

The only thing I know of is to hardwire ohci1394.c to ignore this
device.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



