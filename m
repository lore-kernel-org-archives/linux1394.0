Subject: Re: listen to iso channels
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <3E8D54B9.1060700@wurmsdobler.org>
References: <3E8D54B9.1060700@wurmsdobler.org>
Message-Id: <1049488670.589.1654.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr  4 12:38:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Wurmsdobler <peter@wurmsdobler.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-04-04 at 01:47, Peter Wurmsdobler wrote:
> Hello,
> Using libraw1394, I would like to listen first to the broadcast channel. 
> I should be receiving here an MCAP message from another node with the 
> multicast channel. Then I would like to set up another listerner for 
> that channel, where asynchronous stream messsages should come in. Does 
> libraw1394 support these messages? Can I set up a handler for a channel 
> if there are only asynch messages?
> peter

If you use eth1394 from a recent SVN version of the Linux 1394 stack,
then eth1394 already has an iso context listening in on the broadcast
channel.  This is actually wrong, but no one else was handling async
stream packets on the broadcast channel at the time and it allowed me
get async stream support in eth1394 easier.  It is my intention to move
broadcast channel reception to the core 1394 code so that others can use
it as well in parallel with eth1394.

You mention MCAP in your message.  Are you trying to implement the same
MCAP functionality as defined in RFC 2734 (IPv4 over 1394)?  If so,
could you work with the eth1394 driver instead as that is where it
belongs.

As for receiving async streams, from user space, all you should really
need to do is initialize an iso recv context with an irq interval of 1.

Sending async stream packets, however, has not yet been exposed to user
space.  Hopefully, someone who better understands raw1394 and libraw1394
could add this.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




