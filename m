Message-Id: <1261924304.13579.1351879517@webmail.messagingengine.com>
From: "Clemens Ladisch" <clemens@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4B3371BE.1010808@s5r6.in-berlin.de>
References: <1261652397.2931.1351604549@webmail.messagingengine.com>
	<4B3371BE.1010808@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: add fw_csr_string() helper function
Date: Sun, 27 Dec 2009 15:31:44 +0100
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> A pro pos commit:  I will probably have to open different branches at
> linux1394-2.6.git for pre-2.6.33 and post-2.6.33 stuff.  That might
> become awkward if you want to consume linux1394-2.6.git as base of your
> own development.  Or I split your patch into firewire-core part and
> firedtv part and submit the former already during the 2.6.33-rc
> timeframe; then you could follow just the branch that is meant for the
> quick route to Linus.  Do you care?

No; I'm using quilt. :)
I'll probably submit the driver through the sound tree, and I'd guess it
won't hit the kernel before 2.6.34.


Best regards
Clemens



