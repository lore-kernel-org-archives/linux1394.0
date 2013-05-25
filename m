Message-ID: <51A0A459.3010007@hurleysoftware.com>
Date: Sat, 25 May 2013 07:45:29 -0400
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] Put bus_reset_work into it's own workqueue.
References: <1369455723-1584-1-git-send-email-stephan.gatzka@gmail.com>
	<20130525124405.3fe5247e@stein>
In-Reply-To: <20130525124405.3fe5247e@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 05/25/2013 06:44 AM, Stefan Richter wrote:
> On May 25 Stephan Gatzka wrote:
>> This is necessary to ensure forward progress in case of memory pressure.
>
> I think the analyses showed that deadlocks occur even in some situations
> without memory pressure (for example, if debugging over serial console
> introduces latencies).
>
>> Otherwise, if work is switched to a rescuer thread, deadlock might
>> occur.
>
> ...particularly, deadlock with worklets from firewire-core or upper layers
> whose progress depend on bus_rest_work's flushing of the AT DMA for
> transaction completion.  (Obviously the precise dependency which causes
> the deadlock should get a mention in the changelog.)
>
> Besides, I would put "Put bus_reset_work into it's own workqueue" down
> into the patch description and "firewire: Fix deadlock at bus reset" into
> the headline = Subject.
>
> Usually I liberally edit changelogs myself when I commit a patch, but in
> this case I need you to modify, thoroughly retest, and resubmit the entire
> patch anyway, see below.  Furthermore, I suggest that all drivers/firewire/
> patches be Cc'd to linux-kernel@vger.kernel.org, unless their purpose and
> their implementation are absolutely trivial.
>
>> Cc: stable@kernel.org
>> Signed-off-by: Stephan Gatzka <stephan.gatzka@gmail.com>
>> ---
>>   drivers/firewire/ohci.c | 15 +++++++++++++--
>>   1 file changed, 13 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
>> index 9e1db64..87a121d 100644
>> --- a/drivers/firewire/ohci.c
>> +++ b/drivers/firewire/ohci.c
>> @@ -242,6 +242,8 @@ struct fw_ohci {
>>   	u32 self_id_buffer[512];
>>   };
>>
>> +static struct workqueue_struct *selfid_workqueue;
>> +
>>   static inline struct fw_ohci *fw_ohci(struct fw_card *card)
>>   {
>>   	return container_of(card, struct fw_ohci, card);
>> @@ -2087,7 +2089,7 @@ static irqreturn_t irq_handler(int irq, void *data)
>>   	log_irqs(ohci, event);
>>
>>   	if (event & OHCI1394_selfIDComplete)
>> -		queue_work(fw_workqueue, &ohci->bus_reset_work);
>> +		queue_work(selfid_workqueue, &ohci->bus_reset_work);
>>
>>   	if (event & OHCI1394_RQPkt)
>>   		tasklet_schedule(&ohci->ar_request_ctx.tasklet);
>> @@ -3571,10 +3573,16 @@ static int pci_probe(struct pci_dev *dev,
>>   		return -ENOSYS;
>>   	}
>>
>> +	selfid_workqueue = alloc_workqueue("selfid",
>
> If you maintain a per-driver workqueue (in contrast to a per-LLC
> workqueue), then workqueue allocation must happen in __driver##_init(),
> not in pci_probe.  I.e. you need to revert half of commit fe2af11c220c and
> put allocation and deallocation of the workqueue into fw_ohci_init() and
> fw_ohci_cleanup().

This would be my suggestion too; one bus_reset wq for the entire
firewire subsystem.

> Furthermore, I suggest the workqueue be named KBUILD_MODNAME instead of
> "selfid". That way, everybody can see immediately where this workqueue and
> rescuer thread belong to.
>
>> +				       WQ_NON_REENTRANT, 0);
>
> There is WQ_MEM_RECLAIM needed here, because the SBP-2 initiator's
> reconnect procedure depends on progress of bus_reset_work during memory
> reclaim, and memory reclaim depends on progress of SBP-2 reconnect.
>
> (If people are interested, we could follow up with a build-time
> optimization which adds CONFIG_FIREWIRE_MEM_RECLAIM, to be selected by
> CONFIG_FIREWIRE_SBP2, which controls whether firewire-ohci sets the
> WQ_MEM_RECLAIM flag and whether firewire-core allocates an own workqueue
> or simply uses system_wq.  Then, specialized kernels with CONFIG_FIREWIRE
> but without CONFIG_FIREWIRE_SBP2 have one queue and two threads less.)

Please no. Since there is no automated diagnostic in the work_queue
assemblage to alert when this deadlock occurs, having a build-time
config option will invite more difficult-to-diagnose deadlocks from
the field.

>
>> +	if (!selfid_workqueue)
>> +		err = -ENOMEM;
>> +		goto fail;
>> +
>>   	ohci = kzalloc(sizeof(*ohci), GFP_KERNEL);
>>   	if (ohci == NULL) {
>>   		err = -ENOMEM;
>> -		goto fail;
>> +		goto fail_free_queue;
>>   	}
>>
>>   	fw_card_initialize(&ohci->card, &ohci_driver, &dev->dev);
>> @@ -3744,6 +3752,8 @@ static int pci_probe(struct pci_dev *dev,
>>    fail_free:
>>   	kfree(ohci);
>>   	pmac_ohci_off(dev);
>> + fail_free_queue:
>> +	destroy_workqueue(selfid_workqueue);
>>    fail:
>>   	return err;
>>   }
>> @@ -3811,6 +3821,7 @@ static int pci_suspend(struct pci_dev *dev, pm_message_t state)
>>   	if (err)
>>   		ohci_err(ohci, "pci_set_power_state failed with %d\n", err);
>>   	pmac_ohci_off(dev);
>> +	destroy_workqueue(selfid_workqueue);
>>
>>   	return 0;
>>   }
>
> This line accidentally slipped from pci_remove() to pci_suspend() here.
> But as noted above, in case of a per-driver workqueue rather than a per-LLC
> workqueue this needs to be in __driver##_exit() alias fw_ohci_cleanup().
>




