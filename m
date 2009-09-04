Message-ID: <4AA144D1.7030109@cam.ac.uk>
Date: Fri, 04 Sep 2009 17:48:17 +0100
From: Jonathan Cameron <jic23@cam.ac.uk>
MIME-Version: 1.0
Subject: Re: Ooops with 2.6.31-rc7
References: <4AA119A5.9000105@cam.ac.uk>
	<tkrat.c6382d44c1c0be7c@s5r6.in-berlin.de>
In-Reply-To: <tkrat.c6382d44c1c0be7c@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Jonathan Cameron wrote:
>> Attempting to get images from a camera (in coriander
>> or our own software) didn't get any, then on closing
>> (or killing) software got the following oops.  Given
>> it killed the machine I've only got what it happened
>> to be logging.  This is repeatable. I'm just building
>> a 2.6.30.5 kernel with a patch removing dual buffer
>> support (needed for this machine)
>>
>> This is repeatable across multiple reboots.
> [...]
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477157] EIP: 0060:[<f7d7f11f>] EFLAGS: 00010282 CPU: 0
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477165] EIP is at ohci_cancel_packet+0x84/0xc1 [firewire_ohci]
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477167] EAX: ffffffff EBX: f6c79e3c ECX: 00000011 EDX: f663d000
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477170] ESI: f663d000 EDI: f663d000 EBP: 00000000 ESP: f6c77cdc
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477172]  DS: 007b ES: 007b FS: 00d8 GS: 00e0 SS: 0068
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477179]  00000020 ffffffff 275b7fee f6c79e28 00000000 f663d000 00000000 f7d68841
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477185] <0> f6c77d40 ffc218b0 ffc26000 f663d080 00000246 0000ffc2 f663d030 275b7fee
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477191] <0> f663dd9c f6c77e3c 00000000 f663d000 f7d7f588 f663dd9c 00000246 f663d000
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477214]  [<f7d68841>] ? fw_core_handle_response+0x107/0x13c [firewire_core]
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477227]  [<f7d7f588>] ? at_context_transmit+0x214/0x4a1 [firewire_ohci]
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477239]  [<f7d6903f>] ? fw_send_request+0x203/0x21d [firewire_core]
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477253]  [<f7d68dea>] ? transaction_callback+0x0/0x52 [firewire_core]
>> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477267]  [<f7d690f4>] ? fw_run_transaction+0x9b/0xe6 [firewire_core]
> [...]
> 
> What if you replace
> 
> 	if (packet->payload_bus)
> by
> 	if (0)
> 
> in ohci_cancel_packet?
Machine is working fine with 2.6.30.5 and as it is in a live
experiment (which had a rather large gap this afternoon - oops)
I'll have to see if I can trigger the same behavior on a matched
machine before I can test (or wait for the active
machine to die again I guess).

The problem prior to this of it failing to get any frames also bothers
me and suggests this might be a weird side effect of a bigger problem.

Will get back to you.

Thanks as ever for your help and sorry I can't give more useful debug info,

Jonathan



