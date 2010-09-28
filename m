Date: Wed, 29 Sep 2010 09:35:12 +1000
From: Vincent McIntyre <vincent.mcintyre@csiro.au>
Subject: Re: new quirks for [1106:3044]
Message-ID: <20100928233512.GB1097@mayhem.atnf.CSIRO.AU>
References: <Pine.SOL.4.33.1009282300320.6391-100000@venice.tip.CSIRO.AU>
	<4CA250EC.7090403@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4CA250EC.7090403@s5r6.in-berlin.de>
Content-Language: en-US
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

On Wed, Sep 29, 2010 at 06:32:44AM +1000, Stefan Richter wrote:
> vmcintyr@atnf.csiro.au wrote:
> > Hi,
> > I'm sending this as instructed by
> > http://user.in-berlin.de/~s5r6/linux1394/utils/test_cycle_time_v20100125.c
> 
> The comment there says "The firewire-ohci driver contains a workaround for
> unreliable isochronous cycle timer hardware...", but it glosses over the minor
> fact that only somewhat recent versions of the driver have it (2.6.34 and later).

I see. I was reporting this in relation to https://bugs.launchpad.net/bugs/550010 -
may I ask a question about that problem?

I thought the problems I was having might be related to the cycle timer handling.
However I get the same results on 2.6.32-25-generic and "2.6.36-999-generic".
Here's the dmesg spew I get from the latter:
[  107.955237] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
[  107.958448] firewire_ohci: isochronous cycle too long
[  107.958786] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
[  107.961072] firewire_ohci: isochronous cycle too long
[  107.961410] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
[  107.965072] firewire_ohci: isochronous cycle too long
[  107.967696] firewire_ohci: isochronous cycle too long

Would it be useful to you for me to rerun the test_cycle_time test on that kernel?
>>>From what you say I'm expecting the result to be "0,0,0".

Cheers
Vince



