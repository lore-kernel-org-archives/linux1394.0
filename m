Message-ID: <51540231.9060801@kabelmail.de>
Date: Thu, 28 Mar 2013 09:41:21 +0100
From: Ralf Moder <ralf.moder@kabelmail.de>
MIME-Version: 1.0
Subject: Fwd: Re: function call fw_iso_resource_mange(..) (core-iso.c)
	doesnotreturn
References: <515401AC.3050008@kabelmail.de>
In-Reply-To: <515401AC.3050008@kabelmail.de>
Content-Type: multipart/alternative;
	boundary="------------080502020908040402050001"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Gatzka, Stephan" <Stephan.Gatzka@hbm.com>, stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------080502020908040402050001
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



Am 27.03.2013 17:58, schrieb Peter Hurley:
> On Wed, 2013-03-27 at 14:58 +0100, Ralf Moder wrote:
>> Am 21.03.2013 15:00, schrieb Ralf Moder:
>>
>>> Am 12.03.2013 15:18, schrieb Stefan Richter:
>>>
>>>> On Mar 12 Ralf Moder wrote:
>>>>> Other tests have shown that even the own workqueue is not enough.
>>>>> The deadlock also occurs here.  Not nearly as  often, but it happens.
>>>>> Only with the tasklet can I yet be sure that the deadlock does not occur.
>>>>>
>>>>> But why does the workqueue not work? Here an idea:
>>>>> After a bus reset, the self-id-handler (bus_reset_work) called.
>>>>> Among other things at_context_flush() is called, which ensures that unsent
>>>>> packets are sent.
>>>> It does not send unsent requests.  It cancels unsent requests.
>>>> (Transaction is completed with RCODE_GENERATION.)
>>>>
>>>> AFAIU the deadlock is when the transaction is never completed at all.
>>>> (Of course in theory, all transactions are eventually completed.)
>>>>
>>>>> But  what happens when bus_reset_work() after the at_context_flush() is
>>>>> interrupted by a lock_request (e.g. alloc bandwidth) and if this
>>>>> lock_request is interrupted by a bus reset again, so that the packet
>>>>> could not be sent?
>>>>>
>>>>> The self-id-complete interrupt occurs but since bus_reset_work() has not
>>>>> yet gone through completely, it can not be hooked again in the work queue,
>>>>> so that the lock_request () is never sent.
>>>> "queue_work(fw_workqueue, &ohci->bus_reset_work)" does enqueue
>>>> bus_reset_work (IOW will make this work "pending") regardless whether a
>>>> worker thread is still working on ohci->bus_reset_work or not.
>>>>
>>>> [Since fw_workqueue is non-reentrant, execution of this newly queued work
>>>> is deferred until after the currently running work of the same instance is
>>>> finished.  In "non-non-reentrant" workqueues, the work instance could be
>>>> executed immediately in parallel on another CPU.  In kernel 3.7, all
>>>> workqueues were changed to be non-reentrant.  fw_workqueue has already
>>>> been marked non-reentrant in kernel 3.0, i.e. before the self-ID-complete
>>>> hander was converted from tasklet to worklet in kernel 3.2.]
>>>>
>>>> While a work is "pending", another attempt to queue it will return false
>>>> ( == zero) and not change the state of the work.  In this regard a worklet
>>>> is like a tasklet:  Multiple queueing attempts /before/ the worklet or
>>>> tasklet is being acted upon will result in this worklet or tasklet to be
>>>> acted upon just once, not multiple times.
>>>>
>>>> But regardless whether queue_work() returned true or false, the
>>>> work /will/ be executed after queue_work() returned.  In this sense, the
>>>> first, second, third, and last call in a rapid series of calls to
>>>> queue_work() are equally successful.
>>> You're right.
>>> I wrote a small kernel module (without firewire stuff) that the functionality described
>>> by you confirmed on our target (with ppc cpu).But in the firewire driver it still happens in some circumstances
>>> (which we do not know) that bus_reset_work() is no longer enqueued into fw_workqueue
>>> (queue_work() always returns 0 for each further bus reset).In the case of 0 another instance
>>> of bus_reset_work() should wait in the workqueue to its execution ("pending").For debug
>>> purposes i have started a kernel thread that calls in the case of "queue_work () == 0" cancel_work_sync(& bus_reset_work):
>>>
>>> int selfid_thread(void *parameter)
>>> {
>>>      int bret;
>>>      struct work_struct *work = (struct work_struct*)parameter;
>>>      while(!kthread_should_stop()) {
>>>          down(&selfid_sem);
>>>          bret = cancel_work_sync(&work);
>>>          printk("selfid_thread()  bret = %d\n", bret);
>>>          if (selfid_stop_thread != 0) {
>>>              break;
>>>          }
>>>      }
>>>      complete_and_exit(&thread_exit, 0);
>>>      return 0;
>>> }
>>>
>>> In case of queue_work () == 0 I give up selfid_sem:
>>>
>>> ....
>>>
>>> log_irqs(ohci, event);
>>>
>>>      if (event & OHCI1394_selfIDComplete) {
>>> //         tasklet_schedule(&ohci->bus_reset_tasklet);
>>>          ret = queue_work(fw_workqueue, &ohci->bus_reset_work);
>>>          if(ret == 0) {
>>>              printk("ret = %d\n", ret);
>>>              up(&selfid_sem);
>>>          }
>>>      }
>>>
>>>      if (event & OHCI1394_RQPkt)
>>>
>>> ....
>>>
>>> And the result: cancel_work_sync(&work) returns 0. 0 means, that bus_reset_work was not pending.Because
>>> i've also installed printks in bus_reset_work(), I can be sure that bus_reset_work()
>>> has not been called in the time between
>>>
>>> up(&selfid_sem);
>>>
>>> and
>>>
>>> bret = cancel_work_sync(&work);
>>>
>>> But why can queue_work() no longer enqueue bus_reset_work() in fw_workqueue?
>>> Can it be that we might be looking at the wrong place? Perhaps the deadlock is not
>>> the fault of the firewire driver but of the workqueue itself? In my test module queue_work()
>>> is called from kernel context, but in the firewire driver queue_work () is called
>>> from interrupt context. Maybe that's the key difference. Incidentally, other instances can still
>>> enqueue functions into fw workqueue. The queue is not quite dead.

