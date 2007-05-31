Message-ID: <465E6A59.10208@s5r6.in-berlin.de>
Date: Thu, 31 May 2007 08:25:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: combine bitfield in userspace ABI
References: <tkrat.357cade7c52747f0@s5r6.in-berlin.de>	
	<20070530201830.GE4641@redhat.com>	
	<tkrat.06ec8e9c68a20db6@s5r6.in-berlin.de>	
	<465DFE4A.3080508@s5r6.in-berlin.de>
	<59ad55d30705301743t79259672yb5ffcce3e92df747@mail.gmail.com>
In-Reply-To: <59ad55d30705301743t79259672yb5ffcce3e92df747@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> The patch above uses 5 bytes for the header, which isn't nice.  My
> opinion is that if we can't use bitfields, we might as well just suck
> it up and fall back to shifting and masking.  Which also lets us lay
> out the bits to be binary compatible with the old bitfield on
> realistically any platform.
> 
> I don't have the patch here, but I'll send it out tomorrow.

Good; if the current juju-fied libraw1394 even continues to work, the
better.  It's an API change nevertheless, so it would be good to put in
before 2.6.22 goes final.
-- 
Stefan Richter
-=====-=-=== -=-= =====
http://arcgraph.de/sr/



