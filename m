From: Ben Collins <bcollins@debian.org>
Subject: Re: video1394.c patch
Message-ID: <20021116193824.GK522@phunnypharm.org>
References: <1037238004.17947.15.camel@jobber>
Mime-Version: 1.0
In-Reply-To: <1037238004.17947.15.camel@jobber>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 16 11:40:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Darius Burschka <burschka@cs.jhu.edu>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Nov 13, 2002 at 08:40:04PM -0500, Darius Burschka wrote:
> Hi,
> 
> could someone add the following patch to the video1394.c kernel module?
> The VIDEO1394_LISTEN_POLL_BUFFER ioctl-call was never fully implemented,
> but it is pretty usefull for vision systems to check the availability of
> a new image buffer. In the current version, the driver just waits in the
> ioctl() until a new frame is received....
> 
> We use it in one of our XVision versions and it would just make our life
> easier not to patch each new version of the kernel. It is really usefull
> in tracking appplications.  The supplied patch is for the
> kernel-2.4.18-17.8.0 from RedHat 8.0. I lost track of the CVS
> repository, so this is the best that I can provide...

Doesn't this patch make VIDEO1394_LISTEN_POLL_BUFFER the same as
VIDEO1394_LISTEN_WAIT_BUFFER?

If so, why not use VIDEO1394_LISTEN_WAIT_BUFFER instead?


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



