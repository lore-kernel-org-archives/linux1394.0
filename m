Message-ID: <4902E075.1080108@joow.be>
Date: Sat, 25 Oct 2008 11:01:41 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: iso in juju
References: <1224264622.1465.45.camel@dcm.evryx.com>
	<48F8EACC.2060803@joow.be>	<48FB09B6.2050807@s5r6.in-berlin.de>
	<27dd34e60810241428w3f4cf43aqabe329b6c1809bdc@mail.gmail.com>
In-Reply-To: <27dd34e60810241428w3f4cf43aqabe329b6c1809bdc@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: David Moore <dcm@mit.edu>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> On Sun, Oct 19, 2008 at 3:19 AM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
>> BTW, I was wondering if direct firewire-cdev access, alternatively to
>> going through libraw1394, would make sense in libiec61883.  In any case,
>> an IEC 61883 layer with minimal dependencies would certainly be
>> interesting for migrating FFmpeg (libavformat) from dv1394 to juju.  So
>> much to do, so little time...
> 
> Even more interesting is a kernel module for IEC 61883 so that DV and
> MPEG-2 can be supplied through V4L2., There are already other devices
> supplying these formats through V4L2, may as well unify the interface.
> 
There might be something to be said for a shift of some functionality 
back to kernel space.

What I notice these days is that different host controllers require 
vastly different buffer settings to operate correctly. One common 
denominator is that there is one group of controllers that seems to have 
issues with long DMA programs. Not necessarily with large payload 
buffers though. It seems as if there is no issue with the data spanning 
a large memory range, but DMA programs shouldn't.

Summary: My observation is that smaller DMA programs work more reliably 
on some host controllers (e.g. NEC uPD72874).

In the next text a clear distinction should be made between the DMA 
program (linked list of descriptors) and the payload buffer (the audio 
buffer in this case).

My current solution to this is using a smaller amount of buffers such 
that the DMA program is shortened. However this results in more tight 
deadlines to prevent overruns, and those are not very easy to meet in 
userspace. Normally one would increase the audio buffer size to lower 
these timing requirements, but for firewire devices the requirements are 
set by the minimum of the DMA program and the audio buffer size.

For example:
An audio buffer size of 1024 frames at 48kHz is approximately 23ms long. 
This means that in a 'normal' audio interface one would have to provide 
a new audio buffer every 23ms. If you divide the buffersize by two, you 
will have to supply the data twice as fast (note: not on average, but 
worst-case). This is fairly easy to achieve with current stock kernels.

For firewire, things are a bit different: Suppose you have a card that 
only works reliably with a DMA program size of e.g. 64 descriptors 
(=packets). The program has to be updated before it is completed since 
otherwise data loss will occur. Therefore after 32 descriptors have been 
used, you update them while the next 32 are used ('dual-buffer style'). 
Effectively this means that userspace has to wakeup at a rate of 32 
packets, or 4ms. This is not possible with a stock kernel, and 
increasing audio buffer size doesn't help. This means that on some OHCI 
cards, dropouts are not avoidable.

The only solution I see is to move the update of the DMA program to 
kernel space, where timing is better. The ideal situation would be where 
a complete buffer of 'payload' can be provided/read by userspace without 
correlation to the number of descriptors in the DMA program. Something 
that allows the following behavior:

(example for receive)
Note: X is the number of bytes needed for one buffer of audio frames (= 
  overhead + nb_samples * nb_channels * bytes_per_sample)
N is the number of audio buffers used (N=2 is a dual-buffer scheme)

 From userspace:
* Request the max DMA program size to be 64
* Inform the kernel to allocate a payload buffer of N*X bytes
* Request to be woken after X bytes have been received

The kernel space then updates the DMA program as required in the 
interrupt handler/tasklet. It updates the DMA address pointers that 
point to the large data buffers allocated. This way the stringent timing 
  is kept only in kernelspace. Userspace doesn't have to know about this.

The current raw1394 implementation is close to this, except for the fact 
that the size of the data buffer is linked to the number of DMA 
descriptors (as far as I can see).

As far as I can tell, this problem is worse for juju, since userspace 
has to provide the DMA programs themselves.

What are the thoughts on this?

Greets,

Pieter