Perhaps the workqueue does not reset the pending bit correctly??

>> However, all other using queue_delayed_work() instead of queue_work().
>> Perhaps this difference is also still important?
> These observations are consistent with a full workqueue that is still
> making forward progress.

Sorry, but i do not think the workqueue is full.There are two  points  that argue against:
First:
To make a  workqueue  full, you must  enqueue  more than256*different*  functions.It  is not possible to  enqueue  the same function  256
times.But in the firewire driver i've found only 5 different functions using fw_workqueue.
Second:
As I have  already  written above,  it is  no longer possible,  to enqueuebus_reset_work()  into  the  workqueue,  once it is  gone wrong.
Even if i wait a few minutes and then trigger a bus reset with our bus analyzer, queue_work() goes wrong (for bus_reset_work()).
Other instances can still enqueue other functions into fw_workqueue. The queue is not quite dead.

Here  is another explanation  for  the fault pattern:
In some cases,  when starting up the  devices  the  bus  resets  comes  to  quickly behind each other. The result is, that
bus_reset_work() can not be enqueued into fw_workque because even one bus_reset_work() is waiting to be executed ("pending"
and not started).
Andperhaps the workqueue does not reset the pending bit correctly in this case.


Let's  again  have a look at my  self-written  kernel  thread,  which I described  above.

int selfid_thread(void *parameter)
{
     int bret;
     struct work_struct *work = (struct work_struct*)parameter;
     while(!kthread_should_stop()) {
         down(&selfid_sem);
         bret = cancel_work_sync(&work);
         printk("selfid_thread()  bret = %d\n", bret);
         if (selfid_stop_thread != 0) {
             break;
         }
     }
     complete_and_exit(&thread_exit, 0);
     return 0;
}

I think in  the next step,  i will test  what  happens if  I try  to enqueuebus_reset_work()  into  fw_workqueue  
(with  queue_work(..) or  queue_delayed_work(..))in this thread  (no longer  in  interrupt  context)
..
I also try to expand my test kernel module with a interrupt service routine, in which i can call queue_work().
I just have to  find a suitable  interrupt,  to whom I can  hang  the ISR.

