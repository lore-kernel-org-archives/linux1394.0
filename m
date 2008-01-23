Message-ID: <47976479.3030708@s5r6.in-berlin.de>
Date: Wed, 23 Jan 2008 16:59:53 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: giving up on config rom issues
References: <tkrat.1252198906dd70f1@s5r6.in-berlin.de>	<4792DF1E.1030305@redhat.com>	<47932E89.1010804@s5r6.in-berlin.de>	<47938A35.2060905@redhat.com>
	<4796526F.409@redhat.com> <4796D305.4000405@redhat.com>
	<4796EDEA.8050109@s5r6.in-berlin.de> <479757D2.8040702@redhat.com>
In-Reply-To: <479757D2.8040702@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Stefan Richter wrote:
>> Maybe I should finish this stuff now according to the comment I got on
>> LKML and repost for you to try?  Or maybe you got more ideas to try yet...
> 
> Oooooh. Those patches seem to be *very* relevant to what I'm seeing. I was
> going to tinker around with a few different locking ideas this morning in some
> of the exact same areas, but before I do, I'll put your patches into my tree
> (with smp_*mb() variants swapped in) and test, because I have a suspicion
> they'll do the trick.

OK, let's see if it does something good.

In any case, I will probably redo the series as such:
  - the fw-sbp2 patch minus the read barriers
  - the fw-core patch about the write barrier, with fw-sbp2's read
    barriers included, smp_ variants used, and commented
  - the ROM reading patch
The 3rd patch might become obsolete by whatever you will find though.
-- 
Stefan Richter
-=====-==--- ---= =-===
http://arcgraph.de/sr/



