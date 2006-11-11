Date: Sat, 11 Nov 2006 17:17:45 -0500
From: Bill Fink <billfink@mindspring.com>
Subject: Re: [RFC PATCH] ieee1394: dv1394: schedule for feature removal
Message-Id: <20061111171745.5d311b31.billfink@mindspring.com>
In-Reply-To: <20061111170556.b1964599.billfink@mindspring.com>
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<1163048592.7847.16.camel@pisces.mit.edu>
	<200611092127.25974.dan@dennedy.org>
	<tkrat.fe6766440b4428cf@s5r6.in-berlin.de>
	<tkrat.9b55ae301e031dec@s5r6.in-berlin.de>
	<20061111141533.78f0bf5a.billfink@mindspring.com>
	<45563E5D.7030707@s5r6.in-berlin.de>
	<20061111170556.b1964599.billfink@mindspring.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: David Moore <dcm@mit.edu>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Damien Douxchamps <damien@douxchamps.net>, Dan Dennedy <dan@dennedy.org>

On Sat, 11 Nov 2006, I wrote:

> On Sat, 11 Nov 2006, Stefan Richter wrote:
> 
> > Bill Fink wrote:
> > > What about xine (and presumably other video apps) that use dv1394
> > > to view live DV streams?  I use this capability to watch TV on my
> > > system using a Sony S-Video/DV media converter.
> > 
> > Does xine have an integrated adapter to dv1394 or are you just using
> > /dev/dv1394/n as stdin? In the latter case, you could do basically the
> > same using a pipe of dvgrab to xine. Or that's what I read. The latest
> > version is dvgrab2 from April 2005 which uses libiec61883 and raw1394. I
> > don't have own experience with that, so please comment on how practical
> > that is.
> > 
> > (We are certainly offtopic on libdc1394-devel now, sorry.)
> 
> [trimmed libdc1394-devel]
> 
> I don't remember all the gory internal details anymore.  Basically
> xine acceses /dev/dv1394/0 directly as follows:
> 
> 	xine -p /dev/dv1394/0#demux:rawdv
> 
> I believe the code it uses may be part of the libffmpeg project,
> which is used by a fair number of audio/video apps.

P.S.  The last time I tried the pipe of dvgrab to xine trick, it either
      didn't work at all or the display would freeze after a short
      while.  Having xine access dv1394 directly worked much better.