> How many self ID complete events are observed from when the devices are
> simultaneously powered to the first failure to queue bus_reset_work()?
>
> After the first failure to queue bus_reset_work() are further
> queue_work(bus_reset_work) successful?
>
>>>> [...]
>>>>> Since the tasklet seems to work without problems but because of the
>>>>> TSB41BA3DI we are forced to use ohci_read_phy_reg(), here's a question:
>>>>> Would it be possible the mutex_lock() in ohci_read_phy_reg() (and thus in
>>>>> ohci_update_phy_reg()) to be replaced by a spinlock, so that the function
>>>>> can be used even in a tasklet?
>>>> It would require to remove msleep() from read_phy_reg() and
>>>> write_phy_reg(), and maybe to increase the maximum number of for loop
>>>> iterations from the current 103 to something more.
>>>>
>>>> Or add a "bool can_sleep" call parameter to the PHY register accessors and
>>>> then do the msleep conditionally on can_sleep, and change all users to
>>>> set the can_sleep parameter according to their execution context.
>>>>
>>>> Either way, non-sleeping PHY register access is less likely to succeed and
>>>> is at the same time unfriendly to processing latency and bandwidth of the
>>>> whole system.
>>>>
>>>> We should better find the cause of the deadlock and fix that, instead of
>>>> trying to revert the self-ID-complete handler to a tasklet.
>
>
> .
>




--------------080502020908040402050001
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body bgcolor="#FFFFFF" text="#000000">
    <br>
    <div class="moz-forward-container"><br>
      <meta content="text/html; charset=UTF-8" http-equiv="Content-Type">
      <div class="moz-cite-prefix">Am 27.03.2013 17:58, schrieb Peter
        Hurley:<br>
      </div>
      <blockquote cite="mid:1364403539.3411.46.camel@thor.lan"
        type="cite">
        <pre wrap="">On Wed, 2013-03-27 at 14:58 +0100, Ralf Moder wrote:
</pre>
        <blockquote type="cite">
          <pre wrap="">Am 21.03.2013 15:00, schrieb Ralf Moder:

</pre>
          <blockquote type="cite">
            <pre wrap="">Am 12.03.2013 15:18, schrieb Stefan Richter:

</pre>
            <blockquote type="cite">
              <pre wrap="">On Mar 12 Ralf Moder wrote:
</pre>
              <blockquote type="cite">
                <pre wrap="">Other tests have shown that even the own workqueue is not enough.
The deadlock also occurs here.  Not nearly as  often, but it happens.
Only with the tasklet can I yet be sure that the deadlock does not occur.

But why does the workqueue not work? Here an idea:
After a bus reset, the self-id-handler (bus_reset_work) called.
Among other things at_context_flush() is called, which ensures that unsent
packets are sent.
</pre>
              </blockquote>
              <pre wrap="">It does not send unsent requests.  It cancels unsent requests.
(Transaction is completed with RCODE_GENERATION.)

AFAIU the deadlock is when the transaction is never completed at all.
(Of course in theory, all transactions are eventually completed.)

</pre>
              <blockquote type="cite">
                <pre wrap="">But  what happens when bus_reset_work() after the at_context_flush() is
interrupted by a lock_request (e.g. alloc bandwidth) and if this
lock_request is interrupted by a bus reset again, so that the packet
could not be sent?

The self-id-complete interrupt occurs but since bus_reset_work() has not
yet gone through completely, it can not be hooked again in the work queue,
so that the lock_request () is never sent.
</pre>
              </blockquote>
              <pre wrap="">"queue_work(fw_workqueue, &amp;ohci-&gt;bus_reset_work)" does enqueue
bus_reset_work (IOW will make this work "pending") regardless whether a
worker thread is still working on ohci-&gt;bus_reset_work or not.

[Since fw_workqueue is non-reentrant, execution of this newly queued work
is deferred until after the currently running work of the same instance is
finished.  In "non-non-reentrant" workqueues, the work instance could be
executed immediately in parallel on another CPU.  In kernel 3.7, all
workqueues were changed to be non-reentrant.  fw_workqueue has already
been marked non-reentrant in kernel 3.0, i.e. before the self-ID-complete
hander was converted from tasklet to worklet in kernel 3.2.]

While a work is "pending", another attempt to queue it will return false
( == zero) and not change the state of the work.  In this regard a worklet
is like a tasklet:  Multiple queueing attempts /before/ the worklet or
tasklet is being acted upon will result in this worklet or tasklet to be
acted upon just once, not multiple times.

But regardless whether queue_work() returned true or false, the
work /will/ be executed after queue_work() returned.  In this sense, the
first, second, third, and last call in a rapid series of calls to
queue_work() are equally successful.
</pre>
            </blockquote>
            <pre wrap="">You're right. 
I wrote a small kernel module (without firewire stuff) that the functionality described 
by you confirmed on our target (with ppc cpu).But in the firewire driver it still happens in some circumstances 
(which we do not know) that bus_reset_work() is no longer enqueued into fw_workqueue
(queue_work() always returns 0 for each further bus reset).In the case of 0 another instance 
of bus_reset_work() should wait in the workqueue to its execution ("pending").For debug 
purposes i have started a kernel thread that calls in the case of "queue_work () == 0" cancel_work_sync(&amp; bus_reset_work):

