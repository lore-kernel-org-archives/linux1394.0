Subject: Re: Switch to using sk_buff's for packets
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20040311162159.GG29512@phunnypharm.org>
References: <20040311162159.GG29512@phunnypharm.org>
Message-Id: <1079024982.6045.131.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 11 09:29:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2004-03-11 at 08:21, Ben Collins wrote:
> I'm about to start working on making use of sk_buff's (like the network
> uses) for our packets.

I'm assuming that you're talking about using sk_buff's for the core 1394
code.  Sounds like a pretty big change.  Will this be going on a
development branch or will a stable 2.6 branch be created while the
sk_buff work is being hammered out?

> 
> This will have several advantages. First off is the standard lifetime
> handling is well defined. We can also make use of the well defined
> sharing and cloning features (ref counts and shared data) aswell as the
> queuing and such.

That's cool.  The sharing and cloning will definitely be an advantage
when the broadcast channel support is moved for eth1394 to the core 1394
code where it belongs.

> 
> This will be gradual at first. Eventually, I think it will help the
> eth1394 driver since it wont have to convert between skb's and packet
> struct's.

Packet fragmentation will still be less than optimal until the low level
drivers can handle packets whose contents are split across discontiguous
chunks of memory.  Handling discontiguous memory will also deal with
packets that cross page boundaries.


-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





