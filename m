Message-ID: <48F8C8D2.5030802@joow.be>
Date: Fri, 17 Oct 2008 19:18:10 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [ffadotrac@ffado.org: Re: [FFADO-devel] [FFADO] #78: Port FFADO
	to	the new firewire stack]
References: <20081017084916.GK13328@ltw.loris.tv>
	<48F854B7.9090809@joow.be>	<48F87FD1.8020907@s5r6.in-berlin.de>
	<48F8A597.1090105@joow.be> <48F8C162.5060508@s5r6.in-berlin.de>
In-Reply-To: <48F8C162.5060508@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> Stefan Richter wrote:
>>> This just shows once more the major problem that libraw1394's juju 
>>> backend is facing:  The libraw1394 API (towards application programs) is 
>>> lower-level than juju's kernel-to-userspace API/ABI.
>> I don't really understand what you mean here. I certainly hope I will 
>> have more direct control over the behavior of the juju stack compared to 
>> the old one.
> 
> Well, actually my comment mostly applies to asynchronous IO and resource
> management.  /dev/raw1394 gives you access to all nodes on all buses,
> with the price that clients need to monitor bus resets and scan all
> nodes themselves.  In contrast to that, a /dev/fw* file is associated
> with a node, even throughout bus topology changes.  Therefore the juju
> ABI elements are geared towards talking with a node.  For example, the
> client doesn't specify the node ID anymore to which an asynchronous
> request is directed, because the kernel keeps track of node IDs
> transparently.

A side question on that: if a bus reset happens during ISO transmit or 
receive, we are supposed to keep on transmitting/receiving on the same 
channel for at max 1 second. Meanwhile we should renegotiate the 
channels with the device and restart them. From that point on we should 
be receiving/transmitting on the new channels.

In theory this should all be done such that no packets are dropped. 
However in practice I think we can live with an resync when a busreset 
occurs.

The main thing is that it might be nice if we can modify the ISO streams 
to use a new channel without requiring a start/stop of the stream. They 
should also continue running after a bus reset if possible.

> 
> Isochronous IO is a bit different.  In raw1394's and in juju's
> kernel-to-userspace interface we deal with isochronous contexts and
> isochronous buffers.  What's to happen with the latter is described by
> the following control structures for the "enqueue IR/IT" ioctl:
>   - one struct raw1394_iso_packets as ioctl argument plus
>   - an array of struct raw1394_iso_packet_info
>     http://lxr.linux.no/linux+v2.6.27/drivers/ieee1394/raw1394.h#L125
> or respectively
>   - one struct fw_cdev_queue_iso as ioctl argument plus
>   - an array of struct fw_cdev_iso_packet
>     http://lxr.linux.no/linux+v2.6.27/include/linux/firewire-cdev.h#L378
> 
> These differ in small but maybe important details.  But as mentioned,
> these details are beyond my understanding of the ABIs.

They seem to be fairly close to how the OHCI controller DMA programs work.

> 
> [...]
>> What we require is very good control over the time instant where we are 
>> notified of new packets. Currently we can only specify a certain 
>> interval, but we don't know the absolute time instant. We therefore have 
>> to use a safety margin that is as large as the interrupt interval since 
>> we can be woken up anywhere between '0' and 'interrupt_interval' after a 
>> packet has arrived.
>>
>> What we require is that the hardware and the stack notifies us once a 
>> specific amount of payload has been received, not when a specific amount 
>> of packets have been received. Currently we can only specify the number 
>> of packets between wakeups, and that is not good enough since the amount 
>> of payload can vary between packets.
> 
> OK, this problem is on two levels:  When does the controller generate
> interrupts, and when does the kernel's interrupt handler notify the
> userspace client.
> 
> I'm not sure how suitable the ABI and the driver implementation
> currently are for this IR usage pattern, overall.
> 
>>From the hardware POV, IR interrupts are directly controlled based on
> amount of received payload in dualbuffer mode and buffer-fill mode. I'm
> afraid this type of control is ultimately not possible in
> packet-per-buffer mode if the payload varies per packet because the
> interrupt control is tied to the number of packets received.
> 
> As you certainly remember, firewire-ohci currently uses dualbuffer IR on
> OHCI 1.1 chips and packet-per-buffer IR on OHCI 1.0 chips.
Which is great.