int selfid_thread(void *parameter)
{
    int bret;
    struct work_struct *work = (struct work_struct*)parameter;
    while(!kthread_should_stop()) {
        down(&amp;selfid_sem);
        bret = cancel_work_sync(&amp;work);
        printk("selfid_thread()  bret = %d\n", bret);
        if (selfid_stop_thread != 0) {
            break;
        }
    }
    complete_and_exit(&amp;thread_exit, 0);
    return 0;
}

In case of queue_work () == 0 I give up selfid_sem:

.....

log_irqs(ohci, event);

    if (event &amp; OHCI1394_selfIDComplete) {
//         tasklet_schedule(&amp;ohci-&gt;bus_reset_tasklet);
        ret = queue_work(fw_workqueue, &amp;ohci-&gt;bus_reset_work);
        if(ret == 0) {
            printk("ret = %d\n", ret);
            up(&amp;selfid_sem);
        }
    }

    if (event &amp; OHCI1394_RQPkt)

.....

And the result: cancel_work_sync(&amp;work) returns 0. 0 means, that bus_reset_work was not pending.Because 
i've also installed printks in bus_reset_work(), I can be sure that bus_reset_work() 
has not been called in the time between 

up(&amp;selfid_sem);

and

bret = cancel_work_sync(&amp;work);

But why can queue_work() no longer enqueue bus_reset_work() in fw_workqueue?
Can it be that we might be looking at the wrong place? Perhaps the deadlock is not 
the fault of the firewire driver but of the workqueue itself? In my test module queue_work() 
is called from kernel context, but in the firewire driver queue_work () is called  
from interrupt context. Maybe that's the key difference. Incidentally, other instances can still 
enqueue functions into fw workqueue. The queue is not quite dead.</pre>
          </blockquote>
        </blockquote>
      </blockquote>
      <pre>Perhaps the workqueue does not reset the pending bit correctly??</pre>
      <blockquote cite="mid:1364403539.3411.46.camel@thor.lan"
        type="cite">
        <blockquote type="cite">
          <blockquote type="cite"> </blockquote>
          <pre wrap="">However, all other using queue_delayed_work() instead of queue_work().
Perhaps this difference is also still important?
</pre>
        </blockquote>
        <pre wrap="">These observations are consistent with a full workqueue that is still
making forward progress.</pre>
      </blockquote>
      <pre>Sorry, but i do not think the workqueue is full. <span id="result_box" class="short_text" lang="en"><span class="hps">There are two</span> <span class="hps">points</span> <span class="hps">that argue against:
First:
</span></span><span id="result_box" class="" lang="en"><span class="hps">To make a</span> <span class="hps">workqueue</span> <span class="hps">full</span><span class="">, you must</span> <span class="hps">enqueue</span> more than <span class="hps">256 <b>different</b></span> <span class="hps">functions</span></span>. <span id="result_box" class="" lang="en"><span class="hps">It</span> <span class="hps">is not possible to</span> <span class="hps">enqueue</span> <span class="hps">the same function</span> <span class="hps">256 
times.But in the firewire driver i've found only 5 different functions using fw_workqueue.
Second:
</span></span><span id="result_box" class="" lang="en"><span class="hps">As I have</span> <span class="hps">already</span> <span class="hps">written above</span><span>,</span> <span class="hps">it is</span> <span class="hps">no longer possible</span><span>,</span> to enqueue <span class="hps">bus_reset_work</span><span class="hps">()</span> <span class="hps">into</span> <span class="hps">the</span> <span class="hps">workqueue</span><span>,</span> <span class="hps">once it is</span> <span class="hps">gone wrong.
Even if i wait a few minutes and then trigger a bus reset with our bus analyzer, queue_work() goes wrong (for bus_reset_work()).
</span></span>Other instances can still enqueue other functions into fw_workqueue. The queue is not quite dead.

