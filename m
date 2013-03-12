Message-ID: <513EEAF8.2050807@kabelmail.de>
Date: Tue, 12 Mar 2013 09:44:40 +0100
From: Ralf Moder <ralf.moder@kabelmail.de>
MIME-Version: 1.0
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotreturn
References: <512726B2.1050901@kabelmail.de> <5127270B.8020505@kabelmail.de>
	<20130222193418.4752a7a0@stein> <512B19DA.10707@kabelmail.de>
In-Reply-To: <512B19DA.10707@kabelmail.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Am 25.02.2013 08:59, schrieb Ralf Moder:
> Am 22.02.2013 19:34, schrieb Stefan Richter:
>> On Feb 22 Ralf Moder wrote:
>>>>>> Detailed investigations have revealed that:
>>>>>>
>>>>>> The deadlock occurs whenever several bus resets occur in rapid succession.
>>>>>> The self-id-complete interrupt is therefore repeatedly triggered and
>>>>>> queue_work () is called. I have now printed the return value of
>>>>>> queue_work () and if this function returns 0, this leads to deadlock.
>> [...]
>>>> I once  changed  the  worklet  again  in  a tasklet  and  the result:
>>>> the  deadlock  no longer occurs
>>> I have given  now  bus_reset_work()  its own  workqueue, and  not  the global
>>> "fw_workqueue".  The result: the deadlock no longer occurs.

Other tests have shown that even the own workqueue is not enough. The deadlock also occurs here.
Not nearly as  often, but it happens.Only  with the  tasklet  can I  yet  be sure that  the  deadlock  does not occur.
But why  does the  workqueue  not work? Here an idea:
After a  bus reset, the  self-id-handler  (bus_reset_work)  called.
Among other things  at_context_flush  () is called, which  ensures that  unsent  packets are  sent.  
But  what happens when  bus_reset_work  ()  after the  at_context_flush  ()  is interrupted by a  lock_request  
(e.g. alloc bandwidth)and  if  thislock_request  is  interrupted by a  bus reset   again,  so that the  packet  could not be sent?
The  self-id-complete  interrupt  occurs  but since  bus_reset_work  ()  has not yet  gone through  completely,  
it can  not be hooked  again  in  the  work  queue,  so that the  lock_request  () is never  sent.
Can it be  that in this way  the  deadlock  is triggered,  or  made  Ia mistake  in my  thinking?
Since the tasklet seems to work without problems but because of the TSB41BA3DI we are forced to use ohci_read_phy_reg(),
here's a question:Would it be  possible  the  mutex_lock  () in  ohci_read_phy_reg  () (and  thus in  ohci_update_phy_reg  ())  
to be replaced by  a spinlock, so that the  function can be used  even in a  tasklet?

>> (Hmmm... might there be a pair of work items waiting for each other?)
>>
>> Which kernel version are you working with?
>> How many CPU cores do you run this on?
>> Which CONFIG_PREEMPT(...) option do you have set?
>> Are you running a custom firewire kernel driver (not counting your
>> mentioned modification to firewire-ohci)?
> Our kernel version is 3.4.10. We have one CPU core. CONFIG_PREEMPT is not set.
> We have our own  kernel  driver which  allocates  the  bandwidth  and  the  channel using fw_iso resource_manage(..).

Excuse me,  but  I understood  your question, unfortunately, wrong.  Of course, we  use the standard  firewire  kernel driver  without
any  modifications.  We use  only  fw_iso  resource_manage  (..)  in our own  kernel module.

>
>
> Ralf Moder
>
>
>
> ------------------------------------------------------------------------------
> Everyone hates slow websites. So do we.
> Make your web apps faster with AppDynamics
> Download AppDynamics Lite for free today:
> http://p.sf.net/sfu/appdyn_d2d_feb
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
> .
>

Ralf Moder





