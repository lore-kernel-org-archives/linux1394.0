Date: Sat, 25 May 2013 21:58:10 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) does not
	return
Message-ID: <20130525215810.2c7c2339@stein>
In-Reply-To: <51A0A897.4060705@hurleysoftware.com>
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<519BA6AC.1080600@hurleysoftware.com>
	<20130521231847.GA6985@mtj.dyndns.org>
	<20130522094840.472b263e@stein>
	<51145028d1c880d68e0a88d863faa71c@gatzka.org>
	<20130522145808.1ec7bea7@stein>
	<b41fcb8e7f7deafe8f8f4c708daf81d4@gatzka.org>
	<519CC676.2010905@hurleysoftware.com>
	<dfd19a9e21dd71a7a55c4d8eff021d80@gatzka.org>
	<51A0A897.4060705@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On May 25 Peter Hurley wrote:
> On 05/22/2013 02:39 PM, Stephan Gatzka wrote:
> > I took LKML and Tejun off list because I think we can manage the rest ourselves.
> >
> > So, how to proceed on the workqueue topic? I know the bus_reset_work() stuff
> > fairly well but not the "upper" layer works like bm_work.
> 
> I reviewed the bm_work and br_work work items.
> 
> Both depend on fw transactions but neither prevent the other work items
> from making forward progress. IOW, just the two workqueues should be
> sufficient.

We have also got
  - firewire-core's fw_device.work which performs core functions and the
    protocol drivers' unit probe/ update/ remove methods,
  - firewire-core cdev's iso_resource.work which performs
    fw_iso_resource_manage()on behalf of a userpace process,
  - firewire-sbp2's sbp2_logical_unit.work which performs login and
    inquiry, as well as reconnect.

All of these depend on firewire-ohci's bus_reset_work() flushing the AT
DMA.  The latter two in addition expect firewire-core's fw_device.work to
update device generations, but they do not have a hard dependence on it
since
  - iso_resource.work immediately reschedules if the generation is
    outdated,
  - sbp2_logical_unit.work times out.  Those timeouts take a really long
    time to fire though.

There is a hard dependency of fw_device.work on sbp2_logical_unit.work:
If fw_device.work happens to call into sbp2_remove(), it will perform a
cancel_delayed_work_sync(&lu->work) i.e. block while
sbp2_logical_unit.work is being executed.  But this shouldn't be a problem
neither with multiple workers nor with one worker.  

fw_core_remove_card() has got a huge catch-all wait_for_completion() in it
which among else needs all worklets to come to an end.  But the worklets
on the other hand obviously do not depend on fw_core_remove_card() to
progress.

So as far as I remember, we don't have any progress interdependencies
between any of those worklets.
-- 
Stefan Richter
-=====-===-= -=-= ==--=
http://arcgraph.de/sr/



