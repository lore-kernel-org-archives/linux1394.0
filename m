From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Simple keyboard send app is looping...
Message-ID: <NDBBLGIKBJENLAMOLFHGAENJBAAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030122143402.A5117@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 22 14:42:05 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Dan & Travis,
   Thanks for the responses. They are helpful. I am hesitant to actually try
and do this little project, as I am not a programmer, but to me it seems
like a pretty straight forward outgrowth of your recent threads.

   On the pro-audio side of Linux, the last year has been pretty exciting
with the emergence of a technology called 'Jack'. Jack is essentially a
audio connection kit that allows different applications, such as hard disk
recorders and soft synths, to talk to each other in a low-latency manner. If
you're interested, you can check it out at http://jackit.sourceforge.net/

   One of the essential ideas behind Jack and the way that Jack applications
are written is that they all agree to operate on a basis where they will
supply streams of audio at a known rate and a known buffer size. The rate is
based on clocks that come from sound cards. I use some higher end cards from
RME, but it works with Sound Blaster also. Actually, it works with Alsa, so
anything supported by Alsa is capable of using Jack.

   My current studio is using two PCs and I stream data between them using
an optical technology called ADAT. This is great, except it's fiber so you
have to be careful of the cables, and it's expensive buying $500 sound
cards. Mostly they cost more than the computer these days.

   I have gotten quite interested in the idea of turning a 1394 adapter into
a 'virtual sound card' so that Jack applications, like soft synths, could
exist on a second PC, and they could stream their audio back to a main audio
workstation. This would potentially allow me to set up a network of PC, even
just laptops for saving on space and noise, and do some really interesting
things. For instance, I might stream audio, through Jack, and over 1394, to
a second PC, process the audio on that PC using a reverb application, and
then stream it back to the main DAW when it's ready. I currently run Jack
with about 5-6mS of latency which works very well with my hardware and is
still fast enough that you do not notice the delay when playing, listening
or recording.

   Transmission would be isochronous packets of fixed sizes, comprising
either a full 5-6mS worth of 24-bit, 44.1K audio in one packet, or broken
into smaller pieces to load balance the 1394 bus a bit better.

   To my simple mind, doing this wouldn't be too much more difficult than
linking two sample programs - The sample Jack client that knows how to send
and receive data, and a program very similar to what Travis and you have
been discussing. On the Transmit end Jack would get the audio from somewhere
(doesn't matter to me) and give me a buffer at a known rate. I'd transmit
this to the other end via 1394 and hand it back to Jack. Jack would send it
to the app that needs it. (Does matter to me.) ((There is a GUI app called
qjackconnect that allows you to hook up audio inputs and outputs on the
screen, so I'd just start by using that.))

   For those of you interested in this sort of stuff, and Linux Pro Audio in
general, one of the best rags in this area is Sound on Sound, which in their
February has done a large write up on lots of Linux-based Pro Audio apps.
Check it out if you're interested.

   Anyway, that's what I'd like to do. Maybe someone out there would like to
work on this with me? I've got a network of Linux machines, all hooked up
with 1394, but not doing much, so I can test. I'd actually like to do a
little coding too, but wouldn't step between a real programmer and her
keyboard should she (well, I'll accept guys too) want to help.

   Comments warmly appreciated.

Cheers,
Mark



> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Maas
> Sent: Wednesday, January 22, 2003 11:34 AM
> To: Mark Knecht
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: Re: Simple keyboard send app is looping...
>
>
> Hi Mark -
>
> >    In the streaming case, assume that I must have the lowest latency
> > possibly. My goal being that I must get the data to the other
> machine in as
> > close to real-time as possible. How do I start the transmit operation?
> > Should I use a value of 1 for prebuffer packets?
>
> The two most effective ways to reduce transmission latency are:
>
> 1. Use a small buffer - i.e. a small value for "buf_packets" in
> raw1394_xmit_init(). The only problem with a small buffer is that it
> makes underflow more likely. I recommend starting at a value around
> 5-10 - which will probably cause underflows - and then try higher
> values until you stop seeing underflows.
>
> (raw1394 notifies you of a buffer underflow by passing a non-zero
> value of "dropped" to your packet handler)
>
> "buf_packets" is in units of isochronous packets. There are 8000
> packets per second, so your maximum latency will be approximately:
> buf_packets * 0.125 milliseconds
>
> e.g. with buf_packets = 100 the maximum latency would be 12.5 msec.
>
> Note that the OHCI card internally buffers a couple (1-3) packets, so
> the maximum latency you would actually see is more like
> (buf_packets+3)*0.125 msec
>
> 2. Set "irq_interval" to a small value (1 is good).
>
> Prebuffer doesn't really matter. In fact, I recommend setting
> prebuffer equal to buf_packets, so that the entire buffer is queued
> before transmission starts. Otherwise you'll underflow
> immediately. (in a streaming application, usually the buffer should
> remain *almost full* at all times)...
>
>
> Low-latency reception is easy - just set irq_interval to 1 in
> raw1394_iso_recv_init().
>
> Regards,
> Dan
>
>
> -------------------------------------------------------
> This SF.net email is sponsored by: Scholarships for Techies!
> Can't afford IT training? All 2003 ictp students receive scholarships.
> Get hands-on training in Microsoft, Cisco, Sun, Linux/UNIX, and more.
> www.ictp.com/training/sourceforge.asp
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>




