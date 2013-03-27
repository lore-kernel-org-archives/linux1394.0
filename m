Message-ID: <5152FB40.4090801@kabelmail.de>
Date: Wed, 27 Mar 2013 14:59:28 +0100
From: Ralf Moder <ralf.moder@kabelmail.de>
MIME-Version: 1.0
Subject: Fwd: Re: function call fw_iso_resource_mange(..) (core-iso.c)
	doesnotreturn
References: <5152FAEA.9080205@kabelmail.de>
In-Reply-To: <5152FAEA.9080205@kabelmail.de>
Content-Type: multipart/alternative;
	boundary="------------030108070304060601090307"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------030108070304060601090307
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit



	

	

	

	

Am 21.03.2013 15:00, schrieb Ralf Moder:
> Am 12.03.2013 15:18, schrieb Stefan Richter:
>> On Mar 12 Ralf Moder wrote:
>>> Other tests have shown that even the own workqueue is not enough.
>>> The deadlock also occurs here.  Not nearly as  often, but it happens.
>>> Only with the tasklet can I yet be sure that the deadlock does not occur.
>>>
>>> But why does the workqueue not work? Here an idea:
>>> After a bus reset, the self-id-handler (bus_reset_work) called.
>>> Among other things at_context_flush() is called, which ensures that unsent
>>> packets are sent.
>> It does not send unsent requests.  It cancels unsent requests.
>> (Transaction is completed with RCODE_GENERATION.)
>>
>> AFAIU the deadlock is when the transaction is never completed at all.
>> (Of course in theory, all transactions are eventually completed.)
>>
>>> But  what happens when bus_reset_work() after the at_context_flush() is
>>> interrupted by a lock_request (e.g. alloc bandwidth) and if this
>>> lock_request is interrupted by a bus reset again, so that the packet
>>> could not be sent?
>>>
>>> The self-id-complete interrupt occurs but since bus_reset_work() has not
>>> yet gone through completely, it can not be hooked again in the work queue,
>>> so that the lock_request () is never sent.
>> "queue_work(fw_workqueue, &ohci->bus_reset_work)" does enqueue
>> bus_reset_work (IOW will make this work "pending") regardless whether a
>> worker thread is still working on ohci->bus_reset_work or not.
>>
>> [Since fw_workqueue is non-reentrant, execution of this newly queued work
>> is deferred until after the currently running work of the same instance is
>> finished.  In "non-non-reentrant" workqueues, the work instance could be
>> executed immediately in parallel on another CPU.  In kernel 3.7, all
>> workqueues were changed to be non-reentrant.  fw_workqueue has already
>> been marked non-reentrant in kernel 3.0, i.e. before the self-ID-complete
>> hander was converted from tasklet to worklet in kernel 3.2.]
>>
>> While a work is "pending", another attempt to queue it will return false
>> ( == zero) and not change the state of the work.  In this regard a worklet
>> is like a tasklet:  Multiple queueing attempts /before/ the worklet or
>> tasklet is being acted upon will result in this worklet or tasklet to be
>> acted upon just once, not multiple times.
>>
>> But regardless whether queue_work() returned true or false, the
>> work /will/ be executed after queue_work() returned.  In this sense, the
>> first, second, third, and last call in a rapid series of calls to
>> queue_work() are equally successful.
> You're  right.
> I  wrote a small  kernel module  (without firewire stuff)that  thefunctionalitydescribed
> by you  confirmed  on our  target  (with  ppc  cpu).But in the firewire driver it still  happens  in some circumstances  
> (which  we do not know)  that  bus_reset_work() is  no longer  enqueued into  fw_workqueue
> (queue_work() always  returns 0  for each further  bus reset).In the case  of 0  another instance
> of bus_reset_work()should  wait  in the  workqueue  to its  execution  ("pending").For  debug  
> purposes  i have started a  kernel  thread  that calls  in the case  of  "queue_work  () == 0"  cancel_work_sync(&  bus_reset_work):
>
> int selfid_thread(void *parameter)
> {
>     int bret;
>     struct work_struct *work = (struct work_struct*)parameter;
>     while(!kthread_should_stop()) {
>         down(&selfid_sem);
>         bret = cancel_work_sync(&work);
>         printk("selfid_thread()  bret = %d\n", bret);
>         if (selfid_stop_thread != 0) {
>             break;
>         }
>     }
>     complete_and_exit(&thread_exit, 0);
>     return 0;
> }
>
> In case  of  queue_work  () == 0  I give up  selfid_sem:
>
> ....
>
> log_irqs(ohci, event);
>
>     if (event & OHCI1394_selfIDComplete) {
> //         tasklet_schedule(&ohci->bus_reset_tasklet);
>         ret = queue_work(fw_workqueue, &ohci->bus_reset_work);
>         if(ret == 0) {
>             printk("ret = %d\n", ret);
>             up(&selfid_sem);
>         }
>     }
>
>     if (event & OHCI1394_RQPkt)
>
> ....
>
> And the result:cancel_work_sync(&work) returns 0. 0 means, that bus_reset_work was not pending.Because
> i've  also installed printks in  bus_reset_work(),  I can be sure  that  bus_reset_work()  
> has not been called  in the time between
>
> up(&selfid_sem);
>
> and
>
> bret = cancel_work_sync(&work);
>
> But why  can queue_work()  no longer enqueuebus_reset_work()  in  fw_workqueue?
> Can it be  that  we might be looking  at the wrong place?Perhaps the deadlock is  not
> the fault of  the  firewire  driver  but  of the  workqueue itself?In my  test  module  queue_work()
> is called  from  kernel  context,  but  in the  firewire  driver  queue_work  ()is called    
> from  interrupt  context.  Maybe that's  the key difference.Incidentally,  other  instances can  still  
> enqueuefunctions  intofw  workqueue.  The  queue  is not  quite dead.

