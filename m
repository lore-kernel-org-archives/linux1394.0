Message-ID: <512B19DA.10707@kabelmail.de>
Date: Mon, 25 Feb 2013 08:59:22 +0100
From: Ralf Moder <ralf.moder@kabelmail.de>
MIME-Version: 1.0
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotreturn
References: <512726B2.1050901@kabelmail.de> <5127270B.8020505@kabelmail.de>
	<20130222193418.4752a7a0@stein>
In-Reply-To: <20130222193418.4752a7a0@stein>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Am 22.02.2013 19:34, schrieb Stefan Richter:
> On Feb 22 Ralf Moder wrote:
>>>>> Detailed investigations have revealed that:
>>>>>
>>>>> The deadlock occurs whenever several bus resets occur in rapid succession.
>>>>> The self-id-complete interrupt is therefore repeatedly triggered and
>>>>> queue_work () is called. I have now printed the return value of
>>>>> queue_work () and if this function returns 0, this leads to deadlock.
> [...]
>>> I once  changed  the  worklet  again  in  a tasklet  and  the result:
>>> the  deadlock  no longer occurs
>> I have given  now  bus_reset_work()  its own  workqueue, and  not  the global
>> "fw_workqueue".  The result: the deadlock no longer occurs.
> (Hmmm... might there be a pair of work items waiting for each other?)
>
> Which kernel version are you working with?
> How many CPU cores do you run this on?
> Which CONFIG_PREEMPT(...) option do you have set?
> Are you running a custom firewire kernel driver (not counting your
> mentioned modification to firewire-ohci)?

Our kernel version is 3.4.10. We have one CPU core. CONFIG_PREEMPT is not set.
We have our own  kernel  driver which  allocates  the  bandwidth  and  the  channel using fw_iso resource_manage(..).


Ralf Moder





