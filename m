Message-ID: <47446A8E.40706@s5r6.in-berlin.de>
Date: Wed, 21 Nov 2007 18:27:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com> <4743400D.2060508@s5r6.in-berlin.de>	
	<47434DDD.3050807@redhat.com> <4743D47A.5030603@s5r6.in-berlin.de>
	<59ad55d30711210849o255b1306y58afa2a27f86de0e@mail.gmail.com>
In-Reply-To: <59ad55d30711210849o255b1306y58afa2a27f86de0e@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> We can do this in two ways: either add a new iso_receive ioctl that
> takes the payload size and returns the iso cycle timestamps, or we can
> just change the existing ioctl.  I think it makes more sense to just
> add a new ioctl, even though it's probably just fedora that uses the
> new stack at this point.

Besides, given that iso in Linux 2.6.22...2.6.24's Juju doesn't work for
quite a lot of users (all those with VT6306, FW323, R5Cxxx, uPD728xx,
...IOW, OHCI 1.0 controllers) _and_ that the Juju backend hasn't been
integrated in upstream libraw1394 yet, it would not hurt too much to
redefine the existing ioctl in a way that isn't backwards compatible.
However, the libdc1394 v2 release is imminent, isn't it?
-- 
Stefan Richter
-=====-=-=== =-== =-=-=
http://arcgraph.de/sr/



