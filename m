Message-ID: <3DB82155.3030302@k-3d.com>
From: "Timothy M. Shead" <tshead@k-3d.com>
MIME-Version: 1.0
Subject: Re: IRQ rate for DV
References: <Pine.LNX.4.44.0210241613370.1740-100000@jeckle.adv>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 24 09:36:05 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Spencer <mxs@adv.sonybpe.com>
Cc: linux1394-devel@lists.sourceforge.net

Matthew Spencer wrote:
> Hi all,
> I am now having much more success with the 1394 drivers (after some 
> initial mistakes), but I do have one question.  I asked a while back what 
> the IRQ rate for a live DV stream would be, and the answer came back 'as 
> low as 2 per frame', but what I am actually seeing it ~400 per frame.

How do you obtain this measurement?  I have a couple of systems, one 
that has no trouble capturing DV, and one (with a faster CPU, no less) 
that drops frames regularly - it would be nice to see if there's a 
correlation in IRQ rate, and nice to see if it could be used as a 
predictor of performance.

Many thanks,
Tim Shead





