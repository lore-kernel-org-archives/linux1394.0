Message-ID: <488DA97D.6020603@s5r6.in-berlin.de>
Date: Mon, 28 Jul 2008 13:11:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire:queue the right number of data
References: <416453059.30160@ustc.edu.cn> <48834500.2050507@s5r6.in-berlin.de>
	<1217228630.13961.25.camel@pisces.mit.edu>
	<488DA7DD.7050309@s5r6.in-berlin.de>
In-Reply-To: <488DA7DD.7050309@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, JiSheng Zhang <jszhang3@mail.ustc.edu.cn>, Mikael Pettersson <mikpe@it.uu.se>

PS:  Does libdc1394's juju backend perform any block read requests at
all?  Quadlet read requests and lock requests with quadlet-sized
response should be fine before and after the kernel fix on 64/64 and
32/64 bit userland/kernel setups, from what I have seen how the bug
looks like from libraw1394's perspective.
-- 
Stefan Richter
-=====-==--- -=== ===--
http://arcgraph.de/sr/



