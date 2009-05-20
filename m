Message-ID: <4A148786.900@s5r6.in-berlin.de>
Date: Thu, 21 May 2009 00:43:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC patch] Update to firewire-ipv4
References: <20090518170806.GA32034@redhat.com>	<4A11B175.8080504@s5r6.in-berlin.de>	<20090518170806.GA32034@redhat.com>
	<20090518234006.30594.qmail@stuge.se>
In-Reply-To: <20090518234006.30594.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> Stefan Richter wrote:
[fallback to S100 for broadcasts OK]
>> since broadcast transmissions are rarely used for bandwidth
>> intensive things.  Or are they?  (Networking virgin speaking here.)
> 
> No, not really.
> 
> Multicast is a different matter though, I don't know if that is
> important to consider in the same context as broadcast, when on 1394.

Multicast support in eth1394 is close to nonexistent; haven't looked 
closely what Jay did with it yet.  Multicasts use the same transport 
mechanism like broadcasts --- IEEE 1394a asynchronous streams --- and 
pose the same problem:  Figure out the maximum speed (and payload size) 
which all nodes in a multicast group can support.  Not a too difficult 
problem, but needs some bookkeeping of course.
-- 
Stefan Richter
-=====-=-=== -=-= -==-=
http://arcgraph.de/sr/



