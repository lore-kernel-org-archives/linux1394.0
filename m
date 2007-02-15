Message-ID: <45D4926D.5000900@joow.be>
Date: Thu, 15 Feb 2007 18:03:41 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [libraw1394 PATCH update] cycle timer read extension
	for	libraw1394
References: <45BA5CFD.6070900@joow.be>
	<45D3A8D0.2090308@s5r6.in-berlin.de>	<45D3ABCA.50500@s5r6.in-berlin.de>	<200702142000.37227.dan@dennedy.org>
	<45D4885C.2070501@s5r6.in-berlin.de>
In-Reply-To: <45D4885C.2070501@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Stefan Richter wrote:

> Now I see that this is quite a bit of changes---although all are
> trivial---while the sole benefit of a version bump to 5 is merely a
> nicer return value if a libraw1394 version 5 application client tries
> the new ioctl on a version 4 or 3 kernel. In light of that, let's leave
> the API version at 4.
> 
> Right? OK?
> 

For what it's worth: I'm ok with that.

For the time being I'll probably be the only user, and I'll include 
checks for this functionality.

Pieter