However,  all other  usingqueue_delayed_work()  instead of queue_work().Perhaps  this difference is  also still  important?

>
>
>> [...]
>>> Since the tasklet seems to work without problems but because of the
>>> TSB41BA3DI we are forced to use ohci_read_phy_reg(), here's a question:
>>> Would it be possible the mutex_lock() in ohci_read_phy_reg() (and thus in
>>> ohci_update_phy_reg()) to be replaced by a spinlock, so that the function
>>> can be used even in a tasklet?
>> It would require to remove msleep() from read_phy_reg() and
>> write_phy_reg(), and maybe to increase the maximum number of for loop
>> iterations from the current 103 to something more.
>>
>> Or add a "bool can_sleep" call parameter to the PHY register accessors and
>> then do the msleep conditionally on can_sleep, and change all users to
>> set the can_sleep parameter according to their execution context.
>>
>> Either way, non-sleeping PHY register access is less likely to succeed and
>> is at the same time unfriendly to processing latency and bandwidth of the
>> whole system.
>>
>> We should better find the cause of the deadlock and fix that, instead of
>> trying to revert the self-ID-complete handler to a tasklet.
>
> Regards,
> Ralf Moder
>
>
> ------------------------------------------------------------------------------
> Everyone hates slow websites. So do we.
> Make your web apps faster with AppDynamics
> Download AppDynamics Lite for free today:
> http://p.sf.net/sfu/appdyn_d2d_mar
>
>
> _______________________________________________
> mailing listlinux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

Regards,

Ralf Moder





--------------030108070304060601090307
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=ISO-8859-1">
  </head>
  <body bgcolor="#FFFFFF" text="#000000">
    <br>
    <div class="moz-forward-container">
      <table class="moz-email-headers-table" border="0" cellpadding="0"
        cellspacing="0">
        <tbody>
          <tr>
            <th nowrap="nowrap" valign="BASELINE" align="RIGHT"><br>
            </th>
            <td><br>
            </td>
          </tr>
          <tr>
            <th nowrap="nowrap" valign="BASELINE" align="RIGHT"><br>
            </th>
            <td><br>
            </td>
          </tr>
          <tr>
            <th nowrap="nowrap" valign="BASELINE" align="RIGHT"><br>
            </th>
            <td><br>
            </td>
          </tr>
          <tr>
            <th nowrap="nowrap" valign="BASELINE" align="RIGHT"><br>
            </th>
            <td><br>
            </td>
          </tr>
        </tbody>
      </table>
      Am 21.03.2013 15:00, schrieb Ralf Moder:<br>
      <blockquote cite="mid:514B127F.9070209@kabelmail.de" type="cite">
        <meta content="text/html; charset=ISO-8859-1"
          http-equiv="Content-Type">
        <div class="moz-cite-prefix">Am 12.03.2013 15:18, schrieb Stefan
          Richter:<br>
        </div>
        <blockquote cite="mid:20130312151800.4680377f@stein" type="cite">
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
queue_work() are equally successful.</pre>
        </blockquote>
        <pre><span id="result_box" class="short_text" lang="en"><span class="hps">You're</span> <span class="hps">right. </span></span><span id="result_box" class="" lang="en"><span class="hps">
