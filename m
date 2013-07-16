Date: Tue, 16 Jul 2013 15:04:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
Message-ID: <20130716150433.3bbfcb5c@stein>
In-Reply-To: <20130621082040.2ea765f7@stein>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="MP_/dySn8FPaVYP_n.M3Z6dq5mM"
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: david.moore@gmail.com, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>, linux1394-devel@lists.sf.net

--MP_/dySn8FPaVYP_n.M3Z6dq5mM
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Jun 21 Stefan Richter wrote:
> Adding Cc: linux1394-devel.
> 
> Thread archive:
> http://sourceforge.net/mailarchive/forum.php?thread_name=CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w%40mail.gmail.com&forum_name=libdc1394-devel
> (sf.net's list archives are useless.  There have been several
> more messages in this thread.)

I am attaching a copy of the entire thread so far.
-- 
Stefan Richter
-=====-===-= -=== =----
http://arcgraph.de/sr/

--MP_/dySn8FPaVYP_n.M3Z6dq5mM
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=libdc1394_and_ladybug3.mbox.txt

>>>From stefan@stein Fri Jun 21 08:20:48 2013 +0200
Date: Thu, 13 Jun 2013 22:16:39 +0200
Message-ID: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
From: Josep Bosch <jep250@gmail.com>
To: libdc1394-devel@lists.sourceforge.net
Subject: [libdc] libdc1394 and ladybug3
Content-Type: multipart/mixed; boundary="===============3446485753985262798=="

--===============3446485753985262798==
Content-Type: multipart/alternative; boundary=089e013a0926db176f04df0ece2c

--089e013a0926db176f04df0ece2c
Content-Type: text/plain; charset=ISO-8859-1

Hi all,

I've been recently trying to develop a driver for ladybug3 in ubuntu 12.04.

The structure of the code follows the example ladybug.c found inside the
examples folder, but obviously changing the value of parameters
(mode,width, height, bpp, dma, etc.)

One of the problems I found is that ladybug3 allows a maximum packet size
of 9792, which is bigger than the standard 8192, but anyway this seems to
be solved using a bpp of 8160.

The problem I'm facing right now is that if I try to save/display a
sequence of N frames, the first one is always ok, but then a few black ones
appear, and after that the timeline of the frames is wrong (some of them
are much older than others, repeated frames appear, missing ones, etc...).
Obviously this changes accordingly to the dma ring frames number.

I have looked a lot of examples and I'm doing the dequeue, enqueue en the
same thread, etc...

The thing is that I have the feeling that I'm not getting properly when a
new frame is received and that's why I'm getting black or only half images.
I tried changing to PULL policy instead of WAIT to check how many times it
was needed to pull before getting a frame. In some cases it looks ok (big
number) but other times is simply 0. In both cases I check the
frames_behind info, but is always 0, even when I do a big pause and I'm
sure there should be a lot of frame behind!!

What do you thing about this? Any thoughts or suggestions?

Much appreciated!

--089e013a0926db176f04df0ece2c
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi all,<br><br>I&#39;ve been recently trying to develop a =
driver for ladybug3 in ubuntu 12.04.<br><br>The structure of the code follo=
ws the example ladybug.c found inside the examples folder, but obviously ch=
anging the value of parameters (mode,width, height, bpp, dma, etc.)<br>
<br>One of the problems I found is that ladybug3 allows a maximum packet si=
ze of 9792, which is bigger than the standard 8192, but anyway this seems t=
o be solved using a bpp of 8160.<br><br>The problem I&#39;m facing right no=
w is that if I try to save/display a sequence of N frames, the first one is=
 always ok, but then a few black ones appear, and after that the timeline o=
f the frames is wrong (some of them are much older than others, repeated fr=
ames appear, missing ones, etc...). Obviously this changes accordingly to t=
he dma ring frames number.<br>
<br>I have looked a lot of examples and I&#39;m doing the dequeue, enqueue =
en the same thread, etc...<br><br>The thing is that I have the feeling that=
 I&#39;m not getting properly when a new frame is received and that&#39;s w=
hy I&#39;m getting black or only half images.<br>
I tried changing to PULL policy instead of WAIT to check how many times it =
was needed to pull before getting a frame. In some cases it looks ok (big n=
umber) but other times is simply 0. In both cases I check the frames_behind=
 info, but is always 0, even when I do a big pause and I&#39;m sure there s=
hould be a lot of frame behind!!<br>
<br>What do you thing about this? Any thoughts or suggestions?<br><br>Much =
appreciated!</div>

--089e013a0926db176f04df0ece2c--


--===============3446485753985262798==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

------------------------------------------------------------------------------
This SF.net email is sponsored by Windows:

Build for Windows Store.

http://p.sf.net/sfu/windows-dev2dev
--===============3446485753985262798==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Mailing list for libdc1394-devel
libdc1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/libdc1394-devel

--===============3446485753985262798==--


>>>From stefan@stein Sat Jun 15 10:40:06 2013 +0200
In-Reply-To: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
Date: Fri, 14 Jun 2013 16:29:54 +0200
Message-ID: <CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
From: Josep Bosch <jep250@gmail.com>
To: libdc1394-devel@lists.sourceforge.net
Subject: [libdc] Fwd: libdc1394 and ladybug3
Content-Type: multipart/mixed; boundary="===============7544126627402858042=="

--===============7544126627402858042==
Content-Type: multipart/alternative; boundary=001a11c2deec9a225004df1e1484

--001a11c2deec9a225004df1e1484
Content-Type: text/plain; charset=ISO-8859-1

Hi all,

I've been recently trying to develop a driver for ladybug3 in ubuntu 12.04.

The structure of the code follows the example ladybug.c found inside the
examples folder, but obviously changing the value of parameters
(mode,width, height, bpp, dma, etc.)

One of the problems I found is that ladybug3 allows a maximum packet size
of 9792, which is bigger than the standard 8192, but anyway this seems to
be solved using a bpp of 8160.

The problem I'm facing right now is that if I try to save/display a
sequence of N frames, the first one is always ok, but then a few black ones
appear, and after that the timeline of the frames is wrong (some of them
are much older than others, repeated frames appear, missing ones, etc...).
Obviously this changes accordingly to the dma ring frames number.

I have looked a lot of examples and I'm doing the dequeue, enqueue en the
same thread, etc...

The thing is that I have the feeling that I'm not getting properly when a
new frame is received and that's why I'm getting black or only half images.
I tried changing to PULL policy instead of WAIT to check how many times it
was needed to pull before getting a frame. In some cases it looks ok (big
number) but other times is simply 0. In both cases I check the
frames_behind info, but is always 0, even when I do a big pause and I'm
sure there should be a lot of frame behind!!

What do you thing about this? Any thoughts or suggestions?

Much appreciated!

--001a11c2deec9a225004df1e1484
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi all,<br><div class=3D"gmail_quote"><div dir=3D"ltr"><br=
>I&#39;ve been recently trying to develop a driver for ladybug3 in ubuntu 1=
2.04.<br><br>The structure of the code follows the example ladybug.c found =
inside the examples folder, but obviously changing the value of parameters =
(mode,width, height, bpp, dma, etc.)<br>

<br>One of the problems I found is that ladybug3 allows a maximum packet si=
ze of 9792, which is bigger than the standard 8192, but anyway this seems t=
o be solved using a bpp of 8160.<br><br>The problem I&#39;m facing right no=
w is that if I try to save/display a sequence of N frames, the first one is=
 always ok, but then a few black ones appear, and after that the timeline o=
f the frames is wrong (some of them are much older than others, repeated fr=
ames appear, missing ones, etc...). Obviously this changes accordingly to t=
he dma ring frames number.<br>

<br>I have looked a lot of examples and I&#39;m doing the dequeue, enqueue =
en the same thread, etc...<br><br>The thing is that I have the feeling that=
 I&#39;m not getting properly when a new frame is received and that&#39;s w=
hy I&#39;m getting black or only half images.<br>

I tried changing to PULL policy instead of WAIT to check how many times it =
was needed to pull before getting a frame. In some cases it looks ok (big n=
umber) but other times is simply 0. In both cases I check the frames_behind=
 info, but is always 0, even when I do a big pause and I&#39;m sure there s=
hould be a lot of frame behind!!<br>

<br>What do you thing about this? Any thoughts or suggestions?<br><br>Much =
appreciated!</div>
</div><br></div>

--001a11c2deec9a225004df1e1484--


--===============7544126627402858042==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

------------------------------------------------------------------------------
This SF.net email is sponsored by Windows:

Build for Windows Store.

http://p.sf.net/sfu/windows-dev2dev
--===============7544126627402858042==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Mailing list for libdc1394-devel
libdc1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/libdc1394-devel

--===============7544126627402858042==--


>>>From stefan@stein Sat Jun 15 10:39:58 2013 +0200
Date: Sat, 15 Jun 2013 10:39:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
To: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>
Cc: jep250@gmail.com
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
Message-ID: <20130615103958.38e6eaa5@stein>
In-Reply-To: <CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Jun 14 Josep Bosch wrote:
[...]
> One of the problems I found is that ladybug3 allows a maximum packet size
> of 9792, which is bigger than the standard 8192, but anyway this seems to
> be solved using a bpp of 8160.
> 
> The problem I'm facing right now is that if I try to save/display a
> sequence of N frames, the first one is always ok, but then a few black ones
> appear, and after that the timeline of the frames is wrong (some of them
> are much older than others, repeated frames appear, missing ones, etc...).
> Obviously this changes accordingly to the dma ring frames number.
[...]

Which FireWire controller do you use?  (Since > 4k bpp requires S800, it
can only be a controller from Agere/LSI or from Texas Instruments, or
custom silicon. --- It is evident from several reports that Texas
Instruments S800 controllers have a too small isochronous reception FIFO,
resulting in corrupt data in high-bandwidth reception.  If I remember
correctly, Agere/LSI FW643e and FW643e2 are known to work with such large
packets, on the other hand.)
-- 
Stefan Richter
-=====-===-= -==- -====
http://arcgraph.de/sr/

>>>From stefan@stein Fri Jun 21 08:20:48 2013 +0200
In-Reply-To: <20130615103958.38e6eaa5@stein>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
Date: Tue, 18 Jun 2013 11:48:53 +0200
Message-ID: <CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
From: Josep Bosch <jep250@gmail.com>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>
Content-Type: multipart/alternative; boundary=047d7b3a97a8fd702504df6a9e00

--047d7b3a97a8fd702504df6a9e00
Content-Type: text/plain; charset=ISO-8859-1

Hi again,

Thanks Stephan for you reply. I checked it out but that's no the problem,
anyway I have done some interesting progress.

I checked the same programs in the same machine with an older ubuntu
distribution (10.04 with kernel 2.6) that is using the old stack for
firewire (ohci1394, raw1394, video1394, etc) and it's working fine! At 9792
bpp and 800mb. I checked out and in here the frames_behind variable works
fine as well.
But in my new ubuntu distro 12.04 that is using the new juju stack, if I
set a package size of 9792 the images are totally black or black with some
horizontal gray stripes... If I set 8160bpp, then I can get some good
frames, but some are totally black and most of them are repeated in the
time... It seems like the program doesn't wait for a new frame but takes
whatever is in the DMA buffer, and the frames_behind parameter is always
0...

So... Do you think there is a good way to solve this, or should I start
thinking about downgrading to ubuntu 12.04 or trying to install the old
stack in ubuntu 12.04?

Thanks!

Josep


2013/6/15 Stefan Richter <stefanr@s5r6.in-berlin.de>

> On Jun 14 Josep Bosch wrote:
> [...]
> > One of the problems I found is that ladybug3 allows a maximum packet size
> > of 9792, which is bigger than the standard 8192, but anyway this seems to
> > be solved using a bpp of 8160.
> >
> > The problem I'm facing right now is that if I try to save/display a
> > sequence of N frames, the first one is always ok, but then a few black
> ones
> > appear, and after that the timeline of the frames is wrong (some of them
> > are much older than others, repeated frames appear, missing ones,
> etc...).
> > Obviously this changes accordingly to the dma ring frames number.
> [...]
>
> Which FireWire controller do you use?  (Since > 4k bpp requires S800, it
> can only be a controller from Agere/LSI or from Texas Instruments, or
> custom silicon. --- It is evident from several reports that Texas
> Instruments S800 controllers have a too small isochronous reception FIFO,
> resulting in corrupt data in high-bandwidth reception.  If I remember
> correctly, Agere/LSI FW643e and FW643e2 are known to work with such large
> packets, on the other hand.)
> --
> Stefan Richter
> -=====-===-= -==- -====
> http://arcgraph.de/sr/
>

--047d7b3a97a8fd702504df6a9e00
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi again,<br><br>Thanks Stephan for you reply. I checked i=
t out but that&#39;s no the problem, anyway I have done some interesting pr=
ogress.<br><br>I checked the same programs in the same machine with an olde=
r ubuntu distribution (10.04 with kernel 2.6) that is using the old stack f=
or firewire (ohci1394, raw1394, video1394, etc) and it&#39;s working fine! =
At 9792 bpp and 800mb. I checked out and in here the frames_behind variable=
 works fine as well.<br>
