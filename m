From: Bernhard Brunner <brn@iis.fhg.de>
Subject: Re: raw1394 dropping packets without notice
Message-ID: <etmngvkjvj58dlvnnk1cd0f5870kesa8d0@4ax.com>
References: <migigv48dv8fof8nab8u8jkgmjemherars@4ax.com> <3679.1057576889@www2.gmx.net>
In-Reply-To: <3679.1057576889@www2.gmx.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 03:36:11 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: a.neundorf-work@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 7 Jul 2003 13:21:29 +0200 (MEST), you wrote:

[...]
>> Ok, but from the source code I expected the overflow count to=20
>> increment when the DMA buffer gets full. This obviously doesn't=20
>=20
>I see the same here. Which value for the parameter irq_interval do you use=
 ?
>
>If you are using 1, you are in packet_per_buffer mode. In this mode I also
>don't=20
>receive all packets but the dropped counter doesn't increase=20
>In the bufferfill mode the dropped counter seems to work much better. Also
>note=20
>that the dropped counter doesn't accumulate, see libraw1394/iso.c=20
>_raw1394_iso_dropped();=20
>Now I mlock()ed my user buffers and set the thread which handles the
>firewire=20
>events to realtime scheduling (SCHED_FIFO), this helps quite good.=20
>OTOH in bufferfill mode I received all packets without mlock()ing and=20
>SCHED_FIFO, except the last two packets under certain circumstances.=20
>=20
For me, mlocking didn't change a thing because I haven't paging
problems up to now.
However it was not sufficient to change to SCHED_FIFO. You also have
to set thread priorities in the right way. I use two threads (one to
do the actual work and one to process the loop_iterate() calls) and it
only worked relyable after increasing the loop_iterate thread's
priority by one relative to the main thread.
=20
>IOW, the missing packets in bufferfill mode were exactly reproducable, in=
=20
>packet_per_buffer mode I can't predict whether or how much packets will be=
=20
>lost/missed/dropped.=20
>
It seem that this is only true, if the scheduling is done properly.=20
If I run the same program without root privilege (so the calls to
sched_setscheduler fail and all threads use SCHED_OTHER policy), the
lost packets reappear.=20=20
=20
[...]
>> >=20
>> >A very large buffer might reduce the amount of free RAM to the point=20
>> >where your program goes into swap - do you know if this is happening?=20
>> No, there's definitely no swapping involved.=20
>=20
>Here on a PIII/450 128 MB the cpu is more or less at 100 %.=20
>(xosview show approx. 20 % user, the rest sys)=20
>

Even in buffer_fill mode?
I saw basically the same behaviour on my machine (P4/1.6G, 512 MB)
when I used packet_per_buffer mode but not with buffer_fill.=20

Did you invoke nanosleep or anything alike within the thread that
calls loop_iterate? A call to sched_yield isn't sufficient and calling
loop_iterate in a tight loop didn't work for me.
=20=20
Best regards,=20
Bernhard