I</span> <span class="hps">wrote a small</span> <span class="hps">kernel module</span> (without firewire stuff) <span class="hps">that</span> <span class="hps">the </span></span><span id="result_box" class="" lang="en"><span class="hps"><span id="result_box" class="" lang="en"><span class="hps">functionality </span></span>described 
by you</span> <span class="hps"></span><span class="hps">confirmed</span> <span class="hps">on our</span> <span class="hps">target</span> <span class="hps atn">(</span><span class="">with</span> <span class="hps">ppc</span> <span class="hps">cpu</span><span class="">)</span><span class="">.</span></span><span id="result_box" class="" lang="en"><span class="hps">But in the firewire driver it still</span> <span class="hps">happens</span> <span class="hps">in some circumstances</span> 
<span class="hps atn">(</span><span>which</span> <span class="hps">we do not know</span><span>)</span> <span class="hps">that</span> <span class="hps">bus_reset_work</span><span class="hps">() is</span> <span class="hps">no longer</span> <span class="hps">enqueued into</span> <span class="hps">fw_workqueue
(</span></span><span id="result_box" class="" lang="en"><span class="hps"><span id="result_box" class="" lang="en"><span class="hps">queue_work</span><span class="hps">() always</span> <span class="hps">returns 0</span> <span class="hps alt-edited">for each further</span> <span class="hps">bus reset</span></span>)</span><span class="">.</span></span><span id="result_box" class="" lang="en"><span class="hps"><span id="result_box" class="" lang="en"><span class="hps">In the case</span> <span class="hps">of 0</span> <span class="hps">another instance 
of bus_reset_work</span>() <span class="hps">should</span> <span class="hps">wait</span> <span class="hps">in the</span> <span class="hps">workqueue</span> <span class="hps">to its</span> <span class="hps">execution</span></span></span><span class="hps"> ("pending").</span></span><span id="result_box" class="" lang="en"><span class="hps">For</span> <span class="hps">debug</span> 
<span class="hps">purposes</span> <span class="hps">i have started a</span> <span class="hps">kernel</span> <span class="hps">thread</span> <span class="hps">that calls</span> <span class="hps">in the case</span> <span class="hps">of</span> <span class="hps">"queue_work</span> <span class="hps">() == 0"</span> <span class="hps">cancel_work_sync</span><span class="hps atn">(</span><span class="">&amp;</span> <span class="hps">bus_reset_work</span><span class="">):</span></span></pre>
        <pre><span id="result_box" class="" lang="en"><span class=""></span></span></pre>
        <span id="result_box" class="" lang="en"><span class=""><br>
            <font face="Helvetica, Arial, sans-serif">int
              selfid_thread(void *parameter)<br>
              {<br>
              &nbsp;&nbsp;&nbsp; int bret;<br>
              &nbsp;&nbsp;&nbsp; struct work_struct *work = (struct
              work_struct*)parameter;<br>
              &nbsp;&nbsp;&nbsp; while(!kthread_should_stop()) {<br>
              &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; down(&amp;selfid_sem);<br>
              &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; bret = cancel_work_sync(&amp;work);<br>
              &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; printk("selfid_thread()&nbsp; bret = %d\n", bret);<br>
              &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; if (selfid_stop_thread != 0) {<br>
              &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; break;<br>
              &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; }<br>
              &nbsp;&nbsp;&nbsp; }<br>
              &nbsp;&nbsp;&nbsp; complete_and_exit(&amp;thread_exit, 0);<br>
              &nbsp;&nbsp;&nbsp; return 0;<br>
              }</font><br>
            <br>
          </span></span>
        <pre><span id="result_box" class="short_text" lang="en"><span class="hps">In case</span> <span class="hps">of</span> <span class="hps">queue_work</span> <span class="hps">() == 0</span> <span class="hps">I give up</span> <span class="hps">selfid_sem</span></span>:</pre>
        <br>
        <font face="Helvetica, Arial, sans-serif">....<br>
          <br>
          log_irqs(ohci, event);<br>
          <br>
          &nbsp;&nbsp;&nbsp; if (event &amp; OHCI1394_selfIDComplete) {<br>
          // &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; tasklet_schedule(&amp;ohci-&gt;bus_reset_tasklet);<br>
          &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; ret = queue_work(fw_workqueue,
          &amp;ohci-&gt;bus_reset_work);<br>
          &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; if(ret == 0) {<br>
          &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; printk("ret = %d\n", ret);<br>
          &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; up(&amp;selfid_sem);<br>
          &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; }<br>
          &nbsp;&nbsp;&nbsp; }<br>
          <br>
          &nbsp;&nbsp;&nbsp; if (event &amp; OHCI1394_RQPkt)<br>
          <br>
          ....</font><br>
        <br>
        <pre>And the result: <span id="result_box" class="" lang="en"><span class="">cancel_work_sync(&amp;work) returns 0. 0 means, that bus_reset_work was not pending.</span></span><span id="result_box" class="" lang="en"><span class="hps">Because 
