Message-ID: <4745EA90.6020401@s5r6.in-berlin.de>
Date: Thu, 22 Nov 2007 21:46:08 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com> <4743400D.2060508@s5r6.in-berlin.de>	
	<47434DDD.3050807@redhat.com> <4743D47A.5030603@s5r6.in-berlin.de>
	<59ad55d30711210849o255b1306y58afa2a27f86de0e@mail.gmail.com>
	<47446A8E.40706@s5r6.in-berlin.de>
In-Reply-To: <47446A8E.40706@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> given that iso in Linux 2.6.22...2.6.24's Juju doesn't work for
> quite a lot of users (all those with VT6306, FW323, R5Cxxx, uPD728xx,

...and TSB12LV26 too.

TSB82AA2 and VT6307/6308/6312 look like about the only available OHCI
1.1 chips.  (Don't know about Uninorth and M5253.  nForce2 is known to
not work at all under Juju.)
-- 
Stefan Richter
-=====-=-=== =-== =-==-
http://arcgraph.de/sr/



