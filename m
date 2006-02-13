Message-ID: <43F0B887.5080308@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC 2/4] firewire: dynamic cdev allocation below firewire	major
References: <1138919238.3621.12.camel@localhost>	 <1138920012.3621.19.camel@localhost>	 <20060213035150.GE3072@conscoop.ottawa.on.ca>	 <1139815941.2997.9.camel@laptopd505.fenrus.org> <1139832174.6388.31.camel@localhost>
In-Reply-To: <1139832174.6388.31.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 13 08:51:06 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Arjan van de Ven <arjan@infradead.org>, Jody McIntyre <scjody@modernduck.com>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> Seems pretty weird to effectively allocate 256 device numbers
> for just a single device, but ok :)
> I'll drop the patch and make it allocate a new major for every device
> plugged in.

Your driver could internally dispatch 256 minor device numbers after
it got itself its own dynamic major number. This should even be
acceptable as a hard limit of mem1394 devices. One would need quite a
lot of 1394 cards (or 1394.1 bridges) to get access to 256 FireWire
nodes at once.
-- 
Stefan Richter
-=====-=-==- --=- -==-=
http://arcgraph.de/sr/



