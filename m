From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Re: Question
In-Reply-To: <3E3032BB.1080101@t-online.de>
Message-ID: <Pine.LNX.4.50.0301231340120.20016-100000@nemesis.cs.yorku.ca>
References: <Pine.LNX.4.50.0301231220280.20016-100000@nemesis.cs.yorku.ca>
 <3E3032BB.1080101@t-online.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 23 10:48:05 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Deisenhofer <Johannes.Deisenhofer@t-online.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

> I doubt it that such a card exists, because the IEEE1394 bandwith is
> lower than 33MHz/32bit PCI.
>
> Solution to your problem: Use multiple cards, and use a board with
> multiple independent PCI busses. Server-class chipsets have that,
> like those from Serverworks.

Using multiple cards doesn't help much.  It will only allow me to
"connect" more cameras on one pc... this is what I currently do.  The
problem is the PCI bus bandwidth.  If you are streaming data from too many
cameras then you hit the hard limit of the PCI bus and funny problems
occur in the images.  I've found that 4 cameras on 2 cards works properly,
but 8 on 4 cards obviously doesn't.

Thus, the real solution is to use a higher bandwidth PCI bus, i.e.
64bit@66MHz or 32bit@66MHz instead of the current 33bit@33MHz cards.  This
will allow more data on the bus and thus increase the number of cameras
you can connect to.  I guess one could use a computer with a PCI-X bus,
but I don't think a Firewire card exists yet for this.  If it does, I
would certainly like to know who sells them.

> Another solution that I could think off:
>
> Use a 1394b card (these should come with 64bit/66MHz PCI, since they
> can actually use it) and a 1394b hub.

Do they actually exist?  Who sells them?  Is there Linux support for them
in the newer kernels?

I've seen cards that will connect to the 66MHz bus'es but I'm unsure if
they actually run at 66MHz.

Thanks,

-- Andrew



