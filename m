Subject: Re: How can I help?
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <3EE02DD3.3040107@goingware.com>
References: <3EE02DD3.3040107@goingware.com>
Message-Id: <1054942615.6044.445.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  6 16:38:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Michael D. Crawford" <crawford@goingware.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-06-05 at 22:59, Michael D. Crawford wrote:
> I think what would work well would be if you can suggest some specific, focused 
> tasks to me that need doing.  Then I can pick one to start with and maybe 
> contribute something of substance.

Not to miss out giving suggestions, something that I think could be
handy is the ability to transmit packets whose data payload is spread
across several non-contiguous regions of memory without any memcpy()'s
(kinda like scatter-gather lists I think).  It would allow eth1394 to
queue up several packets from a fragmented datagram without causing data
corruption or having to wait for each packet to be sent before queuing
up the next packet.  It could also be the method of getting around
ohci1394's limitation that a packet's data not cross a page boundary.

Unfortunately, I'm afraid this would mean a drastic API change in
several places.  Probably should discuss the merits and impact of such a
change before taking it on.

If that's too much, then maybe just fix the page boundary issue in
ohci1394.  It'll probably be needed for 1394b eventually anyway.

Just my 2 cents.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




