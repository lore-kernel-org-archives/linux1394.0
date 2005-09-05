From: Jan De Luyck <lkml@kcore.org>
Subject: Re: Fw: [2.6.13] ieee1394: sbp2: aborting sbp2 command
References: <20050904141732.2e8f108c.akpm@osdl.org> <431B8C00.1000008@s5r6.in-berlin.de>
In-Reply-To: <431B8C00.1000008@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200509051123.47286.lkml@kcore.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep  5 02:25:27 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Andrew Morton <akpm@osdl.org>

On Monday 05 September 2005 02:06, Stefan Richter wrote:
> > Using the sbp2 module with serialize_io=1 fixes the problem,
>
> Then it is more likely the fault of the bridge's firmware.

As I thought. Doesn't Genesys make any decent bridges?

> > but it's also quite slow.
>
> How slow? Are there still 'aborting sbp2 command' messages?

I'm seeing around 10MByte/s, no more 'aborting sbp2 command' messages. It 
works perfectly, just slow.

Jan

-- 
Q:	Why should you always serve a Southern Carolina football man
	soup in a plate?
A:	'Cause if you give him a bowl, he'll throw it away.



