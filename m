From: Dan Dennedy <dan@dennedy.org>
Subject: Re: driver stack To-Do items
Date: Thu, 10 May 2007 14:21:51 -0700
References: <463B0056.7080306@s5r6.in-berlin.de>
	<20070505192541.a5c438ff.billfink@mindspring.com>
In-Reply-To: <20070505192541.a5c438ff.billfink@mindspring.com>
MIME-Version: 1.0
Message-Id: <200705101421.51867.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Kristian =?iso-8859-1?q?H=F8gsberg?= <krh@bitplanet.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

On Saturday 05 May 2007 4:25 pm, Bill Fink wrote:
> On Fri, 04 May 2007, Stefan Richter wrote:
> > I wanted to call this post "Juju To-Do items" at first, but this list is
> > rather about what has to be done to pull the mainline stack out of
> > production, not exactly about how to put Juju (the new alternative
> > stack) into production.
> >
> > In no particular order:
> ...
> > 3) accommodate dv1394 users
> >
> > 3.a) implement and submit an input module for ffmpeg, either for rawiso
> > via libraw1394 or directly for Juju
> > (out of my league for the time being)
> >
> > 3.b) offer something which comes close in ease of installation and use
> > to "cat /dev/dv1394/0 > homevideo.dv"
> > (ditto)
> >
> > The latter isn't necessary if dvgrab2's library dependencies can be
> > tolerated and if dvgrab2 works similarly reliable as cat /dev/dv1394/0.
> > (I have no own experience in these matters.)
> >
> From my own POV, I agree that 3.a is the critical item.  With that,
> existing media players such as xine and mplayer will be able to continue
> to view live DV streams.  3.b is more of a nicety and a convenience,
> but as you point out you would be able to accomplish the same thing
> via dvgrab2.

I volunteer to develop the ffmpeg changes.

3b can also be accomplished via test-dv in libiec61883. The biggest 
shortcomings at the moment are the lack of interface selection and selection 
of node by phyid. I think I will let juju's device-file-oriented approach 
eventually make this an interesting alternative to dvgrab2 or ffmepg.



