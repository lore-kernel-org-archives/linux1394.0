Date: Sat, 25 Oct 2008 11:29:38 +0200
Subject: Re: iso in juju
Message-ID: <20081025092938.GJ2784@ltw.loris.tv>
References: <1224264622.1465.45.camel@dcm.evryx.com>
	<48F8EACC.2060803@joow.be> <48FB09B6.2050807@s5r6.in-berlin.de>
	<27dd34e60810241428w3f4cf43aqabe329b6c1809bdc@mail.gmail.com>
	<4902DB72.7080501@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4902DB72.7080501@s5r6.in-berlin.de>
From: adi@drcomp.erfurt.thur.de (Adrian Knoth)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, Pieter Palmers <pieterp@joow.be>

On Sat, Oct 25, 2008 at 10:40:18AM +0200, Stefan Richter wrote:

> > Even more interesting is a kernel module for IEC 61883 so that DV and
> Sounds plausible.  There are some 61883 bits bound to go into the kernel 
> anyway due to the FireDTV DVB driver, some of them generic.
> 
> What could & should be the scope of such a driver?  (mini)DV and HDV 
> camcorders and tape decks, analogue TV set top boxes, and TV sets?

What about IEC61883-6/AM824/AMDTP? Some soundcards use it (i.e. DICE
devices, but Pieter surely has more details).

I wonder if a kernel-based amdtp audio streaming interface would have
advantages regarding stability or latency. There used to be such a
kernel module, but it has been removed years ago. Isn't it flexible
enough?


Just mit $0.01

-- 
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver



