Message-ID: <3DBEBCB5.2010703@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus> <20021027171303.A19648@morpheus> <20021028225631.A22518@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 29 08:53:03 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> OK, the kernel part of rawiso has been merged. Unfortunately the code
> doesn't actually do anything without the rawiso-enhanced libraw1394
> =).
> 
> I am going out of town shortly; I'll tackle the libraw1394 merge when
> I get back later this week.
> 
> In the meantime, if you are brave and want to test the code, get the
> rawiso branch from libraw1394 SVN. Attached are sample programs for
> sending and receiving DV.
> 
> Be aware that there are still some problems with
> raw1394_iso_xmit_start() - it doesn't correctly pick an iso cycle if
> you pass -1 as the starting cycle. You have to pick a cycle yourself
> for it to work. (I'll fix this when I do the libraw1394 merge).
> 
> Also, raw1394_iso_recv_start() doesn't do start-on-cycle yet, and the
> cycle and tag/sy fields passed to your receive handler will be
> incorrect. (again, I'll fix these things ASAP)


You, no doubt, expected the following results, but just so you're aware. 
I have dl'd the latest and rebuilt. At this point howdysend and howdyget 
are still not working. No big surprise really, I'll look forward to the 
merged libraw later in the week.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