But in my new ubuntu distro 12.04 that is using the new juju stack, if I se=
t a package size of 9792 the images are totally black or black with some ho=
rizontal gray stripes... If I set 8160bpp, then I can get some good frames,=
 but some are totally black and most of them are repeated in the time... It=
 seems like the program doesn&#39;t wait for a new frame but takes whatever=
 is in the DMA buffer, and the frames_behind parameter is always 0...<br>
<br>So... Do you think there is a good way to solve this, or should I start=
 thinking about downgrading to ubuntu 12.04 or trying to install the old st=
ack in ubuntu 12.04?<br><br>Thanks!<br><br>Josep</div><div class=3D"gmail_e=
xtra">
<br><br><div class=3D"gmail_quote">2013/6/15 Stefan Richter <span dir=3D"lt=
r">&lt;<a href=3D"mailto:stefanr@s5r6.in-berlin.de" target=3D"_blank">stefa=
nr@s5r6.in-berlin.de</a>&gt;</span><br><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
On Jun 14 Josep Bosch wrote:<br>
[...]<br>
<div class=3D"im">&gt; One of the problems I found is that ladybug3 allows =
a maximum packet size<br>
&gt; of 9792, which is bigger than the standard 8192, but anyway this seems=
 to<br>
&gt; be solved using a bpp of 8160.<br>
&gt;<br>
&gt; The problem I&#39;m facing right now is that if I try to save/display =
a<br>
&gt; sequence of N frames, the first one is always ok, but then a few black=
 ones<br>
&gt; appear, and after that the timeline of the frames is wrong (some of th=
em<br>
&gt; are much older than others, repeated frames appear, missing ones, etc.=
..).<br>
&gt; Obviously this changes accordingly to the dma ring frames number.<br>
</div>[...]<br>
<br>
Which FireWire controller do you use? =A0(Since &gt; 4k bpp requires S800, =
it<br>
can only be a controller from Agere/LSI or from Texas Instruments, or<br>
custom silicon. --- It is evident from several reports that Texas<br>
Instruments S800 controllers have a too small isochronous reception FIFO,<b=
r>
resulting in corrupt data in high-bandwidth reception. =A0If I remember<br>
correctly, Agere/LSI FW643e and FW643e2 are known to work with such large<b=
r>
packets, on the other hand.)<br>
<span class=3D"HOEnZb"><font color=3D"#888888">--<br>
Stefan Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D- -=3D=3D=3D=3D<br>
<a href=3D"http://arcgraph.de/sr/" target=3D"_blank">http://arcgraph.de/sr/=
</a><br>
</font></span></blockquote></div><br></div>

--047d7b3a97a8fd702504df6a9e00--

>>>From stefan@stein Fri Jun 21 08:20:48 2013 +0200
In-Reply-To: <CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
 <CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
 <20130615103958.38e6eaa5@stein> <CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
From: David Moore <david.moore@gmail.com>
Date: Tue, 18 Jun 2013 22:58:34 -0700
Message-ID: <CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
To: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>
Content-Type: multipart/alternative; boundary=bcaec5171e5154919204df7b86ea

--bcaec5171e5154919204df7b86ea
Content-Type: text/plain; charset=ISO-8859-1

Hi Josep,

The frames_behind variable is not implemented in the juju backend of
libdc1394, so it's normal for it to always be zero.

Also, I think the juju backend of libdc1394 may be missing some code to
make it work correctly at 800Mbps. For example, look at line 180 of
dc1394/juju/capture.c:

    create.speed = SCODE_400;

To me that looks like it's still hardcoded to operate at 400Mbps.

For starters, I would suggest changing that line to SCODE_800 to see if
that helps your situation. However, there might be other changes necessary.

Regards,
David



On Tue, Jun 18, 2013 at 2:48 AM, Josep Bosch <jep250@gmail.com> wrote:

> Hi again,
>
> Thanks Stephan for you reply. I checked it out but that's no the problem,
> anyway I have done some interesting progress.
>
> I checked the same programs in the same machine with an older ubuntu
> distribution (10.04 with kernel 2.6) that is using the old stack for
> firewire (ohci1394, raw1394, video1394, etc) and it's working fine! At 9792
> bpp and 800mb. I checked out and in here the frames_behind variable works
> fine as well.
> But in my new ubuntu distro 12.04 that is using the new juju stack, if I
> set a package size of 9792 the images are totally black or black with some
> horizontal gray stripes... If I set 8160bpp, then I can get some good
> frames, but some are totally black and most of them are repeated in the
> time... It seems like the program doesn't wait for a new frame but takes
> whatever is in the DMA buffer, and the frames_behind parameter is always
> 0...
>
> So... Do you think there is a good way to solve this, or should I start
> thinking about downgrading to ubuntu 12.04 or trying to install the old
> stack in ubuntu 12.04?
>
> Thanks!
>
> Josep
>
>
> 2013/6/15 Stefan Richter <stefanr@s5r6.in-berlin.de>
>
>> On Jun 14 Josep Bosch wrote:
>> [...]
>> > One of the problems I found is that ladybug3 allows a maximum packet
>> size
>> > of 9792, which is bigger than the standard 8192, but anyway this seems
>> to
>> > be solved using a bpp of 8160.
>> >
>> > The problem I'm facing right now is that if I try to save/display a
>> > sequence of N frames, the first one is always ok, but then a few black
>> ones
>> > appear, and after that the timeline of the frames is wrong (some of them
>> > are much older than others, repeated frames appear, missing ones,
>> etc...).
>> > Obviously this changes accordingly to the dma ring frames number.
>> [...]
>>
>> Which FireWire controller do you use?  (Since > 4k bpp requires S800, it
>> can only be a controller from Agere/LSI or from Texas Instruments, or
>> custom silicon. --- It is evident from several reports that Texas
>> Instruments S800 controllers have a too small isochronous reception FIFO,
>> resulting in corrupt data in high-bandwidth reception.  If I remember
>> correctly, Agere/LSI FW643e and FW643e2 are known to work with such large
>> packets, on the other hand.)
>> --
>> Stefan Richter
>> -=====-===-= -==- -====
>> http://arcgraph.de/sr/
>>
>
>
>
> ------------------------------------------------------------------------------
> This SF.net email is sponsored by Windows:
>
> Build for Windows Store.
>
> http://p.sf.net/sfu/windows-dev2dev
> _______________________________________________
> Mailing list for libdc1394-devel
> libdc1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/libdc1394-devel
>
>

--bcaec5171e5154919204df7b86ea
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div><div>Hi Josep,<br><br></div>The frames_behi=
nd variable is not implemented in the juju backend of libdc1394, so it&#39;=
s normal for it to always be zero.<br><br></div>Also, I think the juju back=
end of libdc1394 may be missing some code to make it work correctly at 800M=
bps. For example, look at line 180 of dc1394/juju/capture.c:<br>

<br>=A0=A0=A0 create.speed =3D SCODE_400;<br><br></div>To me that looks lik=
e it&#39;s still hardcoded to operate at 400Mbps.<br><br>For starters, I wo=
uld suggest changing that line to SCODE_800 to see if that helps your situa=
tion. However, there might be other changes necessary.<br>

<br></div>Regards,<br>David<br><div><br></div></div><div class=3D"gmail_ext=
ra"><br><br><div class=3D"gmail_quote">On Tue, Jun 18, 2013 at 2:48 AM, Jos=
ep Bosch <span dir=3D"ltr">&lt;<a href=3D"mailto:jep250@gmail.com" target=
=3D"_blank">jep250@gmail.com</a>&gt;</span> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div dir=3D"ltr">Hi again,<br><br>Thanks Ste=
phan for you reply. I checked it out but that&#39;s no the problem, anyway =
I have done some interesting progress.<br>

<br>I checked the same programs in the same machine with an older ubuntu di=
stribution (10.04 with kernel 2.6) that is using the old stack for firewire=
 (ohci1394, raw1394, video1394, etc) and it&#39;s working fine! At 9792 bpp=
 and 800mb. I checked out and in here the frames_behind variable works fine=
 as well.<br>


But in my new ubuntu distro 12.04 that is using the new juju stack, if I se=
t a package size of 9792 the images are totally black or black with some ho=
rizontal gray stripes... If I set 8160bpp, then I can get some good frames,=
 but some are totally black and most of them are repeated in the time... It=
 seems like the program doesn&#39;t wait for a new frame but takes whatever=
 is in the DMA buffer, and the frames_behind parameter is always 0...<br>


<br>So... Do you think there is a good way to solve this, or should I start=
 thinking about downgrading to ubuntu 12.04 or trying to install the old st=
ack in ubuntu 12.04?<br><br>Thanks!<span class=3D"HOEnZb"><font color=3D"#8=
88888"><br>

<br>Josep</font></span></div><div class=3D"HOEnZb"><div class=3D"h5"><div c=
lass=3D"gmail_extra">
<br><br><div class=3D"gmail_quote">2013/6/15 Stefan Richter <span dir=3D"lt=
r">&lt;<a href=3D"mailto:stefanr@s5r6.in-berlin.de" target=3D"_blank">stefa=
nr@s5r6.in-berlin.de</a>&gt;</span><br><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">


On Jun 14 Josep Bosch wrote:<br>
[...]<br>
<div>&gt; One of the problems I found is that ladybug3 allows a maximum pac=
ket size<br>
&gt; of 9792, which is bigger than the standard 8192, but anyway this seems=
 to<br>
&gt; be solved using a bpp of 8160.<br>
&gt;<br>
&gt; The problem I&#39;m facing right now is that if I try to save/display =
a<br>
&gt; sequence of N frames, the first one is always ok, but then a few black=
 ones<br>
&gt; appear, and after that the timeline of the frames is wrong (some of th=
em<br>
&gt; are much older than others, repeated frames appear, missing ones, etc.=
..).<br>
&gt; Obviously this changes accordingly to the dma ring frames number.<br>
</div>[...]<br>
<br>
Which FireWire controller do you use? =A0(Since &gt; 4k bpp requires S800, =
it<br>
can only be a controller from Agere/LSI or from Texas Instruments, or<br>
custom silicon. --- It is evident from several reports that Texas<br>
Instruments S800 controllers have a too small isochronous reception FIFO,<b=
r>
resulting in corrupt data in high-bandwidth reception. =A0If I remember<br>
correctly, Agere/LSI FW643e and FW643e2 are known to work with such large<b=
r>
packets, on the other hand.)<br>
<span><font color=3D"#888888">--<br>
Stefan Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D- -=3D=3D=3D=3D<br>
<a href=3D"http://arcgraph.de/sr/" target=3D"_blank">http://arcgraph.de/sr/=
</a><br>
</font></span></blockquote></div><br></div>
</div></div><br>-----------------------------------------------------------=
-------------------<br>
This SF.net email is sponsored by Windows:<br>
<br>
Build for Windows Store.<br>
<br>
<a href=3D"http://p.sf.net/sfu/windows-dev2dev" target=3D"_blank">http://p.=
sf.net/sfu/windows-dev2dev</a><br>_________________________________________=
______<br>
Mailing list for libdc1394-devel<br>
<a href=3D"mailto:libdc1394-devel@lists.sourceforge.net">libdc1394-devel@li=
sts.sourceforge.net</a><br>
<a href=3D"https://lists.sourceforge.net/lists/listinfo/libdc1394-devel" ta=
rget=3D"_blank">https://lists.sourceforge.net/lists/listinfo/libdc1394-deve=
l</a><br>
<br></blockquote></div><br></div>

--bcaec5171e5154919204df7b86ea--

>>>From stefan@stein Fri Jun 21 08:20:48 2013 +0200
In-Reply-To: <CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
Date: Wed, 19 Jun 2013 11:35:13 +0200
Message-ID: <CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
From: Josep Bosch <jep250@gmail.com>
To: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
Content-Type: multipart/mixed; boundary="===============0422655282039053911=="

--===============0422655282039053911==
Content-Type: multipart/alternative; boundary=089e011841c8ef709a04df7e8b46

--089e011841c8ef709a04df7e8b46
Content-Type: text/plain; charset=ISO-8859-1

Thanks David,

I've tried changing that line but I couldn't see any visible changes. I
will have to make a deeper look or try other approaches...

Cheers,

Josep


2013/6/19 David Moore <david.moore@gmail.com>

