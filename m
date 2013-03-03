MIME-Version: 1.0
In-Reply-To: <CAOiRfSWPi2VOHtGC1fEnXeBTeMWEAUM6AEJV2LQdyduQngwZ-w@mail.gmail.com>
References: <CAOiRfSWPi2VOHtGC1fEnXeBTeMWEAUM6AEJV2LQdyduQngwZ-w@mail.gmail.com>
Date: Sun, 3 Mar 2013 17:04:54 +0100
Message-ID: <CAOiRfSW9scZmOBTNUHNBhxQS2tZ=5iz8tmAKAN=SKPECTfrvzw@mail.gmail.com>
Subject: Re: syt handling in amdtp module
From: Robert von Chamier <whrobbr1986@gmail.com>
Content-Type: multipart/alternative; boundary=089e01176b15ad263304d7076612
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--089e01176b15ad263304d7076612
Content-Type: text/plain; charset=ISO-8859-1

OK, i have the answer.
http://mailman.alsa-project.org/pipermail/alsa-devel/2013-March/059903.html

Robert


2013/3/3 Robert von Chamier <whrobbr1986@gmail.com>

> Hello,
> i am working on the firewire amdtp module. My aim is to add the capture
> functionality. Already in my prototype the module captures up to 192k
> sampling rate.
> But ... How i have to handle the syt in the CIP packages?
>
> Do i compare the syt with the corresponding cycle?
> or ...
> Do i take the syt as timestamp for alsa? Is it possible to commit a
> timestamp to alsa for the corresponding samples?
>
> Can you help me?
>
> Robert
>

--089e01176b15ad263304d7076612
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<div=20dir=3D"ltr">OK,=20i=20have=20the=20answer.<div><a=20href=3D"http://m=
ailman.alsa-project.org/pipermail/alsa-devel/2013-March/059903.html">http:/=
/mailman.alsa-project.org/pipermail/alsa-devel/2013-March/059903.html</a><b=
r></div><div>
<br></div><div=20style>Robert</div></div><div=20class=3D"gmail_extra"><br><=
br><div=20class=3D"gmail_quote">2013/3/3=20Robert=20von=20Chamier=20<span=
=20dir=3D"ltr">&lt;<a=20href=3D"mailto:whrobbr1986@gmail.com"=20target=3D"_=
blank">whrobbr1986@gmail.com</a>&gt;</span><br>
<blockquote=20class=3D"gmail_quote"=20style=3D"margin:0=200=200=20.8ex;bord=
er-left:1px=20#ccc=20solid;padding-left:1ex"><div=20dir=3D"ltr"><div>Hello,=
</div><div>i=20am=20working=20on=20the=20firewire=20amdtp=20module.=20My=20=
aim=20is=20to=20add=20the=20capture=20functionality.=20Already=20in=20my=20=
prototype=20the=20module=20captures=20up=20to=20192k=20sampling=20rate.</di=
v>
<div>But=20...=20How=20i=20have=20to=20handle=20the=20syt=20in=20the=20CIP=
=20packages?</div>
<div><br></div><div>Do=20i=20compare=20the=20syt=20with=20the=20correspondi=
ng=20cycle?</div><div>or=20...=A0</div><div>Do=20i=20take=20the=20syt=20as=
=20timestamp=20for=20alsa?=20Is=20it=20possible=20to=20commit=20a=20timesta=
mp=20to=20alsa=20for=20the=20corresponding=20samples?</div>

<div><br></div><div>Can=20you=20help=20me?</div><span=20class=3D"HOEnZb"><f=
ont=20color=3D"#888888"><div><br></div><div>Robert</div></font></span></div>
</blockquote></div><br></div>

--089e01176b15ad263304d7076612--



