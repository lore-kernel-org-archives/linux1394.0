Message-ID: <49761DE4.4090001@s5r6.in-berlin.de>
Date: Tue, 20 Jan 2009 19:54:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire bug
References: <BAY117-W43AADD9A87374ABBFCBDF8F2D80@phx.gbl>
	<496B7D19.7040102@s5r6.in-berlin.de>
	<BAY117-W545A17E503494C27A411BBF2D70@phx.gbl>
	<497391ED.20109@s5r6.in-berlin.de>
In-Reply-To: <497391ED.20109@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
>>>> jaunty-desktop-i386.iso (kernel:2.6.28):
>>>> starting machine with canon md110 connected in firewire port end in hang after few seconds.
>>>> Caps lock flashes.
>>> Uh oh, that's bad.  Is this distro attaching ieee1394 + ohci1394 to the
>>> controller (I think it does) or firewire-core + firewire-ohci?
...
> /If/ that is firewire-ohci, not ohci1394, then there are two things wrong:

Has been tested again on jaunty alpha 3; it's ohci1394.
-- 
Stefan Richter
-=====-==--= ---= =-=--
http://arcgraph.de/sr/