> Hi Josep,
>
> The frames_behind variable is not implemented in the juju backend of
> libdc1394, so it's normal for it to always be zero.
>
> Also, I think the juju backend of libdc1394 may be missing some code to
> make it work correctly at 800Mbps. For example, look at line 180 of
> dc1394/juju/capture.c:
>
>     create.speed = SCODE_400;
>
> To me that looks like it's still hardcoded to operate at 400Mbps.
>
> For starters, I would suggest changing that line to SCODE_800 to see if
> that helps your situation. However, there might be other changes necessary.
>
> Regards,
> David
>
>
>
> On Tue, Jun 18, 2013 at 2:48 AM, Josep Bosch <jep250@gmail.com> wrote:
>
>> Hi again,
>>
>> Thanks Stephan for you reply. I checked it out but that's no the problem,
>> anyway I have done some interesting progress.
>>
>> I checked the same programs in the same machine with an older ubuntu
>> distribution (10.04 with kernel 2.6) that is using the old stack for
>> firewire (ohci1394, raw1394, video1394, etc) and it's working fine! At 9792
>> bpp and 800mb. I checked out and in here the frames_behind variable works
>> fine as well.
>> But in my new ubuntu distro 12.04 that is using the new juju stack, if I
>> set a package size of 9792 the images are totally black or black with some
>> horizontal gray stripes... If I set 8160bpp, then I can get some good
>> frames, but some are totally black and most of them are repeated in the
>> time... It seems like the program doesn't wait for a new frame but takes
>> whatever is in the DMA buffer, and the frames_behind parameter is always
>> 0...
>>
>> So... Do you think there is a good way to solve this, or should I start
>> thinking about downgrading to ubuntu 12.04 or trying to install the old
>> stack in ubuntu 12.04?
>>
>> Thanks!
>>
>> Josep
>>
>>
>> 2013/6/15 Stefan Richter <stefanr@s5r6.in-berlin.de>
>>
>>> On Jun 14 Josep Bosch wrote:
>>> [...]
>>> > One of the problems I found is that ladybug3 allows a maximum packet
>>> size
>>> > of 9792, which is bigger than the standard 8192, but anyway this seems
>>> to
>>> > be solved using a bpp of 8160.
>>> >
>>> > The problem I'm facing right now is that if I try to save/display a
>>> > sequence of N frames, the first one is always ok, but then a few black
>>> ones
>>> > appear, and after that the timeline of the frames is wrong (some of
>>> them
>>> > are much older than others, repeated frames appear, missing ones,
>>> etc...).
>>> > Obviously this changes accordingly to the dma ring frames number.
>>> [...]
>>>
>>> Which FireWire controller do you use?  (Since > 4k bpp requires S800, it
>>> can only be a controller from Agere/LSI or from Texas Instruments, or
>>> custom silicon. --- It is evident from several reports that Texas
>>> Instruments S800 controllers have a too small isochronous reception FIFO,
>>> resulting in corrupt data in high-bandwidth reception.  If I remember
>>> correctly, Agere/LSI FW643e and FW643e2 are known to work with such large
>>> packets, on the other hand.)
>>> --
>>> Stefan Richter
>>> -=====-===-= -==- -====
>>> http://arcgraph.de/sr/
>>>
>>
>>
>>
>> ------------------------------------------------------------------------------
>> This SF.net email is sponsored by Windows:
>>
>> Build for Windows Store.
>>
>> http://p.sf.net/sfu/windows-dev2dev
>> _______________________________________________
>> Mailing list for libdc1394-devel
>> libdc1394-devel@lists.sourceforge.net
>> https://lists.sourceforge.net/lists/listinfo/libdc1394-devel
>>
>>
>
>
> ------------------------------------------------------------------------------
> This SF.net email is sponsored by Windows:
>
> Build for Windows Store.
>
> http://p.sf.net/sfu/windows-dev2dev
> _______________________________________________
> Mailing list for libdc1394-devel
> libdc1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/libdc1394-devel
>
>

--089e011841c8ef709a04df7e8b46
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks David,<br><br>I&#39;ve tried changing that line but=
 I couldn&#39;t see any visible changes. I will have to make a deeper look =
or try other approaches...<br><br>Cheers,<br><br>Josep</div><div class=3D"g=
mail_extra">
<br><br><div class=3D"gmail_quote">2013/6/19 David Moore <span dir=3D"ltr">=
&lt;<a href=3D"mailto:david.moore@gmail.com" target=3D"_blank">david.moore@=
gmail.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<div dir=3D"ltr"><div><div><div><div>Hi Josep,<br><br></div>The frames_behi=
nd variable is not implemented in the juju backend of libdc1394, so it&#39;=
s normal for it to always be zero.<br><br></div>Also, I think the juju back=
end of libdc1394 may be missing some code to make it work correctly at 800M=
bps. For example, look at line 180 of dc1394/juju/capture.c:<br>


<br>=A0=A0=A0 create.speed =3D SCODE_400;<br><br></div>To me that looks lik=
e it&#39;s still hardcoded to operate at 400Mbps.<br><br>For starters, I wo=
uld suggest changing that line to SCODE_800 to see if that helps your situa=
tion. However, there might be other changes necessary.<br>


<br></div>Regards,<br>David<br><div><br></div></div><div class=3D"gmail_ext=
ra"><br><br><div class=3D"gmail_quote"><div><div class=3D"h5">On Tue, Jun 1=
8, 2013 at 2:48 AM, Josep Bosch <span dir=3D"ltr">&lt;<a href=3D"mailto:jep=
250@gmail.com" target=3D"_blank">jep250@gmail.com</a>&gt;</span> wrote:<br>


</div></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex"><div><div class=3D"h5"><div dir=
=3D"ltr">Hi again,<br><br>Thanks Stephan for you reply. I checked it out bu=
t that&#39;s no the problem, anyway I have done some interesting progress.<=
br>


<br>I checked the same programs in the same machine with an older ubuntu di=
stribution (10.04 with kernel 2.6) that is using the old stack for firewire=
 (ohci1394, raw1394, video1394, etc) and it&#39;s working fine! At 9792 bpp=
 and 800mb. I checked out and in here the frames_behind variable works fine=
 as well.<br>



But in my new ubuntu distro 12.04 that is using the new juju stack, if I se=
t a package size of 9792 the images are totally black or black with some ho=
rizontal gray stripes... If I set 8160bpp, then I can get some good frames,=
 but some are totally black and most of them are repeated in the time... It=
 seems like the program doesn&#39;t wait for a new frame but takes whatever=
 is in the DMA buffer, and the frames_behind parameter is always 0...<br>



<br>So... Do you think there is a good way to solve this, or should I start=
 thinking about downgrading to ubuntu 12.04 or trying to install the old st=
ack in ubuntu 12.04?<br><br>Thanks!<span><font color=3D"#888888"><br>

<br>Josep</font></span></div><div><div><div class=3D"gmail_extra">
<br><br><div class=3D"gmail_quote">2013/6/15 Stefan Richter <span dir=3D"lt=
r">&lt;<a href=3D"mailto:stefanr@s5r6.in-berlin.de" target=3D"_blank">stefa=
nr@s5r6.in-berlin.de</a>&gt;</span><br><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">



On Jun 14 Josep Bosch wrote:<br>
[...]<br>
<div>&gt; One of the problems I found is that ladybug3 allows a maximum pac=
ket size<br>
&gt; of 9792, which is bigger than the standard 8192, but anyway this seems=
 to<br>
&gt; be solved using a bpp of 8160.<br>
&gt;<br>
&gt; The problem I&#39;m facing right now is that if I try to save/display =
a<br>
&gt; sequence of N frames, the first one is always ok, but then a few black=
 ones<br>
&gt; appear, and after that the timeline of the frames is wrong (some of th=
em<br>
&gt; are much older than others, repeated frames appear, missing ones, etc.=
..).<br>
&gt; Obviously this changes accordingly to the dma ring frames number.<br>
</div>[...]<br>
<br>
Which FireWire controller do you use? =A0(Since &gt; 4k bpp requires S800, =
it<br>
can only be a controller from Agere/LSI or from Texas Instruments, or<br>
custom silicon. --- It is evident from several reports that Texas<br>
Instruments S800 controllers have a too small isochronous reception FIFO,<b=
r>
resulting in corrupt data in high-bandwidth reception. =A0If I remember<br>
correctly, Agere/LSI FW643e and FW643e2 are known to work with such large<b=
r>
packets, on the other hand.)<br>
<span><font color=3D"#888888">--<br>
Stefan Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D- -=3D=3D=3D=3D<br>
<a href=3D"http://arcgraph.de/sr/" target=3D"_blank">http://arcgraph.de/sr/=
</a><br>
</font></span></blockquote></div><br></div>
</div></div><br></div></div>-----------------------------------------------=
-------------------------------<br>
This SF.net email is sponsored by Windows:<br>
<br>
Build for Windows Store.<br>
<br>
<a href=3D"http://p.sf.net/sfu/windows-dev2dev" target=3D"_blank">http://p.=
sf.net/sfu/windows-dev2dev</a><br>_________________________________________=
______<br>
Mailing list for libdc1394-devel<br>
<a href=3D"mailto:libdc1394-devel@lists.sourceforge.net" target=3D"_blank">=
libdc1394-devel@lists.sourceforge.net</a><br>
<a href=3D"https://lists.sourceforge.net/lists/listinfo/libdc1394-devel" ta=
rget=3D"_blank">https://lists.sourceforge.net/lists/listinfo/libdc1394-deve=
l</a><br>
<br></blockquote></div><br></div>
<br>-----------------------------------------------------------------------=
-------<br>
This SF.net email is sponsored by Windows:<br>
<br>
Build for Windows Store.<br>
<br>
<a href=3D"http://p.sf.net/sfu/windows-dev2dev" target=3D"_blank">http://p.=
sf.net/sfu/windows-dev2dev</a><br>_________________________________________=
______<br>
Mailing list for libdc1394-devel<br>
<a href=3D"mailto:libdc1394-devel@lists.sourceforge.net">libdc1394-devel@li=
sts.sourceforge.net</a><br>
<a href=3D"https://lists.sourceforge.net/lists/listinfo/libdc1394-devel" ta=
rget=3D"_blank">https://lists.sourceforge.net/lists/listinfo/libdc1394-deve=
l</a><br>
<br></blockquote></div><br></div>

--089e011841c8ef709a04df7e8b46--


--===============0422655282039053911==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

------------------------------------------------------------------------------
This SF.net email is sponsored by Windows:

Build for Windows Store.

http://p.sf.net/sfu/windows-dev2dev
--===============0422655282039053911==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Mailing list for libdc1394-devel
libdc1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/libdc1394-devel

--===============0422655282039053911==--


>>>From stefan@stein Fri Jun 21 08:20:48 2013 +0200
In-Reply-To: <CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
Date: Wed, 19 Jun 2013 17:16:21 +0200
Message-ID: <CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
From: Josep Bosch <jep250@gmail.com>
To: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
Content-Type: multipart/mixed; boundary="===============2702038368684439184=="
Errors-To: libdc1394-devel-bounces@lists.sourceforge.net

--===============2702038368684439184==
Content-Type: multipart/alternative; boundary=047d7b417831f410f404df834f0f

--047d7b417831f410f404df834f0f
Content-Type: text/plain; charset=ISO-8859-1

Hi again,

As I didn't manage to solve this, I checked Flycapture2, the PointGrey
Software for all their cameras, and I could see the same behaviour (black
frames at the beginning, then repeated ones...).
As Flycapture is not using libdc1394, would that mean that it is something
related with a lower level (firewire drivers) rather than with libdc1394??

Thanks and sorry for my insistence,

Josep


2013/6/19 Josep Bosch <jep250@gmail.com>

> Thanks David,
>
> I've tried changing that line but I couldn't see any visible changes. I
> will have to make a deeper look or try other approaches...
>
> Cheers,
>
> Josep
>
>
> 2013/6/19 David Moore <david.moore@gmail.com>
>
>> Hi Josep,
>>
>> The frames_behind variable is not implemented in the juju backend of
>> libdc1394, so it's normal for it to always be zero.
>>
>> Also, I think the juju backend of libdc1394 may be missing some code to
>> make it work correctly at 800Mbps. For example, look at line 180 of
>> dc1394/juju/capture.c:
>>
>>     create.speed = SCODE_400;
>>
>> To me that looks like it's still hardcoded to operate at 400Mbps.
>>
>> For starters, I would suggest changing that line to SCODE_800 to see if
>> that helps your situation. However, there might be other changes necessary.
>>
>> Regards,
>> David
>>
>>
>>
>> On Tue, Jun 18, 2013 at 2:48 AM, Josep Bosch <jep250@gmail.com> wrote:
>>
>>> Hi again,
>>>
>>> Thanks Stephan for you reply. I checked it out but that's no the
>>> problem, anyway I have done some interesting progress.
>>>
>>> I checked the same programs in the same machine with an older ubuntu
>>> distribution (10.04 with kernel 2.6) that is using the old stack for
>>> firewire (ohci1394, raw1394, video1394, etc) and it's working fine! At 9792
>>> bpp and 800mb. I checked out and in here the frames_behind variable works
>>> fine as well.
>>> But in my new ubuntu distro 12.04 that is using the new juju stack, if I
>>> set a package size of 9792 the images are totally black or black with some
>>> horizontal gray stripes... If I set 8160bpp, then I can get some good
>>> frames, but some are totally black and most of them are repeated in the
>>> time... It seems like the program doesn't wait for a new frame but takes
>>> whatever is in the DMA buffer, and the frames_behind parameter is always
>>> 0...
>>>
>>> So... Do you think there is a good way to solve this, or should I start
>>> thinking about downgrading to ubuntu 12.04 or trying to install the old
>>> stack in ubuntu 12.04?
>>>
>>> Thanks!
>>>
>>> Josep
>>>
>>>
>>> 2013/6/15 Stefan Richter <stefanr@s5r6.in-berlin.de>
>>>
>>>> On Jun 14 Josep Bosch wrote:
>>>> [...]
>>>> > One of the problems I found is that ladybug3 allows a maximum packet
>>>> size
>>>> > of 9792, which is bigger than the standard 8192, but anyway this
>>>> seems to
>>>> > be solved using a bpp of 8160.
>>>> >
>>>> > The problem I'm facing right now is that if I try to save/display a
>>>> > sequence of N frames, the first one is always ok, but then a few
>>>> black ones
>>>> > appear, and after that the timeline of the frames is wrong (some of
>>>> them
>>>> > are much older than others, repeated frames appear, missing ones,
>>>> etc...).
>>>> > Obviously this changes accordingly to the dma ring frames number.
>>>> [...]
>>>>
>>>> Which FireWire controller do you use?  (Since > 4k bpp requires S800, it
>>>> can only be a controller from Agere/LSI or from Texas Instruments, or
>>>> custom silicon. --- It is evident from several reports that Texas
>>>> Instruments S800 controllers have a too small isochronous reception
>>>> FIFO,
>>>> resulting in corrupt data in high-bandwidth reception.  If I remember
>>>> correctly, Agere/LSI FW643e and FW643e2 are known to work with such
>>>> large
>>>> packets, on the other hand.)
>>>> --
>>>> Stefan Richter
>>>> -=====-===-= -==- -====
>>>> http://arcgraph.de/sr/
>>>>
>>>
>>>
>>>
>>> ------------------------------------------------------------------------------
>>> This SF.net email is sponsored by Windows:
>>>
>>> Build for Windows Store.
>>>
>>> http://p.sf.net/sfu/windows-dev2dev
>>> _______________________________________________
>>> Mailing list for libdc1394-devel
>>> libdc1394-devel@lists.sourceforge.net
>>> https://lists.sourceforge.net/lists/listinfo/libdc1394-devel
>>>
>>>
>>
>>
>> ------------------------------------------------------------------------------
>> This SF.net email is sponsored by Windows:
>>
>> Build for Windows Store.
>>
>> http://p.sf.net/sfu/windows-dev2dev
>> _______________________________________________
>> Mailing list for libdc1394-devel
>> libdc1394-devel@lists.sourceforge.net
>> https://lists.sourceforge.net/lists/listinfo/libdc1394-devel
>>
>>
>

