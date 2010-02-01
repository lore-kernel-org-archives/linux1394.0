Message-ID: <20100201043145.8030.qmail@stuge.se>
Date: Mon, 1 Feb 2010 05:31:45 +0100
From: Peter Stuge <peter@stuge.se>
Subject: Re: firewire_core: giving up on config rom for node id ffc1
References: <1998963037.20100130151128@gmail.com>
	<4B657E74.6030203@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4B657E74.6030203@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
>   2. Linux' firewire-core reads the first 5 quadlets at the lowest
>      possible speed (S100, logged as "spd 0")
..
>      the rest of the remote node's config ROM at this maximum
>      possible speed.  Here: S400.
..
> In either case, there is ultimately nothing that firewire-core
> could do to effectively work around it.

Try a lower speed also for later reads?

Or introduce a delay whenever speed switches?


//Peter



