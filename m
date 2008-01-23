Message-ID: <479775D8.7010501@redhat.com>
Date: Wed, 23 Jan 2008 12:14:00 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: giving up on config rom issues
References: <tkrat.1252198906dd70f1@s5r6.in-berlin.de>	<4792DF1E.1030305@redhat.com>	<47932E89.1010804@s5r6.in-berlin.de>	<47938A35.2060905@redhat.com>
	<4796526F.409@redhat.com> <4796D305.4000405@redhat.com>
	<4796EDEA.8050109@s5r6.in-berlin.de> <479757D2.8040702@redhat.com>
	<47976479.3030708@s5r6.in-berlin.de>
In-Reply-To: <47976479.3030708@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Jarod Wilson wrote:
>> Stefan Richter wrote:
>>> Maybe I should finish this stuff now according to the comment I got on
>>> LKML and repost for you to try?  Or maybe you got more ideas to try yet...
>> Oooooh. Those patches seem to be *very* relevant to what I'm seeing. I was
>> going to tinker around with a few different locking ideas this morning in some
>> of the exact same areas, but before I do, I'll put your patches into my tree
>> (with smp_*mb() variants swapped in) and test, because I have a suspicion
>> they'll do the trick.
> 
> OK, let's see if it does something good.
> 
> In any case, I will probably redo the series as such:
>   - the fw-sbp2 patch minus the read barriers
>   - the fw-core patch about the write barrier, with fw-sbp2's read
>     barriers included, smp_ variants used, and commented
>   - the ROM reading patch
> The 3rd patch might become obsolete by whatever you will find though.

With all three patches, conversion to smp_ variants of rmb and wmb, and a
boosted login orb timeout (to 30s, which matches the drive's config rom), this
lacie mini fw hd I've got now works perfectly with my laptop's firewire
controller, so I'd say go forward with all the patches. I can certainly back
out the rom reading parts and retest if you think it'd be worthwhile though.

Before:
firewire_ohci: Added fw-ohci device 0000:15:00.1, OHCI version 1.10
firewire_core: created new fw device fw0 (0 config rom retries, S400)
firewire_core: phy config: card 0, new root=ffc1, gap_count=5
firewire_core: giving up on config rom for node id ffc0

After:
firewire_ohci: Added fw-ohci device 0000:15:00.1, OHCI version 1.10
firewire_core: created new fw device fw0 (0 config rom retries, S400)
scsi5 : SBP-2 IEEE-1394
firewire_core: created new fw device fw1 (0 config rom retries, S400)
firewire_core: phy config: card 0, new root=ffc1, gap_count=5
firewire_sbp2: orb reply timed out, rcode=0x11
firewire_sbp2: logged in to fw1.0 LUN 0000 (1 retries)
scsi 5:0:0:0: Direct-Access-RBC Hitachi  HDS721616PLAT80  P22O PQ: 0 ANSI: 4

-- 
Jarod Wilson
jwilson@redhat.com




