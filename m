Message-ID: <465E6C58.9040109@s5r6.in-berlin.de>
Date: Thu, 31 May 2007 08:34:00 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: combine bitfield in userspace ABI
References: <tkrat.357cade7c52747f0@s5r6.in-berlin.de>	<20070530201830.GE4641@redhat.com>	<tkrat.06ec8e9c68a20db6@s5r6.in-berlin.de>
	<465DFE4A.3080508@s5r6.in-berlin.de> <465E0795.70208@raytheon.com>
In-Reply-To: <465E0795.70208@raytheon.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Crocombe <rwcrocombe@raytheon.com>
Cc: linux1394-devel@lists.sourceforge.net

Robert Crocombe wrote:
> Stefan Richter wrote:
>> One question remains:  Are compilers free to choose where to put the
>> necessary padding byte?  If yes, we need to insert an explicit __u8
>> reserved; before or after the five __u8 members.
> 
> Why does it matter whether padding is before or after in this case?
[...]

It's not the actual order of padding that matters; of course it's just
that we want all compilers chose the same padding.
-- 
Stefan Richter
-=====-=-=== -=-= =====
http://arcgraph.de/sr/