--047d7b417831f410f404df834f0f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi again,<br><br>As I didn&#39;t manage to solve this, I c=
hecked Flycapture2, the PointGrey Software for all their cameras, and I cou=
ld see the same behaviour (black frames at the beginning, then repeated one=
s...).<div>
As Flycapture is not using libdc1394, would that mean that it is something =
related with a lower level (firewire drivers) rather than with libdc1394??<=
br><br>Thanks and sorry for my insistence,<br><br><div style>Josep</div>
</div></div><div class=3D"gmail_extra"><br><br><div class=3D"gmail_quote">2=
013/6/19 Josep Bosch <span dir=3D"ltr">&lt;<a href=3D"mailto:jep250@gmail.c=
om" target=3D"_blank">jep250@gmail.com</a>&gt;</span><br><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<div dir=3D"ltr">Thanks David,<br><br>I&#39;ve tried changing that line but=
 I couldn&#39;t see any visible changes. I will have to make a deeper look =
or try other approaches...<br><br>Cheers,<br><br>Josep</div><div class=3D"H=
OEnZb">
<div class=3D"h5"><div class=3D"gmail_extra">
<br><br><div class=3D"gmail_quote">2013/6/19 David Moore <span dir=3D"ltr">=
&lt;<a href=3D"mailto:david.moore@gmail.com" target=3D"_blank">david.moore@=
gmail.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">

<div dir=3D"ltr"><div><div><div><div>Hi Josep,<br><br></div>The frames_behi=
nd variable is not implemented in the juju backend of libdc1394, so it&#39;=
s normal for it to always be zero.<br><br></div>Also, I think the juju back=
end of libdc1394 may be missing some code to make it work correctly at 800M=
bps. For example, look at line 180 of dc1394/juju/capture.c:<br>



<br>=A0=A0=A0 create.speed =3D SCODE_400;<br><br></div>To me that looks lik=
e it&#39;s still hardcoded to operate at 400Mbps.<br><br>For starters, I wo=
uld suggest changing that line to SCODE_800 to see if that helps your situa=
tion. However, there might be other changes necessary.<br>



<br></div>Regards,<br>David<br><div><br></div></div><div class=3D"gmail_ext=
ra"><br><br><div class=3D"gmail_quote"><div><div>On Tue, Jun 18, 2013 at 2:=
48 AM, Josep Bosch <span dir=3D"ltr">&lt;<a href=3D"mailto:jep250@gmail.com=
" target=3D"_blank">jep250@gmail.com</a>&gt;</span> wrote:<br>



</div></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex"><div><div><div dir=3D"ltr">Hi ag=
ain,<br><br>Thanks Stephan for you reply. I checked it out but that&#39;s n=
o the problem, anyway I have done some interesting progress.<br>



<br>I checked the same programs in the same machine with an older ubuntu di=
stribution (10.04 with kernel 2.6) that is using the old stack for firewire=
 (ohci1394, raw1394, video1394, etc) and it&#39;s working fine! At 9792 bpp=
 and 800mb. I checked out and in here the frames_behind variable works fine=
 as well.<br>




But in my new ubuntu distro 12.04 that is using the new juju stack, if I se=
t a package size of 9792 the images are totally black or black with some ho=
rizontal gray stripes... If I set 8160bpp, then I can get some good frames,=
 but some are totally black and most of them are repeated in the time... It=
 seems like the program doesn&#39;t wait for a new frame but takes whatever=
 is in the DMA buffer, and the frames_behind parameter is always 0...<br>




<br>So... Do you think there is a good way to solve this, or should I start=
 thinking about downgrading to ubuntu 12.04 or trying to install the old st=
ack in ubuntu 12.04?<br><br>Thanks!<span><font color=3D"#888888"><br>

<br>Josep</font></span></div><div><div><div class=3D"gmail_extra">
<br><br><div class=3D"gmail_quote">2013/6/15 Stefan Richter <span dir=3D"lt=
r">&lt;<a href=3D"mailto:stefanr@s5r6.in-berlin.de" target=3D"_blank">stefa=
nr@s5r6.in-berlin.de</a>&gt;</span><br><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">




On Jun 14 Josep Bosch wrote:<br>
[...]<br>
<div>&gt; One of the problems I found is that ladybug3 allows a maximum pac=
ket size<br>
&gt; of 9792, which is bigger than the standard 8192, but anyway this seems=
 to<br>
&gt; be solved using a bpp of 8160.<br>
&gt;<br>
&gt; The problem I&#39;m facing right now is that if I try to save/display =
a<br>
&gt; sequence of N frames, the first one is always ok, but then a few black=
 ones<br>
&gt; appear, and after that the timeline of the frames is wrong (some of th=
em<br>
&gt; are much older than others, repeated frames appear, missing ones, etc.=
..).<br>
&gt; Obviously this changes accordingly to the dma ring frames number.<br>
</div>[...]<br>
<br>
Which FireWire controller do you use? =A0(Since &gt; 4k bpp requires S800, =
it<br>
can only be a controller from Agere/LSI or from Texas Instruments, or<br>
custom silicon. --- It is evident from several reports that Texas<br>
Instruments S800 controllers have a too small isochronous reception FIFO,<b=
r>
resulting in corrupt data in high-bandwidth reception. =A0If I remember<br>
correctly, Agere/LSI FW643e and FW643e2 are known to work with such large<b=
r>
packets, on the other hand.)<br>
<span><font color=3D"#888888">--<br>
Stefan Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D- -=3D=3D=3D=3D<br>
<a href=3D"http://arcgraph.de/sr/" target=3D"_blank">http://arcgraph.de/sr/=
</a><br>
</font></span></blockquote></div><br></div>
</div></div><br></div></div>-----------------------------------------------=
-------------------------------<br>
This SF.net email is sponsored by Windows:<br>
<br>
Build for Windows Store.<br>
<br>
<a href=3D"http://p.sf.net/sfu/windows-dev2dev" target=3D"_blank">http://p.=
sf.net/sfu/windows-dev2dev</a><br>_________________________________________=
______<br>
Mailing list for libdc1394-devel<br>
<a href=3D"mailto:libdc1394-devel@lists.sourceforge.net" target=3D"_blank">=
libdc1394-devel@lists.sourceforge.net</a><br>
<a href=3D"https://lists.sourceforge.net/lists/listinfo/libdc1394-devel" ta=
rget=3D"_blank">https://lists.sourceforge.net/lists/listinfo/libdc1394-deve=
l</a><br>
<br></blockquote></div><br></div>
<br>-----------------------------------------------------------------------=
-------<br>
This SF.net email is sponsored by Windows:<br>
<br>
Build for Windows Store.<br>
<br>
<a href=3D"http://p.sf.net/sfu/windows-dev2dev" target=3D"_blank">http://p.=
sf.net/sfu/windows-dev2dev</a><br>_________________________________________=
______<br>
Mailing list for libdc1394-devel<br>
<a href=3D"mailto:libdc1394-devel@lists.sourceforge.net" target=3D"_blank">=
libdc1394-devel@lists.sourceforge.net</a><br>
<a href=3D"https://lists.sourceforge.net/lists/listinfo/libdc1394-devel" ta=
rget=3D"_blank">https://lists.sourceforge.net/lists/listinfo/libdc1394-deve=
l</a><br>
<br></blockquote></div><br></div>
</div></div></blockquote></div><br></div>

--047d7b417831f410f404df834f0f--


--===============2702038368684439184==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

------------------------------------------------------------------------------
This SF.net email is sponsored by Windows:

Build for Windows Store.

http://p.sf.net/sfu/windows-dev2dev
--===============2702038368684439184==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Mailing list for libdc1394-devel
libdc1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/libdc1394-devel

--===============2702038368684439184==--


>>>From stefan@stein Fri Jun 21 08:20:48 2013 +0200
In-Reply-To: <CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
From: David Moore <david.moore@gmail.com>
Date: Wed, 19 Jun 2013 09:39:00 -0700
Message-ID: <CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
To: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
Content-Type: multipart/mixed; boundary="===============7962853862363674832=="

--===============7962853862363674832==
Content-Type: multipart/alternative; boundary=047d7b67244eb43f0304df84784a

--047d7b67244eb43f0304df84784a
Content-Type: text/plain; charset=ISO-8859-1

On Wed, Jun 19, 2013 at 8:16 AM, Josep Bosch <jep250@gmail.com> wrote:

> As I didn't manage to solve this, I checked Flycapture2, the PointGrey
> Software for all their cameras, and I could see the same behaviour (black
> frames at the beginning, then repeated ones...).
> As Flycapture is not using libdc1394, would that mean that it is something
> related with a lower level (firewire drivers) rather than with libdc1394??
>

It's possible, but I have no inside knowledge.

I suspect libdc1394 had juju support before Flycapture2 did, so it's
possible Flycapture2 is based on the juju parts of libdc1394 code and would
inherit any bugs. It's also possible that this is a quirk with your
firewire host controller. I imagine the ladybug3 stretches the bandwidth
capabilities of the card.

Anyways, if you are able to really dig into the libdc1394 source code to
help us debug this, it would be really helpful.  If you are able to isolate
it to a kernel or hardware problem, that would be helpful as well.

-David

--047d7b67244eb43f0304df84784a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">=
On Wed, Jun 19, 2013 at 8:16 AM, Josep Bosch <span dir=3D"ltr">&lt;<a href=
=3D"mailto:jep250@gmail.com" target=3D"_blank">jep250@gmail.com</a>&gt;</sp=
an> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div dir=3D"ltr">As I didn&#39;t manage to s=
olve this, I checked Flycapture2, the PointGrey Software for all their came=
ras, and I could see the same behaviour (black frames at the beginning, the=
n repeated ones...).<div>


As Flycapture is not using libdc1394, would that mean that it is something =
related with a lower level (firewire drivers) rather than with libdc1394??<=
/div></div></blockquote></div><br>It&#39;s possible, but I have no inside k=
nowledge.</div>

<div class=3D"gmail_extra"><br></div><div class=3D"gmail_extra" style>I sus=
pect libdc1394 had juju support before Flycapture2 did, so it&#39;s possibl=
e Flycapture2 is based on the juju parts of libdc1394 code and would inheri=
t any bugs. It&#39;s also possible that this is a quirk with your firewire =
host controller. I imagine the ladybug3 stretches the bandwidth capabilitie=
s of the card.</div>

<div class=3D"gmail_extra" style><br></div><div class=3D"gmail_extra" style=
>Anyways, if you are able to really dig into the libdc1394 source code to h=
elp us debug this, it would be really helpful. =A0If you are able to isolat=
e it to a kernel or hardware problem, that would be helpful as well.</div>

<div class=3D"gmail_extra" style><br></div><div class=3D"gmail_extra" style=
>-David</div></div>

--047d7b67244eb43f0304df84784a--


--===============7962853862363674832==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

------------------------------------------------------------------------------
This SF.net email is sponsored by Windows:

Build for Windows Store.

http://p.sf.net/sfu/windows-dev2dev
--===============7962853862363674832==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Mailing list for libdc1394-devel
libdc1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/libdc1394-devel

--===============7962853862363674832==--


