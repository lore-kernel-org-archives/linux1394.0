Subject: Re: [SVN-Commits] rev 1289 - trunk
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1119733699.12949.79.camel@kino.dennedy.org>
References: <E1DmF9f-0008WN-6X@bristol.phunnypharm.org>
	 <20050625185503.GB30169@phunnypharm.org>
	 <1119733699.12949.79.camel@kino.dennedy.org>
Message-Id: <1119736085.12949.93.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 14:57:09 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sat, 2005-06-25 at 17:08 -0400, Dan Dennedy wrote:
> On Sat, 2005-06-25 at 14:55 -0400, Ben Collins wrote:
> > Would it make sense to return EAGAIN here instead? Maybe a seperate case
> > where they are trying to send more packets than it could ever handle at
> > once would return EINVAL, but if there just aren't enough slots ready at
> > this monent, maybe EAGAIN is the right thing to return?
> > 
> > 
> > On Sat, Jun 25, 2005 at 02:13:23PM -0400, SVN User wrote:
> > > Author: ddennedy
> > > Date: 2005-06-25 14:13:21 -0400 (Sat, 25 Jun 2005)
> > > New Revision: 1289
> > > 
> > > Modified:
> > >    trunk/raw1394.c
> > > Log:
> > > Do not let user submit max packets for rawiso transmission, which
> > > would prevent DMA from resuming operation.
> > > 
> > > Signed-off-by: Dan Dennedy <dan@dennedy.org>
> > > 
> > > 
> > > Modified: trunk/raw1394.c
> > > ===================================================================
> > > --- trunk/raw1394.c	2005-06-24 20:09:41 UTC (rev 1288)
> > > +++ trunk/raw1394.c	2005-06-25 18:13:21 UTC (rev 1289)
> > > @@ -2506,7 +2506,7 @@
> > >  	if (copy_from_user(&upackets, uaddr, sizeof(upackets)))
> > >  		return -EFAULT;
> > >  
> > > -	if (upackets.n_packets > hpsb_iso_n_ready(fi->iso_handle))
> > > +	if (upackets.n_packets >= hpsb_iso_n_ready(fi->iso_handle))
> > >  		return -EINVAL;
> > >  
> > >  	/* ensure user-supplied buffer is accessible and big enough */
> > > 
> 
> Hmm, thanks for making me think about this further. The new test
> condition is wrong; it is invalid when it is equal to buf_packets, not
> n_ready. I was too closely following the libraw1394 change, which I now
> see how to improve upon. The problem only occurs when n_ready ==
> buf_packets.

I just changed libraw1394 in my working copy to reflect this more
precise rule, and it returns to stalling. So, it does stall when it
equals n_ready and not just buf_packets. Now, I have to figure out
exactly why.






