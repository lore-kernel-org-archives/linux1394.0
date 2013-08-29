Date: Thu, 29 Aug 2013 22:46:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/2] firewire: Fix deadlock at bus reset
Message-ID: <20130829224627.40dba90a@stein>
In-Reply-To: <1377543005-1255-2-git-send-email-stephan.gatzka@gmail.com>
References: <1377543005-1255-1-git-send-email-stephan.gatzka@gmail.com>
	<1377543005-1255-2-git-send-email-stephan.gatzka@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 26 Stephan Gatzka wrote:
> Put bus_reset_work into it's own workqueue. By doing this forward
> progress of bus_reset_work() is guaranteed if the work is switched over
> to a rescuer thread.
> 
> Switching work to a rescuer thread happens if a new worker thread could
> not be allocated in certain time (MAYDAY_INITIAL_TIMEOUT, typically 10
> ms). This might not be possible under high memory pressure or even on a
> heavily loaded embedded system running a slow serial console.
> 
> The former deadlock occured in the following situation: The rescuer
> thread ran
> fw_device_init->read_config_rom->read_rom->fw_run_transaction.
> fw_run_transaction blocked waiting for the completion object. This
> completion object would have been completed in bus_reset_work, but this
> work was never executed in the rescuer thread due to its strictly
> sequential behaviour.

Thanks for this.  Committed to linux1394.git with the following changes:
  - Reverted order of destroy_workqueue and pci_unregister_driver.
    The workqueue needs to remain available until the last fw_ohci
    instance has been shut down.
  - Dropped WQ_NON_REENTRANT from the workqueue allocation.  This flag
    is only a dummy since kernel 3.7 and is planned to be removed from the
    workqueue API.
  - Slightly edited changelog.
-- 
Stefan Richter
-=====-===-= =--- ===-=
http://arcgraph.de/sr/



