Message-ID: <515A8ADB.7080500@kabelmail.de>
Date: Tue, 02 Apr 2013 09:38:03 +0200
From: Ralf Moder <ralf.moder@kabelmail.de>
MIME-Version: 1.0
Subject: Fwd: Re: function call fw_iso_resource_mange(..) (core-iso.c)
	doesnotreturn
References: <515A8A68.5050503@kabelmail.de>
In-Reply-To: <515A8A68.5050503@kabelmail.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com, stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net



Am 28.03.2013 12:56, schrieb Peter Hurley:
> On Thu, 2013-03-28 at 09:39 +0100, Ralf Moder wrote:
>> Am 27.03.2013 17:58, schrieb Peter Hurley:
>>
>>> On Wed, 2013-03-27 at 14:58 +0100, Ralf Moder wrote:
>>>> Am 21.03.2013 15:00, schrieb Ralf Moder:
>>>>
>>>>> Am 12.03.2013 15:18, schrieb Stefan Richter:
>>>>>
>>>>>> On Mar 12 Ralf Moder wrote:
>>>>>>> Other tests have shown that even the own workqueue is not enough.
>>>>>>> The deadlock also occurs here.  Not nearly as  often, but it happens.
>>>>>>> Only with the tasklet can I yet be sure that the deadlock does not occur.
>>>>>>>
>>>>>>> But why does the workqueue not work? Here an idea:
>>>>>>> After a bus reset, the self-id-handler (bus_reset_work) called.
>>>>>>> Among other things at_context_flush() is called, which ensures that unsent
>>>>>>> packets are sent.
>>>>>> It does not send unsent requests.  It cancels unsent requests.
>>>>>> (Transaction is completed with RCODE_GENERATION.)
>>>>>>
>>>>>> AFAIU the deadlock is when the transaction is never completed at all.
>>>>>> (Of course in theory, all transactions are eventually completed.)
>>>>>>
>>>>>>> But  what happens when bus_reset_work() after the at_context_flush() is
>>>>>>> interrupted by a lock_request (e.g. alloc bandwidth) and if this
>>>>>>> lock_request is interrupted by a bus reset again, so that the packet
>>>>>>> could not be sent?
>>>>>>>
>>>>>>> The self-id-complete interrupt occurs but since bus_reset_work() has not
>>>>>>> yet gone through completely, it can not be hooked again in the work queue,
>>>>>>> so that the lock_request () is never sent.
>>>>>> "queue_work(fw_workqueue, &ohci->bus_reset_work)" does enqueue
>>>>>> bus_reset_work (IOW will make this work "pending") regardless whether a
>>>>>> worker thread is still working on ohci->bus_reset_work or not.
>>>>>>
>>>>>> [Since fw_workqueue is non-reentrant, execution of this newly queued work
>>>>>> is deferred until after the currently running work of the same instance is
>>>>>> finished.  In "non-non-reentrant" workqueues, the work instance could be
>>>>>> executed immediately in parallel on another CPU.  In kernel 3.7, all
>>>>>> workqueues were changed to be non-reentrant.  fw_workqueue has already
>>>>>> been marked non-reentrant in kernel 3.0, i.e. before the self-ID-complete
>>>>>> hander was converted from tasklet to worklet in kernel 3.2.]
>>>>>>
>>>>>> While a work is "pending", another attempt to queue it will return false
>>>>>> ( == zero) and not change the state of the work.  In this regard a worklet
>>>>>> is like a tasklet:  Multiple queueing attempts /before/ the worklet or
>>>>>> tasklet is being acted upon will result in this worklet or tasklet to be
>>>>>> acted upon just once, not multiple times.
>>>>>>
>>>>>> But regardless whether queue_work() returned true or false, the
>>>>>> work /will/ be executed after queue_work() returned.  In this sense, the
>>>>>> first, second, third, and last call in a rapid series of calls to
>>>>>> queue_work() are equally successful.
>>>>> You're right.
>>>>> I wrote a small kernel module (without firewire stuff) that the functionality described
>>>>> by you confirmed on our target (with ppc cpu).But in the firewire driver it still happens in some circumstances
>>>>> (which we do not know) that bus_reset_work() is no longer enqueued into fw_workqueue
>>>>> (queue_work() always returns 0 for each further bus reset).In the case of 0 another instance
>>>>> of bus_reset_work() should wait in the workqueue to its execution ("pending").For debug
>>>>> purposes i have started a kernel thread that calls in the case of "queue_work () == 0" cancel_work_sync(& bus_reset_work):
>>>>>
>>>>> int selfid_thread(void *parameter)
>>>>> {
>>>>>      int bret;
>>>>>      struct work_struct *work = (struct work_struct*)parameter;
>>>>>      while(!kthread_should_stop()) {
>>>>>          down(&selfid_sem);
>>>>>          bret = cancel_work_sync(&work);
>>>>>          printk("selfid_thread()  bret = %d\n", bret);
>>>>>          if (selfid_stop_thread != 0) {
>>>>>              break;
>>>>>          }
>>>>>      }
>>>>>      complete_and_exit(&thread_exit, 0);
>>>>>      return 0;
>>>>> }
>>>>>
>>>>> In case of queue_work () == 0 I give up selfid_sem:
>>>>>
>>>>> .....
>>>>>
>>>>> log_irqs(ohci, event);
>>>>>
>>>>>      if (event & OHCI1394_selfIDComplete) {
>>>>> //         tasklet_schedule(&ohci->bus_reset_tasklet);
>>>>>          ret = queue_work(fw_workqueue, &ohci->bus_reset_work);
>>>>>          if(ret == 0) {
>>>>>              printk("ret = %d\n", ret);
>>>>>              up(&selfid_sem);
>>>>>          }
>>>>>      }
>>>>>
>>>>>      if (event & OHCI1394_RQPkt)
>>>>>
>>>>> .....
>>>>>
>>>>> And the result: cancel_work_sync(&work) returns 0. 0 means, that bus_reset_work was not pending.Because
>>>>> i've also installed printks in bus_reset_work(), I can be sure that bus_reset_work()
>>>>> has not been called in the time between
>>>>>
>>>>> up(&selfid_sem);
>>>>>
>>>>> and
>>>>>
>>>>> bret = cancel_work_sync(&work);
>>>>>
>>>>> But why can queue_work() no longer enqueue bus_reset_work() in fw_workqueue?
>>>>> Can it be that we might be looking at the wrong place? Perhaps the deadlock is not
>>>>> the fault of the firewire driver but of the workqueue itself? In my test module queue_work()
>>>>> is called from kernel context, but in the firewire driver queue_work () is called
>>>>> from interrupt context. Maybe that's the key difference. Incidentally, other instances can still
>>>>> enqueue functions into fw workqueue. The queue is not quite dead.
>> Perhaps the workqueue does not reset the pending bit correctly??
>>>> However, all other using queue_delayed_work() instead of queue_work().
>>>> Perhaps this difference is also still important?
>>> These observations are consistent with a full workqueue that is still
>>> making forward progress.
>> Sorry, but i do not think the workqueue is full. There are two points that argue against:
>> First:
>> To make a workqueue full, you must enqueue more than 256 different
>> functions. It is not possible to enqueue the same function 256
>> times.But in the firewire driver i've found only 5 different functions using fw_workqueue.
> Not quite. It's 256 different _instances_ of functions.
>
> When the bus topology is rebuilt (bus_reset_work() --->
> fw_core_handle_bus_reset()), if bus generations were skipped, the
> existing tree is destroyed and a new one rebuilt.
>
> That means 2 work items for _each node_.
>
> If more bus resets happen, then all these cannot make forward progress
> (because the AT DMA is shut off) and even more work items are created
> for those bus generations.
>
> That's why I was asking how many self ID complete events are observed.