>>>From stefan@stein Fri Jun 21 08:20:40 2013 +0200
Date: Fri, 21 Jun 2013 08:20:40 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
To: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>
Cc: david.moore@gmail.com, linux1394-devel@lists.sf.net
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
Message-ID: <20130621082040.2ea765f7@stein>
In-Reply-To: <CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Adding Cc: linux1394-devel.

Thread archive:
http://sourceforge.net/mailarchive/forum.php?thread_name=CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w%40mail.gmail.com&forum_name=libdc1394-devel
(sf.net's list archives are useless.  There have been several
more messages in this thread.)

On Jun 19 David Moore wrote at libdc1394-devel:
> On Wed, Jun 19, 2013 at 8:16 AM, Josep Bosch <jep250@gmail.com> wrote:
> 
> > As I didn't manage to solve this, I checked Flycapture2, the PointGrey
> > Software for all their cameras, and I could see the same behaviour (black
> > frames at the beginning, then repeated ones...).
> > As Flycapture is not using libdc1394, would that mean that it is something
> > related with a lower level (firewire drivers) rather than with libdc1394??
> >
> 
> It's possible, but I have no inside knowledge.
> 
> I suspect libdc1394 had juju support before Flycapture2 did, so it's
> possible Flycapture2 is based on the juju parts of libdc1394 code and would
> inherit any bugs. It's also possible that this is a quirk with your
> firewire host controller. I imagine the ladybug3 stretches the bandwidth
> capabilities of the card.
> 
> Anyways, if you are able to really dig into the libdc1394 source code to
> help us debug this, it would be really helpful.  If you are able to isolate
> it to a kernel or hardware problem, that would be helpful as well.

On Jun 18 Josep Bosch wrote:
> > I checked the same programs in the same machine with an older ubuntu
> > distribution (10.04 with kernel 2.6) that is using the old stack for
> > firewire (ohci1394, raw1394, video1394, etc) and it's working fine! At
> > 9792 bpp and 800mb. I checked out and in here the frames_behind
> > variable works fine as well.

Nice.  So we do know that your controller + video1394's IR DMA +
libdc1394's video1394 backend + your software do actually work for such
large packets.  (Which is somewhat surprising, given the age of
video1394's code.)

> > But in my new ubuntu distro 12.04 that is using the new juju stack, if
> > I set a package size of 9792 the images are totally black or black
> > with some horizontal gray stripes... If I set 8160bpp, then I can get
> > some good frames, but some are totally black and most of them are
> > repeated in the time... It seems like the program doesn't wait for a
> > new frame but takes whatever is in the DMA buffer, and the
> > frames_behind parameter is always 0...

I think this narrows down the possibilities of problem causes to one of
the following, or to an unfortunate combination of the following:

  a) The controller's IR DMA unit copes well when programmed by video1394
     which AFAIR uses buffer-fill mode, but perhaps has a hardware bug
     when programmed by firewire-ohci which uses packet-per-buffer mode
     (in a special way even which involves at least two buffers for each
     packet).  If such a hardware bug exists, it would obviously be one
     which is specific to large packets == large 1394 bandwidth usage.

  b) Maybe firewire-ohci has got a bug WRT packets that require buffers
     larger than 3x 4096 in total (with headers).

  c) Maybe libdc1394's juju backend has got a bug.  Not sure how simple or
     complex the IR DMA buffer handling code in libdc1394 is; maybe it's
     simple enough that a libdc1394 developer can eliminate this
     possibility a priori.

> > So... Do you think there is a good way to solve this, or should I start
> > thinking about downgrading to ubuntu 12.04 or trying to install the old
> > stack in ubuntu 12.04?

Not sure yet.
-- 
Stefan Richter
-=====-===-= -==- =-=-=
http://arcgraph.de/sr/

>>>From stefan@stein Sun Jun 23 19:08:44 2013 +0200
Date: Fri, 21 Jun 2013 08:30:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
To: linux1394-devel@lists.sf.net
Cc: <libdc1394-devel@lists.sourceforge.net>, david.moore@gmail.com, Josep
 Bosch <jep250@gmail.com>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
Message-ID: <20130621083053.638adc2b@stein>
In-Reply-To: <20130621082040.2ea765f7@stein>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein>
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Jun 21 Stefan Richter wrote:
> On Jun 18 Josep Bosch wrote:
> > > But in my new ubuntu distro 12.04 that is using the new juju stack, if
> > > I set a package size of 9792 the images are totally black or black
> > > with some horizontal gray stripes... If I set 8160bpp, then I can get
> > > some good frames, but some are totally black and most of them are
> > > repeated in the time...
[...whereas video1394 works...]
> I think this narrows down the possibilities of problem causes to one of
> the following, or to an unfortunate combination of the following:
> 
>   a) The controller's IR DMA unit copes well when programmed by video1394
>      which AFAIR uses buffer-fill mode, but perhaps has a hardware bug
>      when programmed by firewire-ohci which uses packet-per-buffer mode
>      (in a special way even which involves at least two buffers for each
>      packet).  If such a hardware bug exists, it would obviously be one
>      which is specific to large packets == large 1394 bandwidth usage.
> 
>   b) Maybe firewire-ohci has got a bug WRT packets that require buffers
>      larger than 3x 4096 in total (with headers).

I meant to write:  larger than 2x 4096 bytes i.e. larger than 2 pages
(The separate header buffer for putting aside the packet header involves
another page though AFAIU.)

>   c) Maybe libdc1394's juju backend has got a bug.  Not sure how simple or
>      complex the IR DMA buffer handling code in libdc1394 is; maybe it's
>      simple enough that a libdc1394 developer can eliminate this
>      possibility a priori.
-- 
Stefan Richter
-=====-===-= -==- =-=-=
http://arcgraph.de/sr/

>>>From stefan@stein Sun Jul  7 09:27:34 2013 +0200
In-Reply-To: <20130621083053.638adc2b@stein>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein>
	<20130621083053.638adc2b@stein>
Date: Fri, 21 Jun 2013 16:58:58 +0200
Message-ID: <CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
From: Josep Bosch <jep250@gmail.com>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net,
        libdc1394-devel <libdc1394-devel@lists.sourceforge.net>,
        david.moore@gmail.com
Content-Type: multipart/alternative; boundary=001a11c2f0e0763ccf04dfab4dd9

--001a11c2f0e0763ccf04dfab4dd9
Content-Type: text/plain; charset=ISO-8859-1

Hi Stefan and David,

Thanks for your help. I'm not sure if I have something here because
obviously I'm far away to understand fully what's going on with libdc and
the controllers.
So, I did some tests with 8160bpp and 800mb/s. I started with a small
height (that means I was getting partially the image) and worked fine. I
increased slowly the height until it stopped working, and that was at an
exact height of 2585px. (At 2586 problems start)

The debug messages at height=2580 are like:

libdc1394 debug: Juju: got iso event, cycle 0x1bf8, header_len 4088
libdc1394 debug: Juju: using cycle 0x19fa (diff was 63750)
libdc1394 debug: Juju: frame latency 63999 us
Image bytes: 4169280
Padding bytes: 480
Position in the DMA ring: 1
Packets per frame: 511
Width: 1616, Height: 2580
libdc1394 debug: Juju: got iso event, cycle 0x2186, header_len 4088
libdc1394 debug: Juju: using cycle 0x1ec8 (diff was 63750)
libdc1394 debug: Juju: frame latency 64009 us
Image bytes: 4169280
Padding bytes: 480
Position in the DMA ring: 2
Packets per frame: 511
Width: 1616, Height: 2580


When height=2590

libdc1394 debug: Juju: got iso event, cycle 0x7995, header_len 4096
libdc1394 debug: Juju: using cycle 0x7796 (diff was 64250)
libdc1394 debug: Juju: frame latency 64584 us
Image bytes: 4201600
Padding bytes: 800
Position in the DMA ring: 0
Packets per frame: 515
Width: 1616, Height: 2600
libdc1394 debug: Juju: got iso event, cycle 0x7998, header_len 24
libdc1394 debug: Juju: using cycle 0x7996 (diff was 64250)
libdc1394 debug: Juju: frame latency 7332 us
Image bytes: 4201600
Padding bytes: 800
Position in the DMA ring: 1
Packets per frame: 515
Width: 1616, Height: 2600
libdc1394 debug: Juju: got iso event, cycle 0x7e64, header_len 4096
libdc1394 debug: Juju: using cycle 0x7c65 (diff was 64250)
libdc1394 debug: Juju: frame latency 64465 us
Image bytes: 4201600
Padding bytes: 800
Position in the DMA ring: 2
Packets per frame: 515
Width: 1616, Height: 2600

That clearly shows that the problems starts when the header_len gets up to
4096. If I'm not wrong this header_len is the result of Pakets per frame*8
right?

So I guess this is related with what Stefan was pointing out? Right?

Any suggestions? Ideas for tests?


2013/6/21 Stefan Richter <stefanr@s5r6.in-berlin.de>

> On Jun 21 Stefan Richter wrote:
> > On Jun 18 Josep Bosch wrote:
> > > > But in my new ubuntu distro 12.04 that is using the new juju stack,
> if
> > > > I set a package size of 9792 the images are totally black or black
> > > > with some horizontal gray stripes... If I set 8160bpp, then I can get
> > > > some good frames, but some are totally black and most of them are
> > > > repeated in the time...
> [...whereas video1394 works...]
> > I think this narrows down the possibilities of problem causes to one of
> > the following, or to an unfortunate combination of the following:
> >
> >   a) The controller's IR DMA unit copes well when programmed by video1394
> >      which AFAIR uses buffer-fill mode, but perhaps has a hardware bug
> >      when programmed by firewire-ohci which uses packet-per-buffer mode
> >      (in a special way even which involves at least two buffers for each
> >      packet).  If such a hardware bug exists, it would obviously be one
> >      which is specific to large packets == large 1394 bandwidth usage.
> >
> >   b) Maybe firewire-ohci has got a bug WRT packets that require buffers
> >      larger than 3x 4096 in total (with headers).
>
> I meant to write:  larger than 2x 4096 bytes i.e. larger than 2 pages
> (The separate header buffer for putting aside the packet header involves
> another page though AFAIU.)
>
> >   c) Maybe libdc1394's juju backend has got a bug.  Not sure how simple
> or
> >      complex the IR DMA buffer handling code in libdc1394 is; maybe it's
> >      simple enough that a libdc1394 developer can eliminate this
> >      possibility a priori.
> --
> Stefan Richter
> -=====-===-= -==- =-=-=
> http://arcgraph.de/sr/
>

--001a11c2f0e0763ccf04dfab4dd9
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Stefan and David,<br><br>Thanks for your help. I&#39;m =
not sure if I have something here because obviously I&#39;m far away to und=
erstand fully what&#39;s going on with libdc and the controllers.<br>So, I =
did some tests with 8160bpp and 800mb/s. I started with a small height (tha=
t means I was getting partially the image) and worked fine. I increased slo=
wly the height until it stopped working, and that was at an exact height of=
 2585px. (At 2586 problems start)<br>
<br>The debug messages at height=3D2580 are like:<br><br><div><div>libdc139=
4 debug: Juju: got iso event, cycle 0x1bf8, header_len 4088</div><div>libdc=
1394 debug: Juju: using cycle 0x19fa (diff was 63750)</div><div>libdc1394 d=
ebug: Juju: frame latency 63999 us</div>
<div>Image bytes: 4169280<br></div><div>Padding bytes: 480</div><div>Positi=
on in the DMA ring: 1</div><div>Packets per frame: 511</div><div>Width: 161=
6, Height: 2580</div><div>libdc1394 debug: Juju: got iso event, cycle 0x218=
6, header_len 4088<br>
</div><div>libdc1394 debug: Juju: using cycle 0x1ec8 (diff was 63750)</div>=
<div>libdc1394 debug: Juju: frame latency 64009 us</div><div>Image bytes: 4=
169280<br></div><div>Padding bytes: 480</div><div>Position in the DMA ring:=
 2</div>
<div>Packets per frame: 511</div><div>Width: 1616, Height: 2580</div></div>=
<div><br></div><div><br></div><div style>When height=3D2590</div><div style=
><br></div><div style><div>libdc1394 debug: Juju: got iso event, cycle 0x79=
95, header_len 4096</div>
<div>libdc1394 debug: Juju: using cycle 0x7796 (diff was 64250)</div><div>l=
ibdc1394 debug: Juju: frame latency 64584 us</div><div>Image bytes: 4201600=
<br></div><div>Padding bytes: 800</div><div>Position in the DMA ring: 0</di=
v>
<div>Packets per frame: 515</div><div>Width: 1616, Height: 2600</div><div>l=
ibdc1394 debug: Juju: got iso event, cycle 0x7998, header_len 24<br></div><=
div>libdc1394 debug: Juju: using cycle 0x7996 (diff was 64250)</div><div>
libdc1394 debug: Juju: frame latency 7332 us</div><div>Image bytes: 4201600=
<br></div><div>Padding bytes: 800</div><div>Position in the DMA ring: 1</di=
v><div>Packets per frame: 515</div><div>Width: 1616, Height: 2600</div>
<div>libdc1394 debug: Juju: got iso event, cycle 0x7e64, header_len 4096<br=
></div><div>libdc1394 debug: Juju: using cycle 0x7c65 (diff was 64250)</div=
><div>libdc1394 debug: Juju: frame latency 64465 us</div><div>Image bytes: =
4201600<br>
</div><div>Padding bytes: 800</div><div>Position in the DMA ring: 2</div><d=
iv>Packets per frame: 515</div><div>Width: 1616, Height: 2600</div><div sty=
le><br>That clearly shows that the problems starts when the header_len gets=
 up to 4096. If I&#39;m not wrong this header_len is the result of Pakets p=
