Date: Tue, 23 Dec 2008 17:23:00 -0500
From: Bill Fink <billfink@mindspring.com>
Subject: Re: [PATCH 2/2] ieee1934: dv1394 interrupt enabling/disabling
	broken on big-endian
Message-Id: <20081223172300.5bd19846.billfink@mindspring.com>
In-Reply-To: <49446923.5040606@s5r6.in-berlin.de>
References: <1229210489.11257.16.camel@brick>
	<4944561D.4010608@s5r6.in-berlin.de>
	<20081213204137.d150645c.billfink@mindspring.com>
	<49446923.5040606@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Harvey Harrison <harvey.harrison@gmail.com>

On Sun, 14 Dec 2008, Stefan Richter wrote:

> Bill Fink wrote:
> > On Sun, 14 Dec 2008, Stefan Richter wrote:
> >> Looks like a bug + correct fix indeed.  Apparently dv1394 was never used on big
> >> endian PCs.
> ...
> > I use dv1394 on a big-endian PPC system (2.6.15 kernel) to watch DV video
> > via xine, and this has always worked fine for me.
> 
> Could you try to apply the patch to your kernel to test it?  You can get
> it in plaintext e.g. from
> http://user.in-berlin.de/~s5r6/linux1394/submitted/843-ieee1934-dv1394-interrupt-enabling_disabling-broken-on-big-endian.patch

I had hoped to test this by now, but due to not feeling well and the
holidays, I haven't been able to.  I still hope to test this later,
but I can't say exactly when.

					-Happy Holidays to all

					-Bill