I have observed 7 self ID complete events before queue_work() returns 0 for the first time.
Also i have implemented a global counter, that counts the calls of queue_work() or queue_delayed_work() on fw_workqueue before
the error occurs. The result : 75 calls. This is still far from the 256 functions that the workqueue should process actually.

>
>> Second:
>> As I have already written above, it is no longer possible, to enqueue
>> bus_reset_work() into the workqueue, once it is gone wrong.
>> Even if i wait a few minutes and then trigger a bus reset with our bus
>> analyzer, queue_work() goes wrong (for bus_reset_work()).
> Ok. Then bus_reset_work() is pending.
>
> It may even be pending delayed because when the workqueue is full, new
> pending work items go on the delayed workqueue instead. Which might
> explain how it could be queued but not running.
>
>> Other instances can still enqueue other functions into fw_workqueue.
>> The queue is not quite dead.
> Which work items are being queued? Are those work items being run?
>
>> Here is another explanation for the fault pattern:
>> In some cases, when starting up the devices the bus resets comes to
>> quickly behind each other. The result is, that
>> bus_reset_work() can not be enqueued into fw_workque because even one
>> bus_reset_work() is waiting to be executed ("pending"
>> and not started).
>> And perhaps the workqueue does not reset the pending bit correctly in
>> this case.
> Perhaps, but not likely. See below.
>
>> Let's again have a look at my self-written kernel thread, which I described above.
>>
>> int selfid_thread(void *parameter)
>> {
>>      int bret;
>>      struct work_struct *work = (struct work_struct*)parameter;
> Since this is a diagnostic, you should validate the work->func:
>
> 	if (work->func != bus_reset_work)
> 		printk("invalid selfid_thread parameter\n");
>
>>      while(!kthread_should_stop()) {
>>          down(&selfid_sem);
> I would put a printk tag here in case cancel_work_sync() doesn't return.
>
> 	printk("cancelling bus_reset_work\n");
>
>>          bret = cancel_work_sync(&work);
> You're passing the wrong address. Should be:
>
> 	bret = cancel_work_sync(work);
>
>>          printk("selfid_thread()  bret = %d\n", bret);
>>          if (selfid_stop_thread != 0) {
>>              break;
>>          }
>>      }
>>      complete_and_exit(&thread_exit, 0);
>>      return 0;
>> }
>>
>> I think in the next step, i will test what happens if I try to enqueue
>> bus_reset_work() into fw_workqueue
>> (with queue_work(..) or queue_delayed_work(..)) in this thread (no
>> longer in interrupt context).
> By making the changes above, I think you'll find that bus_reset_work()
> is already queued.

