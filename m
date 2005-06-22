From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: [Bugme-new] [Bug 4779] New: amd64: raw1394 returns EINVAL
Message-ID: <20050622212014.GB4516@phunnypharm.org>
References: <20050622135514.1f7c3d55.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20050622135514.1f7c3d55.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 22 14:21:07 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

Thanks Andrew. Already in discussion with him about this. I know that
raw1394 used to work with 64-bit kernels and 32-bit applications (his
problem didn't mention that it is 32-bit apps).

My only guess is that somewhere an issue creaped in with the size of the
structure read/written on the raw1394 device. Someone probably added in a
long type (pointer or integer) that isn't being cast properly. I had fixed
this when I first started using ieee1394 on sparc64, so it is recent
(within the past 6 months) that it has come up.

On Wed, Jun 22, 2005 at 01:55:14PM -0700, Andrew Morton wrote:
> 
> 
> Begin forwarded message:
> 
> Date: Wed, 22 Jun 2005 09:56:13 -0700
> From: bugme-daemon@kernel-bugs.osdl.org
> To: bugme-new@lists.osdl.org
> Subject: [Bugme-new] [Bug 4779] New: amd64: raw1394 returns EINVAL
> 
> 
> http://bugzilla.kernel.org/show_bug.cgi?id=4779
> 
>            Summary: amd64: raw1394 returns EINVAL
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



