From: Bill Fink <billfink@mindspring.com>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-Id: <20030601010958.45d6421c.billfink@mindspring.com>
In-Reply-To: <1053368532.5253.3.camel@ha008>
References: <20030517220248.4c40f965.billfink@mindspring.com>
	<1053351323.3223.15.camel@ha008>
	<20030519103448.0192a933.billfink@mindspring.com>
	<1053368532.5253.3.camel@ha008>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 31 22:11:01 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi Dan,

On 19 May 2003, Dan Dennedy wrote:

> On Mon, 2003-05-19 at 10:34, Bill Fink wrote:
> > 
> > On 19 May 2003, Dan Dennedy wrote:
> > 
> > > On Sat, 2003-05-17 at 22:02, Bill Fink wrote:
> > > > I decided to try out the latest 2.4 ieee1394 code, so pulled down
> > > > a tarball today of branches/linux-2.4 and built it, and then discovered
> > > > that xine no longer works with the new dv1394 driver for viewing
> > > > "live" DV streams.  I used to be able to do this by:
> > > > 
> > > > 	xine -p /dev/ieee1394/dv/host0/NTSC/in#demux:rawdv
> > > 
> > > Bill, this method has never worked for me. It only works if I 
> > > cat dev/ieee1394/dv/host0/NTSC/in | xine stdin://#demux:rawdv
> > 
> > There's a bug in the latest xine.  After doing the
> > "xine -p /dev/ieee1394/dv/host0/NTSC/in#demux:rawdv", you
> > then have to pause and resume the stream.
> 
> OK, that resolves the problem for only some duration for me. After a
> while, it hangs again. The piping technique is very reliable on the
> other hand.

That's weird.  I have just the opposite.  The direct playing of the
/dev file works fine (modulo the pause/resume issue which I want to
look into to see if there's a workaround for that).  When I try to
use the pipe trick, I get stuttering audio, and the xine video will
often just stop after a short while and can't be restarted.

						-Bill