> 
> A side question:  Does the stream format use the "sy(nc)" field of the
> isochronous packet header in an exploitable manner?
Not as far as I know.

> 
>> You have to keep in mind that a target goal for FFADO is minimal 
>> round-trip latency. This means that we want to minimize the 
>> receive->process->transmit interval, hence we need very good control 
>> over timing. We also want minimal CPU load, therefore minimal interrupt 
>> frequency. At the same time we also have to be able to align the 
>> incoming and outgoing streams.
>>
>> The most interesting receive model would be one where we can specify the 
>> amount of payload that triggers an interrupt/wakeup. Suppose we have a 
>> frame rate of 48000frames/sec. This means that on average there are 6 
>> frames per packet. However the spec uses 8 frames per packet and now and 
>> then inserts (1 out of 4) empty packets to match the rate. If the audio 
>> system uses a buffer size of e.g. 64 frames, we want to be woken as soon 
>> as there are 64 frames of payload in the buffer. This can be anywhere 
>> between 8 and 11 packets. It should then be possible to process exactly 
>> 64 frames of payload (which will be an integer number of packets), and 
>> leave the remaining packets for the next wakeup.
>>
>> For a transmit stream a similar model should be present: we should be 
>> woken once a certain amount of payload data is transmitted.
> 
> I suppose this already works.
> 
>> In most 
>> cases it's not really critical since we are usually driven by the 
>> receive stream. Nevertheless the data we write has to be 'flushed' to 
>> the device at the right time. If that's too early, we haven't written 
>> our data yet, if it's too late the card runs out of data.
>>
>> I'd think this 'flush' can be done at the time we write the data. This 
>> would eliminate the need for a transmit 'packet processed' interrupt. 
>> There is one exception to this: transmit-only scenario's where we can 
>> use the firewire wakeup timing as reference.
>>
>> A second issue is that it should be possible to modify the wakeup 
>> timing, since this is required to align the incoming and outgoing 
>> streams efficiently. Sometimes it is required to drop or add a few 
>> frames (or even packets) in order to ensure that the roundtrip latency 
>> is what we want it to be. Since dropping/adding frames will change 
>> either the transmit or the receive buffer fill, we have to be able to 
>> adjust the wakeup timing. A sidenote is that you only have the required 
>> information to calculate the correction when the streams are running, so 
>> it has to be possible to do this at runtime.
> 
> I.e. there will be very short-lived DMA programs and ad-hoc decisions by
> userspace how the next DMA program needs to look like.
That could be the case, and I'm glad juju allows this.

> 
>> Also note that we do device combining, meaning that we have multiple 
>> incoming and outgoing streams that have to be aligned.
>>
>> What I would like to implement for FFADO is the simple 2-buffer DMA model:
>>
>> The audio system uses 64 frames per 'period'. We allocate 2 periods 
>> worth of buffering on the receive side, and two on the transmit side. 
>> The transmit buffers are prefilled with zeros. We initiate streaming, 
>> both receive and transmit. The transmit buffer gets emptied by the OHCI 
>> card, the receive buffer gets filled. Once 64 frames of payload have 
>> been received, the stack wakes us. We process the frames and write the 
>> result to the transmit buffer. The write also updates the DMA program of 
>> the controller to add the new packets. We wait for the next 64 frames.
>>
>> I don't have the time to be more specific at this moment, so I hope this 
>> gives an idea of the requirements.
> 
> Thanks; I for one believe I have learned something.
Np.

Coming to think about it, an interrupt insensitive approach should also 
possible (cfr apple's coreaudio). The system uses a delay locked loop 
that locks on the periodic interrupts and is used to predict the time 
instant when sufficient data should have been received. This is then 
read from the DMA buffer, processed, and written to the transmit buffer. 
There are some advantages to this approach, mainly in the clock jitter 
and sync department. It would allow us to do the stream sync without the 
use of kernel wakeup information.

The precondition for this is that kernel space cannot require that 
program manipulations are done after a wakeup.

Greets,

Pieter