er frame*8 right?<br>
<br>So I guess this is related with what Stefan was pointing out? Right?<br=
><br>Any suggestions? Ideas for tests?<br></div></div></div><div class=3D"g=
mail_extra"><br><br><div class=3D"gmail_quote">2013/6/21 Stefan Richter <sp=
an dir=3D"ltr">&lt;<a href=3D"mailto:stefanr@s5r6.in-berlin.de" target=3D"_=
blank">stefanr@s5r6.in-berlin.de</a>&gt;</span><br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div class=3D"im">On Jun 21 Stefan Richter w=
rote:<br>
&gt; On Jun 18 Josep Bosch wrote:<br>
</div><div class=3D"im">&gt; &gt; &gt; But in my new ubuntu distro 12.04 th=
at is using the new juju stack, if<br>
&gt; &gt; &gt; I set a package size of 9792 the images are totally black or=
 black<br>
&gt; &gt; &gt; with some horizontal gray stripes... If I set 8160bpp, then =
I can get<br>
&gt; &gt; &gt; some good frames, but some are totally black and most of the=
m are<br>
&gt; &gt; &gt; repeated in the time...<br>
</div>[...whereas video1394 works...]<br>
<div class=3D"im">&gt; I think this narrows down the possibilities of probl=
em causes to one of<br>
&gt; the following, or to an unfortunate combination of the following:<br>
&gt;<br>
&gt; =A0 a) The controller&#39;s IR DMA unit copes well when programmed by =
video1394<br>
&gt; =A0 =A0 =A0which AFAIR uses buffer-fill mode, but perhaps has a hardwa=
re bug<br>
&gt; =A0 =A0 =A0when programmed by firewire-ohci which uses packet-per-buff=
er mode<br>
&gt; =A0 =A0 =A0(in a special way even which involves at least two buffers =
for each<br>
&gt; =A0 =A0 =A0packet). =A0If such a hardware bug exists, it would obvious=
ly be one<br>
&gt; =A0 =A0 =A0which is specific to large packets =3D=3D large 1394 bandwi=
dth usage.<br>
&gt;<br>
&gt; =A0 b) Maybe firewire-ohci has got a bug WRT packets that require buff=
ers<br>
&gt; =A0 =A0 =A0larger than 3x 4096 in total (with headers).<br>
<br>
</div>I meant to write: =A0larger than 2x 4096 bytes i.e. larger than 2 pag=
es<br>
(The separate header buffer for putting aside the packet header involves<br=
>
another page though AFAIU.)<br>
<div class=3D"im HOEnZb"><br>
&gt; =A0 c) Maybe libdc1394&#39;s juju backend has got a bug. =A0Not sure h=
ow simple or<br>
&gt; =A0 =A0 =A0complex the IR DMA buffer handling code in libdc1394 is; ma=
ybe it&#39;s<br>
&gt; =A0 =A0 =A0simple enough that a libdc1394 developer can eliminate this=
<br>
&gt; =A0 =A0 =A0possibility a priori.<br>
</div><div class=3D"HOEnZb"><div class=3D"h5">--<br>
Stefan Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D- =3D-=3D-=3D<br>
<a href=3D"http://arcgraph.de/sr/" target=3D"_blank">http://arcgraph.de/sr/=
</a><br>
</div></div></blockquote></div><br></div>

--001a11c2f0e0763ccf04dfab4dd9--

>>>From stefan@stein Sun Jul  7 09:27:34 2013 +0200
In-Reply-To: <CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein>
	<20130621083053.638adc2b@stein>
	<CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>
Date: Wed, 26 Jun 2013 16:26:57 +0200
Message-ID: <CAMpL_JGDdSipAignOToOKNdzKD1kzT_GATTPUZqTke7ssREdXQ@mail.gmail.com>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
From: Josep Bosch <jep250@gmail.com>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net,
        libdc1394-devel <libdc1394-devel@lists.sourceforge.net>,
        David Moore <david.moore@gmail.com>
Content-Type: multipart/alternative; boundary=047d7bd7672029ac0e04e00f7019

--047d7bd7672029ac0e04e00f7019
Content-Type: text/plain; charset=ISO-8859-1

Hi there,

I'm still at the same point... But I was thinking, I have only tried with
64 machines... Do you think it is worthy to try it in a 32 bits machine?

Thanks,


2013/6/21 Josep Bosch <jep250@gmail.com>

> Hi Stefan and David,
>
> Thanks for your help. I'm not sure if I have something here because
> obviously I'm far away to understand fully what's going on with libdc and
> the controllers.
> So, I did some tests with 8160bpp and 800mb/s. I started with a small
> height (that means I was getting partially the image) and worked fine. I
> increased slowly the height until it stopped working, and that was at an
> exact height of 2585px. (At 2586 problems start)
>
> The debug messages at height=2580 are like:
>
> libdc1394 debug: Juju: got iso event, cycle 0x1bf8, header_len 4088
> libdc1394 debug: Juju: using cycle 0x19fa (diff was 63750)
> libdc1394 debug: Juju: frame latency 63999 us
> Image bytes: 4169280
> Padding bytes: 480
> Position in the DMA ring: 1
> Packets per frame: 511
> Width: 1616, Height: 2580
> libdc1394 debug: Juju: got iso event, cycle 0x2186, header_len 4088
> libdc1394 debug: Juju: using cycle 0x1ec8 (diff was 63750)
> libdc1394 debug: Juju: frame latency 64009 us
> Image bytes: 4169280
> Padding bytes: 480
> Position in the DMA ring: 2
> Packets per frame: 511
> Width: 1616, Height: 2580
>
>
> When height=2590
>
> libdc1394 debug: Juju: got iso event, cycle 0x7995, header_len 4096
> libdc1394 debug: Juju: using cycle 0x7796 (diff was 64250)
> libdc1394 debug: Juju: frame latency 64584 us
> Image bytes: 4201600
> Padding bytes: 800
> Position in the DMA ring: 0
> Packets per frame: 515
> Width: 1616, Height: 2600
> libdc1394 debug: Juju: got iso event, cycle 0x7998, header_len 24
> libdc1394 debug: Juju: using cycle 0x7996 (diff was 64250)
> libdc1394 debug: Juju: frame latency 7332 us
> Image bytes: 4201600
> Padding bytes: 800
> Position in the DMA ring: 1
> Packets per frame: 515
> Width: 1616, Height: 2600
> libdc1394 debug: Juju: got iso event, cycle 0x7e64, header_len 4096
> libdc1394 debug: Juju: using cycle 0x7c65 (diff was 64250)
> libdc1394 debug: Juju: frame latency 64465 us
> Image bytes: 4201600
> Padding bytes: 800
> Position in the DMA ring: 2
> Packets per frame: 515
> Width: 1616, Height: 2600
>
> That clearly shows that the problems starts when the header_len gets up to
> 4096. If I'm not wrong this header_len is the result of Pakets per frame*8
> right?
>
> So I guess this is related with what Stefan was pointing out? Right?
>
> Any suggestions? Ideas for tests?
>
>
> 2013/6/21 Stefan Richter <stefanr@s5r6.in-berlin.de>
>
>> On Jun 21 Stefan Richter wrote:
>> > On Jun 18 Josep Bosch wrote:
>> > > > But in my new ubuntu distro 12.04 that is using the new juju stack,
>> if
>> > > > I set a package size of 9792 the images are totally black or black
>> > > > with some horizontal gray stripes... If I set 8160bpp, then I can
>> get
>> > > > some good frames, but some are totally black and most of them are
>> > > > repeated in the time...
>> [...whereas video1394 works...]
>> > I think this narrows down the possibilities of problem causes to one of
>> > the following, or to an unfortunate combination of the following:
>> >
>> >   a) The controller's IR DMA unit copes well when programmed by
>> video1394
>> >      which AFAIR uses buffer-fill mode, but perhaps has a hardware bug
>> >      when programmed by firewire-ohci which uses packet-per-buffer mode
>> >      (in a special way even which involves at least two buffers for each
>> >      packet).  If such a hardware bug exists, it would obviously be one
>> >      which is specific to large packets == large 1394 bandwidth usage.
>> >
>> >   b) Maybe firewire-ohci has got a bug WRT packets that require buffers
>> >      larger than 3x 4096 in total (with headers).
>>
>> I meant to write:  larger than 2x 4096 bytes i.e. larger than 2 pages
>> (The separate header buffer for putting aside the packet header involves
>> another page though AFAIU.)
>>
>> >   c) Maybe libdc1394's juju backend has got a bug.  Not sure how simple
>> or
>> >      complex the IR DMA buffer handling code in libdc1394 is; maybe it's
>> >      simple enough that a libdc1394 developer can eliminate this
>> >      possibility a priori.
>> --
>> Stefan Richter
>> -=====-===-= -==- =-=-=
>> http://arcgraph.de/sr/
>>
>
>

--047d7bd7672029ac0e04e00f7019
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi there,<br><br><div>I&#39;m still at the same point... B=
ut I was thinking, I have only tried with 64 machines... Do you think it is=
 worthy to try it in a 32 bits machine?<br><br>Thanks,<br></div></div><div =
class=3D"gmail_extra">
<br><br><div class=3D"gmail_quote">2013/6/21 Josep Bosch <span dir=3D"ltr">=
&lt;<a href=3D"mailto:jep250@gmail.com" target=3D"_blank">jep250@gmail.com<=
/a>&gt;</span><br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">
<div dir=3D"ltr">Hi Stefan and David,<br><br>Thanks for your help. I&#39;m =
not sure if I have something here because obviously I&#39;m far away to und=
erstand fully what&#39;s going on with libdc and the controllers.<br>So, I =
did some tests with 8160bpp and 800mb/s. I started with a small height (tha=
t means I was getting partially the image) and worked fine. I increased slo=
wly the height until it stopped working, and that was at an exact height of=
 2585px. (At 2586 problems start)<br>

<br>The debug messages at height=3D2580 are like:<br><br><div><div>libdc139=
4 debug: Juju: got iso event, cycle 0x1bf8, header_len 4088</div><div>libdc=
1394 debug: Juju: using cycle 0x19fa (diff was 63750)</div><div>libdc1394 d=
ebug: Juju: frame latency 63999 us</div>

<div>Image bytes: 4169280<br></div><div>Padding bytes: 480</div><div>Positi=
on in the DMA ring: 1</div><div>Packets per frame: 511</div><div>Width: 161=
6, Height: 2580</div><div>libdc1394 debug: Juju: got iso event, cycle 0x218=
6, header_len 4088<br>

</div><div>libdc1394 debug: Juju: using cycle 0x1ec8 (diff was 63750)</div>=
<div>libdc1394 debug: Juju: frame latency 64009 us</div><div>Image bytes: 4=
169280<br></div><div>Padding bytes: 480</div><div>Position in the DMA ring:=
 2</div>

<div>Packets per frame: 511</div><div>Width: 1616, Height: 2580</div></div>=
<div><br></div><div><br></div><div>When height=3D2590</div><div><br></div><=
div><div>libdc1394 debug: Juju: got iso event, cycle 0x7995, header_len 409=
6</div>

<div>libdc1394 debug: Juju: using cycle 0x7796 (diff was 64250)</div><div>l=
ibdc1394 debug: Juju: frame latency 64584 us</div><div>Image bytes: 4201600=
<br></div><div>Padding bytes: 800</div><div>Position in the DMA ring: 0</di=
v>

<div>Packets per frame: 515</div><div>Width: 1616, Height: 2600</div><div>l=
ibdc1394 debug: Juju: got iso event, cycle 0x7998, header_len 24<br></div><=
div>libdc1394 debug: Juju: using cycle 0x7996 (diff was 64250)</div><div>

libdc1394 debug: Juju: frame latency 7332 us</div><div>Image bytes: 4201600=
<br></div><div>Padding bytes: 800</div><div>Position in the DMA ring: 1</di=
v><div>Packets per frame: 515</div><div>Width: 1616, Height: 2600</div>

<div>libdc1394 debug: Juju: got iso event, cycle 0x7e64, header_len 4096<br=
></div><div>libdc1394 debug: Juju: using cycle 0x7c65 (diff was 64250)</div=
><div>libdc1394 debug: Juju: frame latency 64465 us</div><div>Image bytes: =
4201600<br>

</div><div>Padding bytes: 800</div><div>Position in the DMA ring: 2</div><d=
iv>Packets per frame: 515</div><div>Width: 1616, Height: 2600</div><div><br=
>That clearly shows that the problems starts when the header_len gets up to=
 4096. If I&#39;m not wrong this header_len is the result of Pakets per fra=
me*8 right?<br>

