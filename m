From: Darius Burschka <burschka@jobber.cs.jhu.edu>
Message-Id: <200211170600.gAH60ELu009840@jobber.cs.jhu.edu>
Subject: Re: video1394.c patch
In-Reply-To: <20021116193824.GK522@phunnypharm.org> from "Ben Collins" at Nov 16, 2002 02:38:24 PM
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 16 22:01:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

A closer look at the VIDEO1394_BUFFER_QUEUED (within
VIDEO1394_LISTEN_WAIT_BUFFER) may perhaps explain
the difference. I would not suggest an identical function. 
If you schedule buffers out of order (pretty common in computer
vision applications, where you keep reference images) you may
want to check for the availability of a specific buffer without 
being blocked until the frame is finished. Exactly this happens, when
the frame is still in the QUEUED state.

In sequential grabs you can call VIDEO1394_LISTEN_WAIT_BUFFER on the
previous buffer and it returns you in the buffer field (small hack from
Sebastian) how many following frames are available... but if one of them
is not used in sequential order than you will not get the right
answer...

It does not make much sense to keep the VIDEO1394_LISTEN_WAIT_BUFFER and
VIDEO1394_LISTEN_POLL_BUFFER refering to the same code anyway :-).
VIDEO1394_LISTEN_POLL_BUFFER is the wrong name for what the function is
doing. 

Darius

"Re: Ben Collins"
> 
> On Wed, Nov 13, 2002 at 08:40:04PM -0500, Darius Burschka wrote:
> > Hi,
> > 
> > could someone add the following patch to the video1394.c kernel module?
> > The VIDEO1394_LISTEN_POLL_BUFFER ioctl-call was never fully implemented,
> > but it is pretty usefull for vision systems to check the availability of
> > a new image buffer. In the current version, the driver just waits in the
> > ioctl() until a new frame is received....
> > 
> > We use it in one of our XVision versions and it would just make our life
> > easier not to patch each new version of the kernel. It is really usefull
> > in tracking appplications.  The supplied patch is for the
> > kernel-2.4.18-17.8.0 from RedHat 8.0. I lost track of the CVS
> > repository, so this is the best that I can provide...
> 
> Doesn't this patch make VIDEO1394_LISTEN_POLL_BUFFER the same as
> VIDEO1394_LISTEN_WAIT_BUFFER?
> 
> If so, why not use VIDEO1394_LISTEN_WAIT_BUFFER instead?
> 
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by: To learn the basics of securing 
> your web site with SSL, click here to get a FREE TRIAL of a Thawte 
> Server Certificate: http://www.gothawte.com/rd524.html
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 


-- 
------------------------------------------------------------------
The only person who always got his work done by Friday was Robinson
Crusoe.

Darius Burschka                  Computational Interaction and
Phone: (410) 516-4662            Robotics Laboratory (CIRL)
http://www.cs.jhu.edu/~burschka  Dept. of Computer Science, JHU



