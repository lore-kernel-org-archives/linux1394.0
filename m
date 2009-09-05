Message-ID: <4AA27BAE.8050800@s5r6.in-berlin.de>
Date: Sat, 05 Sep 2009 16:54:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw1394 and kernel API/ABI
References: <4A7C34A6.3030306@s5r6.in-berlin.de>	<1249656488.3886.36.camel@localhost.localdomain>	<4A7C7749.9080209@s5r6.in-berlin.de>	<27dd34e60908101608n46156f3eg62b4b5e360a2e79@mail.gmail.com>	<4A9E7629.60007@s5r6.in-berlin.de>	<1251902998.3383.15.camel@localhost.localdomain>	<4A9FF6D6.6000706@s5r6.in-berlin.de>	<20090905125304.29552.qmail@stuge.se>	<tkrat.02a6faaa74790deb@s5r6.in-berlin.de>
	<20090905135518.8676.qmail@stuge.se>
	<4AA27972.5010905@s5r6.in-berlin.de>
In-Reply-To: <4AA27972.5010905@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I have been thinking about whether it's time for a libraw1394 v3 or a 
> libfirewire, but I am too disconnected from application programmers 
> needs to trust my judgement there.  Such a library would only make sense 
> if it /really/ helps share boring boiler plate code, and/or if it helps 
> to shield developers from difficulties with the kernel interface.  The 
> latter would primarily be the IR issue, but that cannot be solved in 
> userspace alone.

PS:  Such a library could also implement backends to both kernel driver 
stacks --- if the manpower was available.  I'm afraid it isn't.  The 
raw1394 backend would have to reproduce much of what is implemented in 
the ieee1394 core driver firewire-core, and that would not be very 
economical.
-- 
Stefan Richter
-=====-==--= =--= --=-=
http://arcgraph.de/sr/