<br>So I guess this is related with what Stefan was pointing out? Right?<br=
><br>Any suggestions? Ideas for tests?<br></div></div></div><div class=3D"H=
OEnZb"><div class=3D"h5"><div class=3D"gmail_extra"><br><br><div class=3D"g=
mail_quote">
2013/6/21 Stefan Richter <span dir=3D"ltr">&lt;<a href=3D"mailto:stefanr@s5=
r6.in-berlin.de" target=3D"_blank">stefanr@s5r6.in-berlin.de</a>&gt;</span>=
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div>On Jun 21 Stefan Richter wrote:<br>
&gt; On Jun 18 Josep Bosch wrote:<br>
</div><div>&gt; &gt; &gt; But in my new ubuntu distro 12.04 that is using t=
he new juju stack, if<br>
&gt; &gt; &gt; I set a package size of 9792 the images are totally black or=
 black<br>
&gt; &gt; &gt; with some horizontal gray stripes... If I set 8160bpp, then =
I can get<br>
&gt; &gt; &gt; some good frames, but some are totally black and most of the=
m are<br>
&gt; &gt; &gt; repeated in the time...<br>
</div>[...whereas video1394 works...]<br>
<div>&gt; I think this narrows down the possibilities of problem causes to =
one of<br>
&gt; the following, or to an unfortunate combination of the following:<br>
&gt;<br>
&gt; =A0 a) The controller&#39;s IR DMA unit copes well when programmed by =
video1394<br>
&gt; =A0 =A0 =A0which AFAIR uses buffer-fill mode, but perhaps has a hardwa=
re bug<br>
&gt; =A0 =A0 =A0when programmed by firewire-ohci which uses packet-per-buff=
er mode<br>
&gt; =A0 =A0 =A0(in a special way even which involves at least two buffers =
for each<br>
&gt; =A0 =A0 =A0packet). =A0If such a hardware bug exists, it would obvious=
ly be one<br>
&gt; =A0 =A0 =A0which is specific to large packets =3D=3D large 1394 bandwi=
dth usage.<br>
&gt;<br>
&gt; =A0 b) Maybe firewire-ohci has got a bug WRT packets that require buff=
ers<br>
&gt; =A0 =A0 =A0larger than 3x 4096 in total (with headers).<br>
<br>
</div>I meant to write: =A0larger than 2x 4096 bytes i.e. larger than 2 pag=
es<br>
(The separate header buffer for putting aside the packet header involves<br=
>
another page though AFAIU.)<br>
<div><br>
&gt; =A0 c) Maybe libdc1394&#39;s juju backend has got a bug. =A0Not sure h=
ow simple or<br>
&gt; =A0 =A0 =A0complex the IR DMA buffer handling code in libdc1394 is; ma=
ybe it&#39;s<br>
&gt; =A0 =A0 =A0simple enough that a libdc1394 developer can eliminate this=
<br>
&gt; =A0 =A0 =A0possibility a priori.<br>
</div><div><div>--<br>
Stefan Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D- =3D-=3D-=3D<br>
<a href=3D"http://arcgraph.de/sr/" target=3D"_blank">http://arcgraph.de/sr/=
</a><br>
</div></div></blockquote></div><br></div>
</div></div></blockquote></div><br></div>

--047d7bd7672029ac0e04e00f7019--

>>>From stefan@stein Sun Jul  7 09:27:34 2013 +0200
In-Reply-To: <CAMpL_JGDdSipAignOToOKNdzKD1kzT_GATTPUZqTke7ssREdXQ@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein>
	<20130621083053.638adc2b@stein>
	<CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>
	<CAMpL_JGDdSipAignOToOKNdzKD1kzT_GATTPUZqTke7ssREdXQ@mail.gmail.com>
Date: Fri, 28 Jun 2013 10:52:56 +0200
Message-ID: <CAMpL_JE2KKkVm+ECVwmBXUGO=BuiEvqJKbRxi6pDBA_xMshrfg@mail.gmail.com>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
From: Josep Bosch <jep250@gmail.com>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net,
        libdc1394-devel <libdc1394-devel@lists.sourceforge.net>,
        David Moore <david.moore@gmail.com>
Content-Type: multipart/alternative; boundary=089e014945544cce5804e0330112

--089e014945544cce5804e0330112
Content-Type: text/plain; charset=ISO-8859-1

Hi again,

So finally I think I've found something interesting that can help to find
the root of the problems.

I found that everything is ok in Ubuntu 12.04 until kernel 3.2.0.48, but
from 3.5.0.18 and above problems start.
So, I guess there were some changes between that versions that are causing
some trouble, right?

Let me know how can I help you to find exactly where the problem is.

What I can contribute right now is the output from libdc:

When in 3.2.0.48 (working), when receiving frames is always like:

libdc1394 debug: Juju: got iso event, cycle 0x6ab5, header_len 4096
libdc1394 debug: Juju: using cycle 0x64fe (diff was 182875)
libdc1394 debug: Juju: frame latency 183309 us
Image bytes: 11945472
Padding bytes: 768
Position in the DMA ring: 3
Packets per frame: 1464
Width: 1616, Height: 7392
libdc1394 debug: Juju: got iso event, cycle 0x7453, header_len 4096
libdc1394 debug: Juju: using cycle 0x6e9c (diff was 182875)
libdc1394 debug: Juju: frame latency 183296 us
Image bytes: 11945472
Padding bytes: 768
Position in the DMA ring: 0
Packets per frame: 1464
Width: 1616, Height: 7392

When >3.5 (not working) is like:

libdc1394 debug: Juju: got iso event, cycle 0x4696, header_len 4096
libdc1394 debug: Juju: using cycle 0x4497 (diff was 182875)
libdc1394 debug: Juju: frame latency 3420028 us
Image bytes: 11945472
Padding bytes: 768
Position in the DMA ring: 1
Packets per frame: 1464
Width: 1616, Height: 7392
libdc1394 debug: Juju: got iso event, cycle 0x484e, header_len 3520
libdc1394 debug: Juju: using cycle 0x4697 (diff was 182875)
libdc1394 debug: Juju: frame latency 3570047 us
Image bytes: 11945472
Padding bytes: 768
Position in the DMA ring: 2
Packets per frame: 1464
Width: 1616, Height: 7392


 Thanks!!!




2013/6/26 Josep Bosch <jep250@gmail.com>

> Hi there,
>
> I'm still at the same point... But I was thinking, I have only tried with
> 64 machines... Do you think it is worthy to try it in a 32 bits machine?
>
> Thanks,
>
>
> 2013/6/21 Josep Bosch <jep250@gmail.com>
>
>> Hi Stefan and David,
>>
>> Thanks for your help. I'm not sure if I have something here because
>> obviously I'm far away to understand fully what's going on with libdc and
>> the controllers.
>> So, I did some tests with 8160bpp and 800mb/s. I started with a small
>> height (that means I was getting partially the image) and worked fine. I
>> increased slowly the height until it stopped working, and that was at an
>> exact height of 2585px. (At 2586 problems start)
>>
>> The debug messages at height=2580 are like:
>>
>> libdc1394 debug: Juju: got iso event, cycle 0x1bf8, header_len 4088
>> libdc1394 debug: Juju: using cycle 0x19fa (diff was 63750)
>> libdc1394 debug: Juju: frame latency 63999 us
>> Image bytes: 4169280
>> Padding bytes: 480
>> Position in the DMA ring: 1
>> Packets per frame: 511
>> Width: 1616, Height: 2580
>> libdc1394 debug: Juju: got iso event, cycle 0x2186, header_len 4088
>> libdc1394 debug: Juju: using cycle 0x1ec8 (diff was 63750)
>> libdc1394 debug: Juju: frame latency 64009 us
>> Image bytes: 4169280
>> Padding bytes: 480
>> Position in the DMA ring: 2
>> Packets per frame: 511
>> Width: 1616, Height: 2580
>>
>>
>> When height=2590
>>
>> libdc1394 debug: Juju: got iso event, cycle 0x7995, header_len 4096
>> libdc1394 debug: Juju: using cycle 0x7796 (diff was 64250)
>> libdc1394 debug: Juju: frame latency 64584 us
>> Image bytes: 4201600
>> Padding bytes: 800
>> Position in the DMA ring: 0
>> Packets per frame: 515
>> Width: 1616, Height: 2600
>> libdc1394 debug: Juju: got iso event, cycle 0x7998, header_len 24
>> libdc1394 debug: Juju: using cycle 0x7996 (diff was 64250)
>> libdc1394 debug: Juju: frame latency 7332 us
>> Image bytes: 4201600
>> Padding bytes: 800
>> Position in the DMA ring: 1
>> Packets per frame: 515
>> Width: 1616, Height: 2600
>> libdc1394 debug: Juju: got iso event, cycle 0x7e64, header_len 4096
>> libdc1394 debug: Juju: using cycle 0x7c65 (diff was 64250)
>> libdc1394 debug: Juju: frame latency 64465 us
>> Image bytes: 4201600
>> Padding bytes: 800
>> Position in the DMA ring: 2
>> Packets per frame: 515
>> Width: 1616, Height: 2600
>>
>> That clearly shows that the problems starts when the header_len gets up
>> to 4096. If I'm not wrong this header_len is the result of Pakets per
>> frame*8 right?
>>
>> So I guess this is related with what Stefan was pointing out? Right?
>>
>> Any suggestions? Ideas for tests?
>>
>>
>> 2013/6/21 Stefan Richter <stefanr@s5r6.in-berlin.de>
>>
>>> On Jun 21 Stefan Richter wrote:
>>> > On Jun 18 Josep Bosch wrote:
>>> > > > But in my new ubuntu distro 12.04 that is using the new juju
>>> stack, if
>>> > > > I set a package size of 9792 the images are totally black or black
>>> > > > with some horizontal gray stripes... If I set 8160bpp, then I can
>>> get
>>> > > > some good frames, but some are totally black and most of them are
>>> > > > repeated in the time...
>>> [...whereas video1394 works...]
>>> > I think this narrows down the possibilities of problem causes to one of
>>> > the following, or to an unfortunate combination of the following:
>>> >
>>> >   a) The controller's IR DMA unit copes well when programmed by
>>> video1394
>>> >      which AFAIR uses buffer-fill mode, but perhaps has a hardware bug
>>> >      when programmed by firewire-ohci which uses packet-per-buffer mode
>>> >      (in a special way even which involves at least two buffers for
>>> each
>>> >      packet).  If such a hardware bug exists, it would obviously be one
>>> >      which is specific to large packets == large 1394 bandwidth usage.
>>> >
>>> >   b) Maybe firewire-ohci has got a bug WRT packets that require buffers
>>> >      larger than 3x 4096 in total (with headers).
>>>
>>> I meant to write:  larger than 2x 4096 bytes i.e. larger than 2 pages
>>> (The separate header buffer for putting aside the packet header involves
>>> another page though AFAIU.)
>>>
>>> >   c) Maybe libdc1394's juju backend has got a bug.  Not sure how
>>> simple or
>>> >      complex the IR DMA buffer handling code in libdc1394 is; maybe
>>> it's
>>> >      simple enough that a libdc1394 developer can eliminate this
>>> >      possibility a priori.
>>> --
>>> Stefan Richter
>>> -=====-===-= -==- =-=-=
>>> http://arcgraph.de/sr/
>>>
>>
>>
>

--089e014945544cce5804e0330112
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi again,<br><br>So finally I think I&#39;ve found somethi=
ng interesting that can help to find the root of the problems.<br><br>I fou=
nd that everything is ok in Ubuntu 12.04 until kernel 3.2.0.48, but from 3.=
5.0.18 and above problems start.<br>


So, I guess there were some changes between that versions that are causing =
some trouble, right?<br><br>Let me know how can I help you to find exactly =
where the problem is.<br><br>What I can contribute right now is the output =
from libdc:<br>

<br>When in 3.2.0.48 (working), when receiving frames is always like:<br><b=
r><div>libdc1394 debug: Juju: got iso event, cycle 0x6ab5, header_len 4096<=
br></div><div>libdc1394 debug: Juju: using cycle 0x64fe (diff was 182875)</=
div>

<div>libdc1394 debug: Juju: frame latency 183309 us</div><div>Image bytes: =
11945472<br></div><div>Padding bytes: 768</div><div>Position in the DMA rin=
g: 3</div><div>Packets per frame: 1464</div><div>Width: 1616, Height: 7392<=
/div>

<div>libdc1394 debug: Juju: got iso event, cycle 0x7453, header_len 4096<br=
></div><div>libdc1394 debug: Juju: using cycle 0x6e9c (diff was 182875)</di=
v><div>libdc1394 debug: Juju: frame latency 183296 us</div><div>Image bytes=
: 11945472<br>