<span id="result_box" class="short_text" lang="en"><span class="hps"><span id="result_box" class="short_text" lang="en"><span class="hps">Here</span> <span class="hps">is another explanation</span> <span class="hps">for</span> <span class="hps alt-edited">the fault pattern:
</span></span></span></span><span id="result_box" class="short_text" lang="en"><span class="hps"><span id="result_box" class="short_text" lang="en"><span class="hps alt-edited"><span id="result_box" class="" lang="en"><span class="hps">In some cases,</span> <span class="hps">when starting up the</span> <span class="hps">devices</span> <span class="hps"></span><span class="hps">the</span> <span class="hps">bus</span> <span class="hps">resets</span> <span class="hps">comes</span> <span class="hps">to</span> <span class="hps">quickly behind each other. The result is, that 
bus_reset_work() can not be enqueued into fw_workque because even one bus_reset_work() is waiting to be executed ("pending" 
and not started).
And </span></span></span></span></span></span>perhaps the workqueue does not reset the pending bit correctly in this case.


<span id="result_box" class="" lang="en"><span class="hps">Let's</span> <span class="hps">again</span> <span class="hps">have a look at my</span> <span class="hps">self-written</span> <span class="hps">kernel</span> <span class="hps">thread</span><span class="hps"></span><span class="">,</span> <span class="hps">which I described</span> <span class="hps alt-edited">above. </span></span><span id="result_box" class="" lang="en"><span class="hps">

</span></span><span id="result_box" class="" lang="en"><span class="hps">int selfid_thread(void *parameter)
{
    int bret;
    struct work_struct *work = (struct work_struct*)parameter;
    while(!kthread_should_stop()) {
        down(&amp;selfid_sem);
        bret = cancel_work_sync(&amp;work);
        printk("selfid_thread()  bret = %d\n", bret);
        if (selfid_stop_thread != 0) {
            break;
        }
    }
    complete_and_exit(&amp;thread_exit, 0);
    return 0;
}

I think in</span> <span class="hps">the next step,</span> <span class="hps">i will test</span> <span class="hps">what</span> <span class="hps">happens if</span> <span class="hps">I try</span> to enqueue <span class="hps">bus_reset_work</span><span class="hps">()</span> </span><span id="result_box" class="" lang="en"><span class="hps">into</span> <span class="hps">fw_workqueue</span></span> <span id="result_box" class="" lang="en"><span class="hps">
(with</span> <span class="hps">queue_work</span><span class="hps">(..) or</span> <span class="hps">queue_delayed_work</span><span class="hps atn">(</span><span>..</span><span>)</span>) </span><span id="result_box" class="" lang="en"><span class="hps alt-edited">in this thread</span> <span class="hps atn">(</span><span>no longer</span> <span class="hps">in</span> <span class="hps">interrupt</span> <span class="hps">context</span><span>)</span></span>
<span id="result_box" class="" lang="en">. 
I also try to expand my test kernel module with a interrupt service routine, in which i can call queue_work().</span><span id="result_box" class="" lang="en"><span class="hps">
I just have to</span> <span class="hps">find a suitable</span> <span class="hps">interrupt</span><span>,</span> <span class="hps">to whom I can</span> <span class="hps">hang</span> <span class="hps">the ISR.</span></span></pre>
      <blockquote cite="mid:1364403539.3411.46.camel@thor.lan"
        type="cite">
        <pre wrap="">
How many self ID complete events are observed from when the devices are
simultaneously powered to the first failure to queue bus_reset_work()?

After the first failure to queue bus_reset_work() are further
queue_work(bus_reset_work) successful?

</pre>
        <blockquote type="cite">
          <blockquote type="cite">
            <blockquote type="cite">
              <pre wrap="">[...]
</pre>
              <blockquote type="cite">
                <pre wrap="">Since the tasklet seems to work without problems but because of the
TSB41BA3DI we are forced to use ohci_read_phy_reg(), here's a question:
Would it be possible the mutex_lock() in ohci_read_phy_reg() (and thus in
ohci_update_phy_reg()) to be replaced by a spinlock, so that the function
can be used even in a tasklet?
</pre>
              </blockquote>
              <pre wrap="">It would require to remove msleep() from read_phy_reg() and
write_phy_reg(), and maybe to increase the maximum number of for loop
iterations from the current 103 to something more.

Or add a "bool can_sleep" call parameter to the PHY register accessors and
then do the msleep conditionally on can_sleep, and change all users to
set the can_sleep parameter according to their execution context.

Either way, non-sleeping PHY register access is less likely to succeed and
is at the same time unfriendly to processing latency and bandwidth of the
whole system.

We should better find the cause of the deadlock and fix that, instead of
trying to revert the self-ID-complete handler to a tasklet.
</pre>
            </blockquote>
          </blockquote>
        </blockquote>
        <pre wrap="">


..

</pre>
      </blockquote>
      <br>
      <br>
    </div>
    <br>
  </body>
</html>

--------------080502020908040402050001--




