Mime-Version: 1.0 (Apple Message framework v752.2)
In-Reply-To: <200607252341.k6PNfhIn016798@auster.physics.adelaide.edu.au>
References: <200607252341.k6PNfhIn016798@auster.physics.adelaide.edu.au>
Message-Id: <CA698356-24B4-41D0-A3F5-4E3C94026D20@dasice.com>
From: Dave <linux1394-devel@dasice.com>
Subject: Re: Raw1394 1394b 800Mbit/s Speed limitation?
Date: Wed, 26 Jul 2006 20:33:06 -0400
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Friends,

I tried multi-channel iso transmit with kernel 2.6.15 and libraw1394  
1.2.1
With libraw 1.2.0, I was only unable to run 2 channels of length  
2048.  I would start
the first channel and when I started the second one of the two would  
fail.  (Earlier
I was using length 4096, if I can use multiple channels, I would  
rather use length 2048).

Typically the failure behavior was either the second channel would  
hang as soon as
it was started, or occasionally would transmit for a few seconds and  
then hang.

After patching to libraw1394 1.2.1, I was able to run 2 channels more  
reliably, but upon
adding a third, I experienced the hanging behavior again. This is a  
good start, but I think
there is more missing.  My feeling is still that there is something  
goofy with the PCI
bridge between the card and the PCI-X bus.  I am going to buy a new  
IEEE 1394b card
(with one link layer chip) and see if that works better.

I got a chance to try Kernel 2.6.17.7 today, with the libraw1394  
1.2.1.  There was no change
I could find in the behavior between 2.6.15 and 2.6.17.7.

As to the idea of Asynchronous streams, I am intrigued with their use  
if they are more reliable.
Part of my reluctance to use them is the fact that the application  
that I am trying to get working
is a multicasting application.  I want to multicast data over the  
IEEE1394 bus to multiple computers simultaneously.
I really have 4 logical streams, each being 16 MB/s in width.  Thus,  
isochronous seems to be a good
solution.  In order to use asynchronous packets, I really need to  
have broadcast mode working
properly.  Is this a good application of the Asynchronous streaming  
support built-into libraw1394?

Another related question - as far as I can tell by looking at the  
kernel code, it does not
appear that there is any way of changing the speed code of  
asynchronous broadcasts.  The only
function that I could find (with my limited understanding) seemed to  
have a logical statement
that excludes broadcasts.  Indeed, when I do an asynchronous  
broadcast (Node id = 63) I find
that with verbose logging turned on the kernel reports speed code = 0  
for that packet.

Is this meaning that it actually is sending at 100 mbit/sec?  How to  
I ensure the asynchronous broadcasts
will fill the 64 MB/s requirement that I need (4 channels of 2048  
bytes * 8000 packets/sec)?
  It seems that there should be enough bandwidth there if there is  
nothing else on the bus (there isn't).

I coded up a test application today, but it did not seem that I was  
getting maximum throughput.  However,
unlike the isochronous transmit, I was able to open and send 4  
channels simultaneously.  I calculated
that the bandwidth that each channel sent was only the order of  4 MB/ 
sec or so, which is a total of only
16 MB/sec.  Electrically, the only thing that the card port is  
plugged into is this hub:
http://www.nitroav.com/product/113/

Which should be IEEE1394b compliant.  The results are the same with  
nothing plugged into the port.

Dave.




On Jul 25, 2006, at 7:41 PM, Jonathan Woithe wrote:

>> Jonathan Woithe wrote:
>>>> BTW, some people reported that IT has been broken since Linux  
>>>> 2.6.13.
>>>> Linux 2.6.12 was the last kernel that worked for them. Nobody  
>>>> hunted
>>>> this bug down yet.
>>>
>>> FYI Iso transmit seems to work fine for me under 2.6.16 and  
>>> 2.6.17, and I
>>> *think* it's been ok even earlier than that.  I use it regularly  
>>> as part of
>>> driver development for a firewire audio interface I'm working on in
>>> collaboration with the freebob guys.  However, one thing I did  
>>> notice very
>>> early on was that iso transmit was unreliable when using  
>>> libraw1394 1.2.0.
>>> Upgrading to version 1.2.1 fixed this for me.
>>
>> Thanks, this is valuable information. As far as I can see from the
>> sources, 2.6.13...2.6.17 should work the same with respect to
>> isochronous transmission. Maybe the cause of the reports was  
>> related to
>> libraw1394 or there are driver problems with specific OHCI chips.
>
> I seem to recall seeing something somewhere that the raw1394 kernel  
> API was
> tweaked at some point and that this required a minor change to  
> libraw1394
> (which was in libraw1394 1.2.1).  However, this all occurred right  
> around
> the time I started to get involved so I am not completely certain  
> of the
> details.  In any case, I notice the following libraw1394 log  
> entries which
> seem consistent with this view of events.
>
>   ----
>   r160 | ddennedy | 2005-07-04 13:34:22 +0930 (Mon, 04 Jul 2005) |  
> 3 lines
>
>   Fix raw1394_iso_xmit_write() to work with recent kernel change to  
> raw1394
>   to fix bug with stalling on buffer underrun.
>
>   ----
>   r159 | ddennedy | 2005-07-04 12:30:50 +0930 (Mon, 04 Jul 2005) |  
> 1 line
>
>   add sanity check to queuing of packets in rawiso xmit
>
> Regards
>   jonathan




