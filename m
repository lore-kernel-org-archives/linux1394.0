Subject: Re: [patch 2/2] sbp2: fix hang on unload
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050309010038.5df37caf.akpm@osdl.org>
References: <200502230958.j1N9wcMA020943@shell0.pdx.osdl.net>
	 <20050223220134.GR1111@conscoop.ottawa.on.ca>
	 <20050223145646.460c15c3.akpm@osdl.org>
	 <20050223233607.GU1111@conscoop.ottawa.on.ca>
	 <20050309010038.5df37caf.akpm@osdl.org>
Message-Id: <1110472755.4225.2.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 10 08:46:36 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: Jody McIntyre <scjody@modernduck.com>, hugang@soulinfo.com, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2005-03-09 at 01:00 -0800, Andrew Morton wrote:
> Jody McIntyre <scjody@modernduck.com> wrote:
> >
> > (ccing linux1394-devel in case someone there knows...)
> > 
> >  On Wed, Feb 23, 2005 at 02:56:46PM -0800, Andrew Morton wrote:
> >  > 
> >  > You replied, but forgot to type anything ;)
> > 
> >  Damn, I wonder where that message went :(
> > 
> >  > > > From: Hu Gang <hugang@soulinfo.com>
> >  > > > 
> >  > > > This is an untested fix for sbp2 based on Parag Warudkar's recently-merged
> >  > > > fix for raw1394.
> > 
> >  I don't want to accept this patch without either someone who can
> >  reproduce the problem or an explanation of why it's a problem.  I spent
> >  some time looking through the code today and can't see any reason why
> >  ordering of hpsb_unregister_protocol and hpsb_unregister_highlevel
> >  would matter.  I also don't experience any hangs when removing sbp2, and
> >  couldn't even reproduce Parag's raw1394 bug.  Accepting a fix for
> >  something that may not even be a problem seems unwise.
> 
> Guys, any progress on this one?

This patch is not needed to help sbp2 unload. I can unload fine for a sd
device, but I have had unload problems with a sr device for which we
have no fix yet and this patch does not help.





