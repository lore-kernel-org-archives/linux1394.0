Subject: Re: Announce: Nosy, pcilynx based IEEE1394 sniffer
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <200308060654.09937.bhards@bigpond.net.au>
References: <3F30083B.2030203@bitplanet.net>
	 <200308060654.09937.bhards@bigpond.net.au>
Message-Id: <1060136669.2451.162.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  5 19:26:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brad Hards <bhards@bigpond.net.au>
Cc: Kristian Hogsberg <krh@bitplanet.net>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-08-05 at 13:54, Brad Hards wrote:
> Also, would libraw1394 allow us to snoop all the traffic to or from  _the host 
> node_?

When the PCILynx is in snooper mode it will look like a repeater to all
other nodes, meaning that it will not be an active participant in 1394
communications other than repeating all packets to its other connectors
and logging all packets it sees.

You can, however, use a different card in the same machine for the
normal 1394 communication and access it via libraw1394.  However, any
packet originating on the local host that is also destined for the local
host will be short-circuited in software, that is to say it will never
reach the 1394 bus and the PCILynx card in snooper mode will not see it.





