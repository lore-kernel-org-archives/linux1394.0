Date: Sat, 13 Jan 2018 17:55:23 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire-ohci: work around oversized DMA reads on
 JMicron controllers
Message-ID: <20180113175523.06420aec@kant>
In-Reply-To: <5ec332fc-136d-11cc-fc0d-e95a00d6b133@marcan.st>
References: <20171103112857.12426-1-marcan@marcan.st>
 <554bac12-e021-2541-6812-ae9a4e0c96ba@ladisch.de>
 <20171112220529.4cf6c5b5@kant>
 <5ec332fc-136d-11cc-fc0d-e95a00d6b133@marcan.st>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hector Martin 'marcan' <marcan@marcan.st>
Cc: Clemens Ladisch <clemens@ladisch.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Jan 11 Hector Martin 'marcan' wrote:
> On 2017-11-13 06:05, Stefan Richter wrote:
> > Thanks Hector for the troubleshooting and for the patch.
> > Thanks Clemens for the review.
> > 
> > It's been a while since I last reviewed and tested kernel patches, and
> > also my main FireWire equipped PC is currently tied up in work for which
> > reboots aren't desirable.  But I am updating a long unused secondary
> > FireWire'd PC right now and give the patch some testing this week.  (This
> > one even has a JMicron controller, but not an IOMMU.)
> >   
> Hi Stefan, did you ever get around to testing the patch? It doesn't seem
> to have made it into any trees or percolated up to mainline yet.

Pushed to linux1394.git:for-next now.  Sorry that I took so long.
Thanks once more for your effort.

(Getting the test computer up to date was a PITA; no fun when there is
almost no spare time...)
-- 
Stefan Richter
-======---=- ---= -==-=
http://arcgraph.de/sr/



