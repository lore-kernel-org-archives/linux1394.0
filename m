From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2, multiple hosts and logging out.
Message-ID: <20030803140633.GK23351@phunnypharm.org>
References: <20030717192530.GA1240@superduper.net> <20030803124630.GA2289@superduper.net>
Mime-Version: 1.0
In-Reply-To: <20030803124630.GA2289@superduper.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug  3 07:25:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sun, Aug 03, 2003 at 01:46:30PM +0100, Sam Clegg wrote:
> On Thu, Jul 17, 2003 at 08:25:30PM +0100, Sam Clegg wrote:
> > I'm sure this question has come up before regarding ipods but I
> > haven't managed to find the answer.  Is there a way to trigger
> > logging out of an sbp2 device without unloading the module?  The
> > ipod likes to be logged out before its disconnect I haven't found
> > a way to do it without unloading sbp2.
> 
> Anyone know if logging in/out without module load/unload is going to 
> be an option?  
> 
> Looks like module unloading is turned off by default in 2.6! And
> thats the only way to get an ipod unplugged correctly right now..

I'll get to it.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