</div><div>Padding bytes: 768</div><div>Position in the DMA ring: 0</div><d=
iv>Packets per frame: 1464</div><div>Width: 1616, Height: 7392<br><br>When =
&gt;3.5 (not working) is like:<br><br><div>libdc1394 debug: Juju: got iso e=
vent, cycle 0x4696, header_len 4096</div>
<div>libdc1394 debug: Juju: using cycle 0x4497 (diff was 182875)</div><div>=
libdc1394 debug: Juju: frame latency 3420028 us</div><div>Image bytes: 1194=
5472<br></div><div>Padding bytes: 768</div><div>Position in the DMA ring: 1=
</div>
<div>Packets per frame: 1464</div><div>Width: 1616, Height: 7392</div><div>=
libdc1394 debug: Juju: got iso event, cycle 0x484e, header_len 3520<br></di=
v><div>libdc1394 debug: Juju: using cycle 0x4697 (diff was 182875)</div>
<div>libdc1394 debug: Juju: frame latency 3570047 us</div><div>Image bytes:=
 11945472<br></div><div>Padding bytes: 768</div><div>Position in the DMA ri=
ng: 2</div><div>Packets per frame: 1464</div><div>Width: 1616, Height: 7392=
</div>
</div><div><br></div><br>=A0Thanks!!!<br>
<br><br></div><div class=3D"gmail_extra"><br><br><div class=3D"gmail_quote"=
>2013/6/26 Josep Bosch <span dir=3D"ltr">&lt;<a href=3D"mailto:jep250@gmail=
.com" target=3D"_blank">jep250@gmail.com</a>&gt;</span><br><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">
<div dir=3D"ltr">Hi there,<br><br><div>I&#39;m still at the same point... B=
ut I was thinking, I have only tried with 64 machines... Do you think it is=
 worthy to try it in a 32 bits machine?<br><br>Thanks,<br></div></div><div =
class=3D"HOEnZb">
<div class=3D"h5"><div class=3D"gmail_extra">
<br><br><div class=3D"gmail_quote">2013/6/21 Josep Bosch <span dir=3D"ltr">=
&lt;<a href=3D"mailto:jep250@gmail.com" target=3D"_blank">jep250@gmail.com<=
/a>&gt;</span><br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">

<div dir=3D"ltr">Hi Stefan and David,<br><br>Thanks for your help. I&#39;m =
not sure if I have something here because obviously I&#39;m far away to und=
erstand fully what&#39;s going on with libdc and the controllers.<br>So, I =
did some tests with 8160bpp and 800mb/s. I started with a small height (tha=
t means I was getting partially the image) and worked fine. I increased slo=
wly the height until it stopped working, and that was at an exact height of=
 2585px. (At 2586 problems start)<br>


<br>The debug messages at height=3D2580 are like:<br><br><div><div>libdc139=
4 debug: Juju: got iso event, cycle 0x1bf8, header_len 4088</div><div>libdc=
1394 debug: Juju: using cycle 0x19fa (diff was 63750)</div><div>libdc1394 d=
ebug: Juju: frame latency 63999 us</div>


<div>Image bytes: 4169280<br></div><div>Padding bytes: 480</div><div>Positi=
on in the DMA ring: 1</div><div>Packets per frame: 511</div><div>Width: 161=
6, Height: 2580</div><div>libdc1394 debug: Juju: got iso event, cycle 0x218=
6, header_len 4088<br>


</div><div>libdc1394 debug: Juju: using cycle 0x1ec8 (diff was 63750)</div>=
<div>libdc1394 debug: Juju: frame latency 64009 us</div><div>Image bytes: 4=
169280<br></div><div>Padding bytes: 480</div><div>Position in the DMA ring:=
 2</div>


<div>Packets per frame: 511</div><div>Width: 1616, Height: 2580</div></div>=
<div><br></div><div><br></div><div>When height=3D2590</div><div><br></div><=
div><div>libdc1394 debug: Juju: got iso event, cycle 0x7995, header_len 409=
6</div>


<div>libdc1394 debug: Juju: using cycle 0x7796 (diff was 64250)</div><div>l=
ibdc1394 debug: Juju: frame latency 64584 us</div><div>Image bytes: 4201600=
<br></div><div>Padding bytes: 800</div><div>Position in the DMA ring: 0</di=
v>


<div>Packets per frame: 515</div><div>Width: 1616, Height: 2600</div><div>l=
ibdc1394 debug: Juju: got iso event, cycle 0x7998, header_len 24<br></div><=
div>libdc1394 debug: Juju: using cycle 0x7996 (diff was 64250)</div><div>


libdc1394 debug: Juju: frame latency 7332 us</div><div>Image bytes: 4201600=
<br></div><div>Padding bytes: 800</div><div>Position in the DMA ring: 1</di=
v><div>Packets per frame: 515</div><div>Width: 1616, Height: 2600</div>


<div>libdc1394 debug: Juju: got iso event, cycle 0x7e64, header_len 4096<br=
></div><div>libdc1394 debug: Juju: using cycle 0x7c65 (diff was 64250)</div=
><div>libdc1394 debug: Juju: frame latency 64465 us</div><div>Image bytes: =
4201600<br>


</div><div>Padding bytes: 800</div><div>Position in the DMA ring: 2</div><d=
iv>Packets per frame: 515</div><div>Width: 1616, Height: 2600</div><div><br=
>That clearly shows that the problems starts when the header_len gets up to=
 4096. If I&#39;m not wrong this header_len is the result of Pakets per fra=
me*8 right?<br>


<br>So I guess this is related with what Stefan was pointing out? Right?<br=
><br>Any suggestions? Ideas for tests?<br></div></div></div><div><div><div =
class=3D"gmail_extra"><br><br><div class=3D"gmail_quote">
2013/6/21 Stefan Richter <span dir=3D"ltr">&lt;<a href=3D"mailto:stefanr@s5=
r6.in-berlin.de" target=3D"_blank">stefanr@s5r6.in-berlin.de</a>&gt;</span>=
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div>On Jun 21 Stefan Richter wrote:<br>
&gt; On Jun 18 Josep Bosch wrote:<br>
</div><div>&gt; &gt; &gt; But in my new ubuntu distro 12.04 that is using t=
he new juju stack, if<br>
&gt; &gt; &gt; I set a package size of 9792 the images are totally black or=
 black<br>
&gt; &gt; &gt; with some horizontal gray stripes... If I set 8160bpp, then =
I can get<br>
&gt; &gt; &gt; some good frames, but some are totally black and most of the=
m are<br>
&gt; &gt; &gt; repeated in the time...<br>
</div>[...whereas video1394 works...]<br>
<div>&gt; I think this narrows down the possibilities of problem causes to =
one of<br>
&gt; the following, or to an unfortunate combination of the following:<br>
&gt;<br>
&gt; =A0 a) The controller&#39;s IR DMA unit copes well when programmed by =
video1394<br>
&gt; =A0 =A0 =A0which AFAIR uses buffer-fill mode, but perhaps has a hardwa=
re bug<br>
&gt; =A0 =A0 =A0when programmed by firewire-ohci which uses packet-per-buff=
er mode<br>
&gt; =A0 =A0 =A0(in a special way even which involves at least two buffers =
for each<br>
&gt; =A0 =A0 =A0packet). =A0If such a hardware bug exists, it would obvious=
ly be one<br>
&gt; =A0 =A0 =A0which is specific to large packets =3D=3D large 1394 bandwi=
dth usage.<br>
&gt;<br>
&gt; =A0 b) Maybe firewire-ohci has got a bug WRT packets that require buff=
ers<br>
&gt; =A0 =A0 =A0larger than 3x 4096 in total (with headers).<br>
<br>
</div>I meant to write: =A0larger than 2x 4096 bytes i.e. larger than 2 pag=
es<br>
(The separate header buffer for putting aside the packet header involves<br=
>
another page though AFAIU.)<br>
<div><br>
&gt; =A0 c) Maybe libdc1394&#39;s juju backend has got a bug. =A0Not sure h=
ow simple or<br>
&gt; =A0 =A0 =A0complex the IR DMA buffer handling code in libdc1394 is; ma=
ybe it&#39;s<br>
&gt; =A0 =A0 =A0simple enough that a libdc1394 developer can eliminate this=
<br>
&gt; =A0 =A0 =A0possibility a priori.<br>
</div><div><div>--<br>
Stefan Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D- =3D-=3D-=3D<br>
<a href=3D"http://arcgraph.de/sr/" target=3D"_blank">http://arcgraph.de/sr/=
</a><br>
</div></div></blockquote></div><br></div>
</div></div></blockquote></div><br></div>
</div></div></blockquote></div><br></div>

--089e014945544cce5804e0330112--

>>>From stefan@stein Sun Jul  7 09:26:14 2013 +0200
Date: Sun, 7 Jul 2013 09:26:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
To: Josep Bosch <jep250@gmail.com>
Cc: linux1394-devel@lists.sf.net, libdc1394-devel
 <libdc1394-devel@lists.sourceforge.net>, David Moore
 <david.moore@gmail.com>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
Message-ID: <20130707092614.0476691d@stein>
In-Reply-To: <CAMpL_JE2KKkVm+ECVwmBXUGO=BuiEvqJKbRxi6pDBA_xMshrfg@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein>
	<20130621083053.638adc2b@stein>
	<CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>
	<CAMpL_JGDdSipAignOToOKNdzKD1kzT_GATTPUZqTke7ssREdXQ@mail.gmail.com>
	<CAMpL_JE2KKkVm+ECVwmBXUGO=BuiEvqJKbRxi6pDBA_xMshrfg@mail.gmail.com>
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Jun 28 Josep Bosch wrote:
> I found that everything is ok in Ubuntu 12.04 until kernel 3.2.0.48, but
> from 3.5.0.18 and above problems start.
> So, I guess there were some changes between that versions that are causing
> some trouble, right?

Could you also test the kernels 3.3 and 3.4?  I suppose you can install
them from http://kernel.ubuntu.com/~kernel-ppa/mainline/ or from the
Ubuntu mainline kernel PPA.
-- 
Stefan Richter
-=====-===-= -=== --===
http://arcgraph.de/sr/

>>>From stefan@stein Tue Jul 16 14:50:09 2013 +0200
In-Reply-To: <20130707092614.0476691d@stein>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein>
	<20130621083053.638adc2b@stein>
	<CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>
	<CAMpL_JGDdSipAignOToOKNdzKD1kzT_GATTPUZqTke7ssREdXQ@mail.gmail.com>
	<CAMpL_JE2KKkVm+ECVwmBXUGO=BuiEvqJKbRxi6pDBA_xMshrfg@mail.gmail.com>
	<20130707092614.0476691d@stein>
Date: Mon, 8 Jul 2013 09:50:12 +0200
Message-ID: <CAMpL_JE0iZ2ZfBEG45XPdzS=dgBsUF_ERxEYiJ111KX-W7LZxw@mail.gmail.com>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
From: Josep Bosch <jep250@gmail.com>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net,
        libdc1394-devel <libdc1394-devel@lists.sourceforge.net>,
        David Moore <david.moore@gmail.com>
Content-Type: multipart/alternative; boundary=001a11c20b0663b33904e0fb4b17

--001a11c20b0663b33904e0fb4b17
Content-Type: text/plain; charset=ISO-8859-1

It works on 3.3 kernel, but no on 3.4.
Do you need any more test?


2013/7/7 Stefan Richter <stefanr@s5r6.in-berlin.de>

> On Jun 28 Josep Bosch wrote:
> > I found that everything is ok in Ubuntu 12.04 until kernel 3.2.0.48, but
> > from 3.5.0.18 and above problems start.
> > So, I guess there were some changes between that versions that are
> causing
> > some trouble, right?
>
> Could you also test the kernels 3.3 and 3.4?  I suppose you can install
> them from http://kernel.ubuntu.com/~kernel-ppa/mainline/ or from the
> Ubuntu mainline kernel PPA.
> --
> Stefan Richter
> -=====-===-= -=== --===
> http://arcgraph.de/sr/
>

--001a11c20b0663b33904e0fb4b17
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">It works on 3.3 kernel, but no on 3.4.<br>Do you need any =
more test?</div><div class=3D"gmail_extra"><br><br><div class=3D"gmail_quot=
e">2013/7/7 Stefan Richter <span dir=3D"ltr">&lt;<a href=3D"mailto:stefanr@=
s5r6.in-berlin.de" target=3D"_blank">stefanr@s5r6.in-berlin.de</a>&gt;</spa=
n><br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div class=3D"im">On Jun 28 Josep Bosch wrot=
e:<br>
&gt; I found that everything is ok in Ubuntu 12.04 until kernel 3.2.0.48, b=
ut<br>
&gt; from 3.5.0.18 and above problems start.<br>
&gt; So, I guess there were some changes between that versions that are cau=
sing<br>
&gt; some trouble, right?<br>
<br>
</div>Could you also test the kernels 3.3 and 3.4? =A0I suppose you can ins=
tall<br>
them from <a href=3D"http://kernel.ubuntu.com/~kernel-ppa/mainline/" target=
=3D"_blank">http://kernel.ubuntu.com/~kernel-ppa/mainline/</a> or from the<=
br>
Ubuntu mainline kernel PPA.<br>
<span class=3D"HOEnZb"><font color=3D"#888888">--<br>
Stefan Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D=3D --=3D=3D=3D<br>
<a href=3D"http://arcgraph.de/sr/" target=3D"_blank">http://arcgraph.de/sr/=
</a><br>
</font></span></blockquote></div><br></div>

--001a11c20b0663b33904e0fb4b17--


--MP_/dySn8FPaVYP_n.M3Z6dq5mM--

