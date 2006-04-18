From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [RFC: 2.6 patch] the overdue removal of RAW1394_REQ_ISO_{LISTEN,SEND}
Message-ID: <20060418094540.GO5346@conscoop.ottawa.on.ca>
References: <20060406224706.GD7118@stusta.de> <44374FC0.3070507@s5r6.in-berlin.de> <200604081218.24544.dan@dennedy.org> <443813C4.9090000@s5r6.in-berlin.de> <443814AA.1040707@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <443814AA.1040707@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 18 02:51:03 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Dan Dennedy <dan@dennedy.org>, linux1394-devel@lists.sourceforge.net, Adrian Bunk <bunk@stusta.de>, linux-kernel@vger.kernel.org

On Sat, Apr 08, 2006 at 09:53:14PM +0200, Stefan Richter wrote:

> We should have added such warnings already to the kernel at the moment 
> when the two ioctls went into feature-removal-schedule.txt.

We originally decided just to put it into libraw1394.  I don't see the
point of having it in two places, but I suppose it couldn't hurt.. I'll
take a patch :)

Cheers,
Jody

> -- 
> Stefan Richter
> -=====-=-==- -=-- -=---
> http://arcgraph.de/sr/

-- 



