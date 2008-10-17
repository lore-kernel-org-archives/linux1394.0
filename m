Subject: Re: [ffadotrac@ffado.org: Re: [FFADO-devel] [FFADO]
	#78:	Port	FFADO to	the new firewire stack]
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <48F8CA2D.1090308@joow.be>
References: <20081017084916.GK13328@ltw.loris.tv> <48F854B7.9090809@joow.be>
	<48F87FD1.8020907@s5r6.in-berlin.de>  <48F8A597.1090105@joow.be>
	<1224259809.1465.9.camel@dcm.evryx.com>  <48F8BE6A.9010805@joow.be>
	<1224262993.1465.25.camel@dcm.evryx.com>  <48F8CA2D.1090308@joow.be>
Date: Fri, 17 Oct 2008 10:33:49 -0700
Message-Id: <1224264829.1465.49.camel@dcm.evryx.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Fri, 2008-10-17 at 19:23 +0200, Pieter Palmers wrote:
> The following case:
> "I want an interrupt every 364 bytes and the first interrupt should 
> occur at cycle 300"

Yes, it's possible, assuming there is some way to decide what cycle 0
is.  Is the sync bit set for cycle 0?  Or is cycle 0 just the first
packet received after you kick off streaming?  What happens when you
only start listening to a stream that was started long ago?

-David




