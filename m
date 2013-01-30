Message-ID: <510919A2.7070207@kabelmail.de>
Date: Wed, 30 Jan 2013 14:01:22 +0100
From: Ralf Moder <ralf.moder@kabelmail.de>
MIME-Version: 1.0
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotreturn
References: <c02e484bcacc4470b31803d6455453b7@kabelmail.de>
	<20130127165647.0b80d1e4@stein>
In-Reply-To: <20130127165647.0b80d1e4@stein>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Am 27.01.2013 16:56, schrieb Stefan Richter:
> Not sure whether the following information ever made it to the list,
> probably not.
>
> On Dec 17 ralf.moder@kabelmail.de wrote:
>> I see neither a AT-req interrupt nor a AT-resp interrupt in case of failure.
>> What i see is a bus reset after calling fw_iso_resource_manage(..). In the
>> good case (bandwidth allocation successful), i didn't see this bus reset.
>> Is it possible, that a bus reset at wrong time can cause this failure?
>> Perhaps wrong handling of such a bus reset? Or fw_send_request(..) don't
>> recognize this bus reset (generation change)?
>>
>>   Ralf Moder
> By seeing bus reset, do you mean you observe this bus reset with the bus
> analyzer, or/and do you also get a subsequent self-ID-complete interrupt
> in firewire-ohci?
Yes to all. If the deadlock occurs, i see a bus reset with our bus 
analyzer and get a self-ID-complete interrupt.
>
> The self-ID-complete handler (bus_reset_work) processes all outbound
> requests for which we didn't receive an AT-req interrupt already, hence
> this *should* prevent the kind of hang that you are seeing.  (This flushing
> of unsent requests was implemented by Clemens Ladisch in the linux
> v2.6.28-rc1 commit 82b662dc4102 "firewire: ohci: flush AT contexts after
> bus reset for OHCI 1.2.)
>
>>    Von: stefanr@s5r6.in-berlin.de
>>   Gesendet: 17.12.2012 08:00
>>   An: ralf.moder@kabelmail.de
>>   Kopie: linux1394-devel@lists.sourceforge.net
>>   Betreff: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotreturn
>>
>>   On Dec 17 ralf.moder@kabelmail.de wrote:
>>   > Well, that is possible (and i will test it today) but not very probably
>>   > because with the same hardware but kernel 2.4.31 and old firewire stack
>>   > (ieee1394) we never had such problems.
>>   >
>>   > Ralf Moder
>>   > Von: stefanr@s5r6.in-berlin.de
>>   > Gesendet: 14.12.2012 20:18
>>   > An: muadib1968@kabelmail.de
>>   > Kopie: linux1394-devel@lists.sourceforge.net
>>   > Betreff: Re: function call fw_iso_resource_mange(..) (core-iso.c) does notreturn
>>   >
>>   > On Dec 14 Ralf Moder wrote:
>>   > > Actual kernel version: 3.4.10
>>   > [...]
>>   > > wait_for_completion [...] never returns in case of failure. A bus reset
>>   > > at a bad moment was my first suspicion but a firespy trace from all lock
>>   > > requests looks good. For every lock request there is also a lock response.
>>   >
>>   > But are there also AT-req and AR-resp interrupts issued by the local link
>>   > layer controller? IIRC the drivers rely on receiving those.
>>
>>   Notably, missing AT-req would hang fw_run_transaction(), again IIRC.
>>
>>   > OTOH certain
>>   > buggy LLCs (the JMicron ones) occasionally drop into the state in which
>>   > they don't send DMA related interrupts anymore, and thereby block our
>>   > kernel threads indefinitely.
>>
>>   The older kernel drivers did not hang in this way, nor did the newer
>>   kernel drivers up until some point. Earlier, the drivers observed a
>>   time-out and retracted packets from the outgoing DMA queue which had
>>   already been made visible to the LLC. Now, we never do that but wait for
>>   the LLC to generate an AT-req event. (Exception: bus_reset_work() drains
>>   packets from the two AT queues without AT-req/resp events.) This change
>>   was done because the former strategy lacked synchronization between CPU
>>   and PCI device. So we traded race condition against DoS.
>>
>>   However; first let's see whether you get interrupts.
>>   --
>>   Stefan Richter
>>   -=====-===-- ==-- =---=
>>   http://arcgraph.de/sr/
>>
>>   ------------------------------------------------------------------------------
>>   LogMeIn Rescue: Anywhere, Anytime Remote support for IT. Free Trial
>>   Remotely access PCs and mobile devices and provide instant support
>>   Improve your efficiency, and focus on delivering more value-add services
>>   Discover what IT Professionals Know. Rescue delivers
>>   http://p.sf.net/sfu/logmein_12329d2d
>>   _______________________________________________
>>   mailing list linux1394-devel@lists.sourceforge.net
>>   https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>





