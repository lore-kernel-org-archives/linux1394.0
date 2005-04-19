Message-ID: <42653884.8000706@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: memory mapped I/O / DMA for ISO streams
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 19 09:58:10 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dear 1394 addicts,

I have a question for you all:
Are there any plans or ideas regarding memory mapped I/O for ISO streams 
in the raw1394 - libraw1394 communication? I see that the ohci1394 
driver uses DMA to receive ISO buffers, but the transfer to userspace 
doesn't seem to use mmapped I/O.

I can't help but think that it would be benificial for the freebob 
driver to have such a DMA/mmap mechanism into userspace memory 
available. Mostly regarding latency and synchronisation. But maybe I'm 
wrong?

Another question: how do I do this?
I have to send and receive one or more ISO streams that are synced to a 
received ISO stream.
for example:
(the devices are multichannel audio I/O devices)
- I have a device that is sending ISO packets at a specific rate. I have 
to make sure that the PC sends exactly as much packets at exactly the 
same rate to this device.
- I have two devices that are both sending ISO packets at the same rate 
(both devices are externally synced to each other). Each device has an 
ISO stream from and to the PC.
 I have to make sure that the PC is sending both devices the correct 
amount of packets at the correct rate. (They both send the same amount 
of packets, as they are synced)
- I need to make sure that data captured at the same time instant but 
with two different devices is also 'presented' to the software as 
occuring at the same time. This means that I need some reference to 
absolute time that is the same for both ISO streams. I would rather not 
solve this with multichannel ISO receive due to the nature of the 
connection setup.
- When an overrun/underrun occurs, I have to flush the buffers (also the 
1394 buffers) because otherwise latency is introduced (and accumulated).
- It should be possible to use buffer sizes of 8 or 16 packets. With 8 
frames/packet (1 frame = 1 sample*nbchannels) and an interface running 
at 48000kHz this corresponds to a buffer latency of 1.3ms to 2.6ms. This 
is what the windows drivers achieve (we should be able to do better ;)).

I've been thinking about this sync problem for some weeks now, but I 
don't see a solution with the current API. How do I control the output rate?

Can anybody help me out with this?

Thanks,

Pieter




