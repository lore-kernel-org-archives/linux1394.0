Date: Sat, 5 May 2007 19:25:41 -0400
From: Bill Fink <billfink@mindspring.com>
Subject: Re: driver stack To-Do items
Message-Id: <20070505192541.a5c438ff.billfink@mindspring.com>
In-Reply-To: <463B0056.7080306@s5r6.in-berlin.de>
References: <463B0056.7080306@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Fri, 04 May 2007, Stefan Richter wrote:

> I wanted to call this post "Juju To-Do items" at first, but this list is
> rather about what has to be done to pull the mainline stack out of
> production, not exactly about how to put Juju (the new alternative
> stack) into production.
> 
> In no particular order:

...

> 3) accommodate dv1394 users
> 
> 3.a) implement and submit an input module for ffmpeg, either for rawiso
> via libraw1394 or directly for Juju
> (out of my league for the time being)
> 
> 3.b) offer something which comes close in ease of installation and use
> to "cat /dev/dv1394/0 > homevideo.dv"
> (ditto)
> 
> The latter isn't necessary if dvgrab2's library dependencies can be
> tolerated and if dvgrab2 works similarly reliable as cat /dev/dv1394/0.
> (I have no own experience in these matters.)

>>>From my own POV, I agree that 3.a is the critical item.  With that,
existing media players such as xine and mplayer will be able to continue
to view live DV streams.  3.b is more of a nicety and a convenience,
but as you point out you would be able to accomplish the same thing
via dvgrab2.

						-Bill



