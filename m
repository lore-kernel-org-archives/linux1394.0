Subject: Re: 1394 over 802
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <m365uogfop.fsf@lugabout.jhcloos.org>
References: <m365uogfop.fsf@lugabout.jhcloos.org>
Message-Id: <1038245707.5306.511.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 25 09:37:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "James H. Cloos Jr." <cloos@jhcloos.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Sat, 2002-11-23 at 13:05, James H. Cloos Jr. wrote:
> How much work would be required to add 1394 over 802 support to linux?

I would suspect that it would be nearly impossible.  While 1394
asynchronous transmission could probably be legitimately done over an
802 network, isochronous, IMHO, would not be feasible.  I am by no means
any kind of expert on the 802 spec., but my understanding is that 802
cannot guarantee time of delivery (collisions and such).

Personally, I'm not sure what the use of 1394 over 802 would be.  There
are already streaming protocols for audio and video applications for
TCP/IP.  What I would see as beneficial is user space code that could
convert a 1394 stream to a TCP/IP stream and vice versa.  I think this
would achieve the affect you're looking for and would be easier to do.

> 
> I suspect transparent bridging can be done in userspace using
> libraw1394 and PF_PACKET, SOCK_RAW sockets, yes?
> 
> But I'd also like to be able to treat a gigE as though it were an S800
> capable 1394 interface, and a fastE as though it were an S100 capable
> 1394 interface.  (Even though only supporting S100 is probably not
> allowed by the 1394 specs....)  For that I anticipate a kernel driver
> is necessary.
> 
> It would also be interesting to supprt 1394 over lo.  That should
> have some useful debuging applications.
> 
> It would also be a way of allowing uml to have pseudo 1394 interfaces
> which could appear to have anything connected.

I seem to recall seeing someone mention a virtual or dummy 1394 low
level 1394 driver.  I think this would make a better candidate for UML.

> 
> Has anyone looked into doing this?

I can't speak for anyone else, but I know that I haven't.  If this is
still something that your interested in, don't let my opinions stop you.

> 
> -JimC
> 
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




