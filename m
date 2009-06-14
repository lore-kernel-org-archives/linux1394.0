Message-ID: <4A34DD50.7040609@s5r6.in-berlin.de>
Date: Sun, 14 Jun 2009 13:21:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: core: use more outbound tlabels
References: <tkrat.e2bb42d0db655b15@s5r6.in-berlin.de>
	<20090614103656.GT6540@sliepen.org>
	<4A34D871.7030708@s5r6.in-berlin.de>
	<20090614111610.GU6540@sliepen.org>
In-Reply-To: <20090614111610.GU6540@sliepen.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Guus Sliepen <guus@sliepen.org>
Cc: linux1394-devel@lists.sourceforge.net

Guus Sliepen wrote:
> On Sun, Jun 14, 2009 at 01:01:05PM +0200, Stefan Richter wrote:
>> I totally missed that since I currently only run x86-64
...
> Ints are 32 bit on both x86_64 and ia32. Only long ints differ in size between
> those two architectures.

Now that you are saying so... indeed, I vaguely remember to have been 
aware of this at some point.  Seems that /a/ the tests which I did with 
a bunch of SBP-2 devices succeeded only by dumb luck, /b/ I need time off.
-- 
Stefan Richter
-=====-==--= -==- -===-
http://arcgraph.de/sr/



