Message-ID: <483C4454.90100@s5r6.in-berlin.de>
Date: Tue, 27 May 2008 19:26:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
References: <20080513152428.GA6427@redhat.com>
	<4835C6A4.4070801@s5r6.in-berlin.de>
	<4837E7DB.5070208@s5r6.in-berlin.de>
	<20080527162641.GA3433@redhat.com>
In-Reply-To: <20080527162641.GA3433@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> On Sat, May 24, 2008 at 12:03:07PM +0200, Stefan Richter wrote:
>> Why would userspace want to read the IRM's broadcast_channel?  It seems 
>> to me that only the /local node's/ broadcast_channel could be of 
>> importance to certain userspace drivers.
> 
> Hurm.  You're right.  What we need is code that runs after bus reset
> if we are the IRM which correctly updates our own
> CHANNELS_AVALIABLE_HI and the BROADCAST_CHANNEL registers on all
> (other) nodes.  And then we should have a userspace request that reads
> our own BROADCAST_CHANNEL register.  Or is it sufficient to force
> applications to open /dev/fw0 in addition to whatever remote device
> they actually want to talk with?

/dev/fw0 isn't necessary the local node, especially not if you have more
than one controller in the box.

What we can get from broadcast_channel are three things:

  1.) The presence of broadcast_channel on a node and its contents being
!= 0 means that the node is 1394a compliant.  Presence of
broadcast_channel and contens == 0 means that the node is only 1394-1995
compliant.  Absence of broadcast_channel (i.e. address error on attempts
to read it) on IRM capable nodes (which implies an active link) means
too that the node is at most 1394-1995 compliant.  Absence of
broadcast_channel on nodes which are not IRM capable doesn't say
anything about which standard the node complies with.  However, this
item is just a side effect anyway.

  2.) The channel number for broadcast async streams.  If a userspace
application wants to send or receive asynchronous stream packets on the
broadcast channel, it has to use this one.  It can get the channel
number from any node (which implements that register) if there is a
fully 1394a compliant IRM or BM.

  3.) A flag whether the channel number is actually valid.  If a
userspace application wants to *send* asynchronous stream packets, it
has to check this flag together with the channel number.  Ideally on the
local node, to fully comply with 1394a.

Now the burning question is:  Who actually uses asynchronous broadcast
streams?  IP over 1394 (RFC 2734) does.  But would any userspace
application ever do this?

> Your patch to add support for the BROADCAST_CHANNEL register is a
> start, but it doesn't do that bit.

That's right. ieee1394 does it though, but that stack also supports IP.

BTW, we also don't implement SPLIT_TIMEOUT yet (ieee1394 does), nor does
our BM synchronize this register on all nodes (ieee1394 doesn't either).
-- 
Stefan Richter
-=====-==--- -=-= ==-==
http://arcgraph.de/sr/