i</span><span class="">'ve</span> <span class="hps">also installed printks in</span> <span class="hps">bus_reset_work</span><span class="hps">()</span><span class="hps"></span><span>,</span> <span class="hps">I can be sure</span> <span class="hps">that</span> <span class="hps">bus_reset_work</span><span class="hps">()</span> 
<span class="hps">has not been called</span> <span class="hps">in the time between </span></span></pre>
        <br>
        <font face="Helvetica, Arial, sans-serif">up(&amp;selfid_sem);</font><br>
        <br>
        <pre>and</pre>
        <span id="result_box" class="" lang="en"><span class=""> <br>
            <font face="Helvetica, Arial, sans-serif">bret =
              cancel_work_sync(&amp;work);</font></span></span><br>
        <br>
        <pre><span id="result_box" class="" lang="en"><span class="hps"><span id="result_box" class="" lang="en"><span class="hps">But why</span> <span class="hps">can queue_work()</span> no longer enqueue <span class="hps">bus_reset_work</span><span class="hps">()</span> <span class="hps"></span><span class="hps"></span><span class="hps">in</span> <span class="hps">fw_workqueue</span><span class="">?</span></span>
Can it be</span> <span class="hps">that</span> <span class="hps">we might be looking</span> <span class="hps alt-edited">at the wrong place? </span></span><span id="result_box" class="" lang="en"><span class="hps">Perhaps the deadlock is</span> <span class="hps">not 
the fault of</span> <span class="hps">the</span> <span class="hps">firewire</span> <span class="hps">driver</span> <span class="hps">but</span> <span class="hps">of the</span> <span class="hps">workqueue itself? </span></span><span id="result_box" class="" lang="en"><span class="hps">In my</span> <span class="hps">test</span> <span class="hps">module</span> <span class="hps"></span><span class="hps">queue_work</span><span class="hps">() 
is called</span> <span class="hps">from</span> <span class="hps">kernel</span> <span class="hps">context</span><span>,</span> <span class="hps">but</span> <span class="hps">in the</span> <span class="hps">firewire</span> <span class="hps">driver</span> </span><span id="result_box" class="" lang="en"><span class="hps">queue_work</span> <span class="hps">() </span></span><span id="result_box" class="" lang="en"><span class="hps">is called</span>&nbsp;<span class="hps"></span> <span class="hps">
from</span> <span class="hps">interrupt</span> <span class="hps">context.</span></span><span id="result_box" class="short_text" lang="en"><span class="hps"> Maybe that's</span> <span class="hps">the key difference. </span></span><span id="result_box" class="" lang="en"><span class="hps">Incidentally,</span> <span class="hps">other</span> <span class="hps">instances can</span> <span class="hps">still</span> <span class="hps">
enqueue </span></span><span id="result_box" class="" lang="en"><span class="hps"><span id="result_box" class="" lang="en"><span class="hps">functions</span></span></span> <span class="hps">in</span>to <span class="hps">fw</span> <span class="hps">workqueue</span><span>.</span> <span class="hps">The</span> <span class="hps">queue</span> <span class="hps">is not</span> <span class="hps">quite dead.</span></span></pre>
      </blockquote>
      <pre><span id="result_box" class="short_text" lang="en"><span class="hps">However,</span> <span class="hps"></span><span class="hps">all other</span> using <span class="hps">queue_delayed_work</span><span class="hps">()</span><span class=""> instead of queue_work(). </span></span><span id="result_box" class="short_text" lang="en"><span class="hps">Perhaps</span> <span class="hps">this difference is</span> <span class="hps">also still</span> <span class="hps">important?</span></span></pre>
      <blockquote cite="mid:514B127F.9070209@kabelmail.de" type="cite">
        <pre><span id="result_box" class="" lang="en"><span class="hps">

</span></span></pre>
        <blockquote cite="mid:20130312151800.4680377f@stein" type="cite">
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
        <br>
        <pre>Regards,</pre>
        <pre>Ralf Moder</pre>
        <br>
        <fieldset class="mimeAttachmentHeader"></fieldset>
        <br>
        <pre wrap="">------------------------------------------------------------------------------
Everyone hates slow websites. So do we.
Make your web apps faster with AppDynamics
Download AppDynamics Lite for free today:
<a moz-do-not-send="true" class="moz-txt-link-freetext" href="http://p.sf.net/sfu/appdyn_d2d_mar">http://p.sf.net/sfu/appdyn_d2d_mar</a></pre>
        <br>
        <fieldset class="mimeAttachmentHeader"></fieldset>
        <br>
        <pre wrap="">_______________________________________________
mailing list <a moz-do-not-send="true" class="moz-txt-link-abbreviated" href="mailto:linux1394-devel@lists.sourceforge.net">linux1394-devel@lists.sourceforge.net</a>
<a moz-do-not-send="true" class="moz-txt-link-freetext" href="https://lists.sourceforge.net/lists/listinfo/linux1394-devel">https://lists.sourceforge.net/lists/listinfo/linux1394-devel</a>
</pre>
      </blockquote>
      <br>
      <pre>Regards,</pre>
      <pre>Ralf Moder</pre>
      <br>
      <br>
    </div>
    <br>
  </body>
</html>

--------------030108070304060601090307--




