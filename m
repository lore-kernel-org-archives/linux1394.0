From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Re: Firewire Over Ethernet
In-Reply-To: <20030703125243.GW501@phunnypharm.org>
Message-ID: <Pine.LNX.4.53.0307031017120.1391@nemesis.cs.yorku.ca>
References: <Pine.GSO.4.53.0307021051170.1007@blue.cs.yorku.ca>
 <3F03E376.27566.1B65DF@localhost> <20030703125243.GW501@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  3 07:24:05 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

The NEC product that supports firewire over CAT-5 is cool but there's one
drawback.  It says on the product sheet that the max speed is only
100Mbps.  This isn't very much considering one of the reasons for using
Firewire is that it has a speed of 400Mbps right?

I've seen a chip from Texas instruments (TSB17BA1) which is a 1394b-2002
compliant cat5 cable transceiver as well but the max speed is 100Mbps once
again.

Why is the speed a max of 100Mbps over cat5?  Why wouldn't it be 1Gbps
like gigabit ethernet?

-- Andrew



On Thu, 3 Jul 2003, Ben Collins wrote:

> > The links listed by Damien Douxchamps show products for the latter. "FireWire
> > over Ethernet" doesn't make really sense. I don't know of any product.
>
> Do you mean firewire transported over an ethernet protocol? I've heard
> of something like this. Haven't seen anything as a result.
>
> I've also heard of using CAT-5 for Firewire cables. Useful for cases
> where you need an easy cheap way to run Firewire over long distances.
> Have to be careful that furthest nodes apart are no longer than like
> 100Meters I think.
>
> Then there's the Firewire ethernet adapaters, sort of like USB ethernet
> adapters. Never seen this out in the wild. I suspect we'll see wireless
> LAN firewire adapters soon though.
>
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
>
>
> -------------------------------------------------------
> This SF.Net email sponsored by: Free pre-built ASP.NET sites including
> Data Reports, E-commerce, Portals, and Forums are available now.
> Download today and enter to win an XBOX or Visual Studio .NET.
> http://aspnet.click-url.com/go/psa00100006ave/direct;at.asp_061203_01/01
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>



