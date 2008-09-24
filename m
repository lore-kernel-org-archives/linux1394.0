Subject: Re: preparation for mainline updates after 2.6.27
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <48DA8DD5.7000106@s5r6.in-berlin.de>
References: <48DA8DD5.7000106@s5r6.in-berlin.de>
Date: Wed, 24 Sep 2008 12:19:07 -0700
Message-Id: <1222283947.5872.24.camel@dcm.evryx.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Wed, 2008-09-24 at 20:58 +0200, Stefan Richter wrote:
> David, Jay,
> 
> how is the state of affairs?  Would it make sense to prepare
>    - exposure of OHCI timestamps,
>    - iso resource alloc/realloc/dealloc ioctls,
>    - broadcast request ioctl,
>    - ABI version increment to 2 (necessary because of the timestamps)
> for the post 2.6.27/ pre 2.6.28-rc1 mainline merge window?  Or are there 
> more issues open, like the recently discussed payload compaction 
> trouble, which should be addressed in the ABI preferably before a 
> version bump?

I am happy with the above list of features going into 2.6.28pre along
with a version bump.  We can bump the version again if we do something
about the compaction (it may take a while).

Kristian, are you out there?  We should talk about the compaction issue
and decide whether dual-buffer is useful to stay or not (or relegated to
a non-default option).

-David




