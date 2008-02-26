Message-ID: <47C3C285.1000307@ampex.com>
Date: Mon, 25 Feb 2008 23:40:53 -0800
From: Li Juen Hwang <lwen@ampex.com>
MIME-Version: 1.0
Subject: Re: issue with a repeater (was Re: [PATCH] ieee1394: nodemgr: fix
	leak of struct csr1212_keyval)
References: <tkrat.37945da3d080e083@s5r6.in-berlin.de>
	<47BFDBEC.9060104@ampex.com> <47C03F52.3090307@s5r6.in-berlin.de>
In-Reply-To: <47C03F52.3090307@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net



Thanks for the reply.
Just give an update on this issue.
The problem is very likely that the cables entering and exting repeater
made by our customer is faulty. The shield of the cable is not connected
to the ground pin (#2 for 6-pin connector) so is not properly grounded,
which could cause signal dis-integrity by getting lots of noise during
data transmission.
Thank you very much for your help.



Li-Juen





Stefan Richter wrote:

> Li Juen Hwang wrote:
>
>> Our customer added a Firewire 400 repeater (made by Gefen)
>
>
> From the looks of the enclosure, this is a rebranded IOI repeater.
> FWIW, I have an IOI FireWire 800 repeater and that works perfectly.
>
> Anyway; all FireWire repeaters use off-the-shelf PHYs, so any brand 
> and model should be fine.
>
>> between the responder (our product, behaved like a disk) and the
>> requester (a dual-core laptop) to increase the cable length. Then on
>> responder side, we started to see 'receive buffer(GRF) empty' errors.
>> (i.e. the responder got receive interrupt from 1394 link chip
>> (TSB12V32 made by TI) but no packet is available in the receive buffer)
>> When there are a bunch of 'GRF empty's on responder side, the 
>> requester side start to see data lost via DMA.
>>
>> There are 3 opening connectors on this repeater, 2 were used by 
>> requester and responder. When we connected the 3rd one to a bus analyzer
>> to diagnose the problem, we saw just a few 'GRF empty' (1 to 4) and the
>> request side did not lose any data.
>>
>> Here are my questions:
>> 1. What is a normal way to increase cable lenght?
>
>
> Create an additional cable hop by inserting an additional node of any 
> type (repeater/hub, disk, PC...; any node with two or more ports).
>
>> 2. Is repeater ususally used to increase the cable length? If not, 
>> what is the condition to use repeater?
>
>
> Just make sure that
>   - individual cable lengths don't exceed 4.5m (this length applies to
>     cable assemblies according to the IEEE 1394/ 1394a reference
>     design),
>   - all nodes are sufficiently powered, especially if you use bus power.
>
>> 3. Based on the information provided, is it possible for some one to 
>> figure out why the 'GRF empty' were greatly reduced when bus analyzer
>> was connected to the repeater?
>
>
> I have no idea.





