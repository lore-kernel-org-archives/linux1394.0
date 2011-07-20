Date: Wed, 20 Jul 2011 22:58:00 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Missing flush_workqueue in sbp2.c?
Message-ID: <20110720225800.10742518@stein>
In-Reply-To: <4E273402.8020406@gatzka.org>
References: <4E273402.8020406@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

On Jul 20 Stephan Gatzka wrote:
> I'm just stumbled over the sbp2_cleanup function. I think there is a 
> missing
> 
> flush_workqueue(fw_workqueue);
> 
> In my opinion, this driver might crash when unloading the module. Is 
> that correct?

Perhaps, perhaps not.  The SCSI core holds a reference to firewire-sbp2
until the final scsi_host_put.  Since sbp2_logical_unit.work is always
scheduled in conjunction with reference counting (of the parent
target of the logical unit, and the target instance is identical with the
Scsi_Host instance), it is intended that a sbp2_logical_unit.work instance
cannot be pending after the final scsi_host_put.

Does this work like I think it does?

(Side note:  If works need to be flushed or canceled, it is preferred to
flush/cancel them specifically rather than flushing their workqueue.)

(And another side note:  When you switch firewire-ohci's selfIDcomplete
handler from tasklet to workqueue, you probably shouldn't introduce
reference counting.  Instead, canceling the work at PCI device removal is
certainly the better option.)
-- 
Stefan Richter
-=====-==-== -=== =-=--
http://arcgraph.de/sr/



