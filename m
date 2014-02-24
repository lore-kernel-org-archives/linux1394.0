Date: Tue, 25 Feb 2014 00:32:18 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
Message-ID: <20140225003218.285c35c1@stein>
In-Reply-To: <5305ED30.8030308@hurleysoftware.com>
References: <20140215005432.48f78593@stein>
	<1392472696-7027-1-git-send-email-peter@hurleysoftware.com>
	<20140215172032.0d7db90c@stein>
	<5305ED30.8030308@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 20 Peter Hurley wrote:
> On 02/15/2014 11:20 AM, Stefan Richter wrote:
> > On Feb 15 Peter Hurley wrote:
> >> On 02/14/2014 06:54 PM, Stefan Richter wrote:> On Feb 14 Peter Hurley wrote:
> >>>> I disagree that the workqueue subsystem guarantees one and only one
> >>>> execution context per work if the work is recycled (ie., the work function
> >>>> is changed at some point after the work is first queued).
> >>>
> >>> Well, if that's the case, a fundamental assumption in fw-core's and
> >>> fw-sbp2's way of using workqueues goes out the window indeed.  Could be
> >>> fixed rather easily though.
> >
> > Or rather, when an actual fix was written, it will likely look as if it
> > had been an easy one.
> 
> Stefan,
> 
> Did you have a solution in mind for this?

The sub-issue of firewire_wq having lost its nonreentrancy properties due
to a2c1c57be8d9 (which is hat I referring to on Feb 15) is apparently
fixed by Tejun Heo's PREPARE_DELAYED_WORK removal.

The original issue of concurrent revival attempts ending in one revival
plus n new spurious devices would be another matter.

> It turns out I'm hitting this bug as well, so I'd be willing to code it up.

Please go ahead.
-- 
Stefan Richter
-=====-====- --=- ==--=
http://arcgraph.de/sr/



