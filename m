Subject: Re: [PATCH] Link Fragmentation support for eth1394
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030506224355.GM679@phunnypharm.org>
References: <1052258127.1903.3562.camel@stevek> 
	<20030506224355.GM679@phunnypharm.org>
Message-Id: <1052264260.2156.3586.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  6 16:38:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-05-06 at 15:43, Ben Collins wrote:
> On Tue, May 06, 2003 at 02:55:24PM -0700, Steve Kinneberg wrote:
> > All,
> > Here it is.  This patch adds link fragmentation support to eth1394 per
> > RFC 2734.  What's even better is that it actually works.  I've tested
> > this between a PPC board and an x86 box.  This patch applies to SVN
> > version 926 and contains changes for both the linux-2.4 branch and
> > trunk.  
> > 
> > Anyone interested in eth1394 should give this a try.
> 
> What else is there to be fully rfc2734?

Off the top of my head these still need to be done (in order that I
think they should be done):
- Broadcast IP packets (should be fairly easy to do)
- Config ROM entry
- MCAP
- Multicast IP packets

The broadcast packet support should be the easiest since all that really
needs to be done is identify the datagram to be sent as a broadcast
message and wrap in GASP format packet and send it out on the broadcast
channel that is used for ARP packets.

Multicast depends on MCAP which I expect to be the largest remaining
change for RFC 2734 compliance.  I haven't read through the MCAP section
in any detail yet, but I don't expect it to be as complex to code up as
the link fragmentation stuff was.

Getting Broadcast and Config ROM entry in there should be good enough
for most users to inter-operate with other systems.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