Thank you for the code review. You are right.After error correction  cancel_work_sync(work)  returns 1. 1 means a
bus_reset_work() is pending. But this result does not contradict my statement, that possibly the workqueue itself has an error.
Since  your explanation  regarding the  exceeding of the  maximum number of functions  do not  appear to  apply,
it may be that the workqueue does not handle the pending bit correctly.But of course  that's  just a guess.  Properly understood,
we have  the error  apparently not.

>
> >From there, the useful lines of inquiry would be:
>
> 1) is bus_reset_work() hung?
>
> This seems the most likely explanation.

As i described above my  instrumentation in  bus_reset_work() (printks  at the beginning and  end of the function  including
all fault  crashes)  says  definitely  no  to this presumption.

>
> A bus_reset_work() can be "running" while another is pending but will
> not run until the first finishes.
>
> [find_worker_executing_work() implements this functionality]
>
> 2) is the workqueue full?
>
> When the workqueue is full, new work items go onto the delayed
> workqueue. Those work items __should__ be run if the workqueue cannot
> make forward progress with all of the existing work items, but I doubt
> that has ever been tested and confirmed to behave as expected.

The  number of calls to  queue_work() (queue_delayed_work())  on  fw_workqueue  (see above)  contradicts the  assumption
that the  work  queue  is full.

>> I also try to expand my test kernel module with a interrupt service
>> routine, in which i can call queue_work().
>> I just have to find a suitable interrupt, to whom I can hang the ISR.
>>> How many self ID complete events are observed from when the devices are
>>> simultaneously powered to the first failure to queue bus_reset_work()?
>>>
>>> After the first failure to queue bus_reset_work() are further
>>> queue_work(bus_reset_work) successful?
>>>
>>>>>> [...]
>>>>>>> Since the tasklet seems to work without problems but because of the
>>>>>>> TSB41BA3DI we are forced to use ohci_read_phy_reg(), here's a question:
>>>>>>> Would it be possible the mutex_lock() in ohci_read_phy_reg() (and thus in
>>>>>>> ohci_update_phy_reg()) to be replaced by a spinlock, so that the function
>>>>>>> can be used even in a tasklet?
>>>>>> It would require to remove msleep() from read_phy_reg() and
>>>>>> write_phy_reg(), and maybe to increase the maximum number of for loop
>>>>>> iterations from the current 103 to something more.
>>>>>>
>>>>>> Or add a "bool can_sleep" call parameter to the PHY register accessors and
>>>>>> then do the msleep conditionally on can_sleep, and change all users to
>>>>>> set the can_sleep parameter according to their execution context.
>>>>>>
>>>>>> Either way, non-sleeping PHY register access is less likely to succeed and
>>>>>> is at the same time unfriendly to processing latency and bandwidth of the
>>>>>> whole system.
>>>>>>
>>>>>> We should better find the cause of the deadlock and fix that, instead of
>>>>>> trying to revert the self-ID-complete handler to a tasklet.
>
>
>
> .
>

Regards,

Ralf







