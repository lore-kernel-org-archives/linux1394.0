Message-ID: <4050F3BA.50808@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Switch to using sk_buff's for packets
References: <20040311162159.GG29512@phunnypharm.org>
In-Reply-To: <20040311162159.GG29512@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 11 15:37:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> I'm about to start working on making use of sk_buff's (like the network
> uses) for our packets.
> 
> This will have several advantages. First off is the standard lifetime
> handling is well defined. We can also make use of the well defined
> sharing and cloning features (ref counts and shared data) aswell as the
> queuing and such.

I haven't worked with sk_buffs before, but looking at skbuff.h I'm not 
sure I understand how they are useful in the core subsystem.  Most of 
the fields in struct sk_buff are specific to tcp, ip and ethernet and I 
dont see how they could be used.  Are you planning to push changes to 
sk_buff upstream (for example, a struct ieee1394hdr in the mac union), 
or use it as it is?  Also, struct net_device, struct sock and netfilter 
fields are never going to be useful, just to name a few.

I recognize that the sk_buff system gives us allocation and reference 
counting for free, but that's not a lot of code.  We already have 
ref-counting in the current hpsb_packet and it's not like the lifetime 
for those packets is complex or not well-defined.  The usb subsystem 
doesn't uses sk_buff either, they have struct urb which is the core usb 
packet struct.

I dont want to sound overly negative, but as Steve points out, it's 
going to be a big change, and maybe it would be better to implement it 
in a branch so we can evaluate the merits of the sk_buff approach 
without affecting the 2.6 trunk.

Kristian



