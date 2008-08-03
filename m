Subject: Re: [PATCH] firewire: Include iso timestamp in headers
	when	header_size > 4
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4894AA36.1090505@s5r6.in-berlin.de>
References: <1216794220.18969.14.camel@pisces.mit.edu>
	<4894AA36.1090505@s5r6.in-berlin.de>
Date: Sat, 02 Aug 2008 20:42:39 -0700
Message-Id: <1217734960.1658.15.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2008-08-02 at 20:40 +0200, Stefan Richter wrote:
> David Moore wrote on 2008-07-23:
> >  drivers/firewire/fw-ohci.c |   72 ++++++++++++++++++++-----------------------
> >  1 files changed, 34 insertions(+), 38 deletions(-)
> 
> Committed to linux1394-2.6.git.  It's currently visible in a topic 
> branch called cdev and in the catch-all branch master.  I will expose it 
> to the for-next branch when the documentation update and API version 
> increment arrive.

Okay, sounds good.

I'm currently working on the patch for buffer concatenation support in
packet-per-buffer mode.  This is a pretty complicated patch because
there is currently no provision for doing work in user context during
the read().  I'm separating it into several pieces, but regardless it
will be a pretty big patch.  Along the way I can streamline some things
such as getting rid of some extra kzallocs() used for header storage,
and moving some work from the current tasklet into user context.  I'd
like to get this patch into the same version bump.

-David




