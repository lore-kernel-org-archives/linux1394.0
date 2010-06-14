MIME-Version: 1.0
In-Reply-To: <4C14F345.1030404@s5r6.in-berlin.de>
References: <20100511161302.GB11700@redhat.com>
	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
	<4C14F345.1030404@s5r6.in-berlin.de>
Date: Mon, 14 Jun 2010 11:15:53 -0700
Message-ID: <AANLkTikwrZkTe0PGGCFy4c8h-YkZCRo_sIOa5XCdZTrV@mail.gmail.com>
Subject: Re: firewire-cdev extensions: multi-channel reception
From: Randy Coulman <rcoulman@gmail.com>
Content-Type: multipart/alternative; boundary=000e0cd25d10b321a90489017a1c
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--000e0cd25d10b321a90489017a1c
Content-Type: text/plain; charset=ISO-8859-1

Let me preface my response by giving a bit of background on our application.

We (Key Technology) use 1394 for real-time isochronous communications
between multiple custom hardware devices and a Linux PC.  We are still
running the old stack on a 2.6.30 kernal at this time.  Fortunately, we
control the hardware/software installation, so we can use what we know works
for us.

We haven't had time to investigate what it would take to bring our app
forward to the new stack.  It could be that there is something in the new
stack that would allow us to do things differently than we do now.  At some
point, we will need to move forward to the new stack.

1.) Should we add multi-channel reception now?
>
>
In some of our systems, we need to support up to 12 simultaneous isochronous
reception streams.  We haven't found a 1394 card that gives us more than 8
IR DMA contexts, so for us, multichannel reception is a critical feature.
Without it, we will be stuck on the old stack indefinitely.

In fact, I believe we funded some development work on multichannel receive
mode at some point in the past.

2.) If we add that, should we also expose single-channel buffer-fill as
> an option?
>
>
This is less critical for us.  When we need < 8 IR contexts, we run with
packet-per-buffer mode due to latency issues.

Thanks,
Randy
-- 
Randy Coulman
rcoulman@gmail.com

--000e0cd25d10b321a90489017a1c
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<div class=3D"gmail_quote"><div>Let me preface my response by giving a bit =
of background on our application.<br><br>We (Key Technology) use 1394 for r=
eal-time isochronous communications between multiple custom hardware device=
s and a Linux PC.=A0 We are still running the old stack on a 2.6.30 kernal =
at this time.=A0 Fortunately, we control the hardware/software installation=
, so we can use what we know works for us.<br>
<br>We haven&#39;t had time to investigate what it would take to bring our =
app forward to the new stack.=A0 It could be that there is something in the=
 new stack that would allow us to do things differently than we do now.=A0 =
At some point, we will need to move forward to the new stack.<br>
<br></div><blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.=
8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">
1.) Should we add multi-channel reception now?<br>
<br></blockquote><div><br>
In some of our systems, we need to support up to 12 simultaneous isochronou=
s=20
reception streams.=A0 We haven&#39;t found a 1394 card that gives us more t=
han
 8 IR DMA contexts, so for us, multichannel reception is a critical feature=
.=A0 Without it, we will be stuck on the old stack indefinitely.<br><br>In =
fact, I believe we funded some development work on multichannel receive mod=
e at some point in the past.<br>
<br></div><blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.=
8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">
2.) If we add that, should we also expose single-channel buffer-fill as<br>
an option?<br>
<br clear=3D"all"></blockquote></div><br>This is less critical for us.=A0 W=
hen we need &lt; 8 IR contexts, we run with packet-per-buffer mode due to l=
atency issues.<br><br>Thanks,<br>Randy<br>-- <br>Randy Coulman<br><a href=
=3D"mailto:rcoulman@gmail.com">rcoulman@gmail.com</a><br>


--000e0cd25d10b321a90489017a1c--



