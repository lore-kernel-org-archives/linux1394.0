Message-ID: <419E7232.90406@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: libiec61883 amdtp
References: <1100757159.27153.16.camel@kino.dennedy.org>
In-Reply-To: <1100757159.27153.16.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 19 14:23:01 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Hugo Villeneuve <hugo@hugovil.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> Well, I just put finishing touches on libraw1394 - just updated iso
> examples to new API - will release in a few days. 
> 
> Now, I was reviewing libiec61883, and amdtp is using the old raw1394 iso
> API for reception, and I am deprecating it. So, I started to look into
> converting it, but there are a few modes in the new API. One is a
> special multi-iso-channel reception on a single handle and uses
> bufferfill mode. However, due to a channel field in the amdtp handle, it
> looks like the iec API is not well suited to this. Is it not common to
> have multiple audio streams running?

I'm not sure what the problem you're describing is?  The dv handle also 
has a channel field.  Anyway, it's quite normal to have a number of 
audio streams active on different isochronous channels simultaneously.

> Outside of multichannel, we can use packet-per-buffer or bufferfill.
> Whether multichannel or not, bufferfill mode in rawiso is limited to max
> packet size of 2048. With amdtp, will there be a packet size over 2048?

In principle you can have arbitrary large audio packets (just add as 
many audio channels as you want), but 2048 seems like a reasonable limit.

> Regardless of special multichannel reception above, it is still possible
> to receive multiple channels using multiple handles in the app. Probably
> for audio data, bufferfill makes sense because speed is regulated by
> packet size and not by interleaving empty packets, right?

You can do both, but I believe it's more common to use empty packets.

cheers,
Kristian



