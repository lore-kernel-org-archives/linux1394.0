MIME-Version: 1.0
Date: Sun, 3 Mar 2013 14:36:58 +0100
Message-ID: <CAOiRfSWPi2VOHtGC1fEnXeBTeMWEAUM6AEJV2LQdyduQngwZ-w@mail.gmail.com>
Subject: syt handling in amdtp module
From: Robert von Chamier <whrobbr1986@gmail.com>
Content-Type: multipart/alternative; boundary=089e01176b15a1a37804d70555e9
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--089e01176b15a1a37804d70555e9
Content-Type: text/plain; charset=ISO-8859-1

Hello,
i am working on the firewire amdtp module. My aim is to add the capture
functionality. Already in my prototype the module captures up to 192k
sampling rate.
But ... How i have to handle the syt in the CIP packages?

Do i compare the syt with the corresponding cycle?
or ...
Do i take the syt as timestamp for alsa? Is it possible to commit a
timestamp to alsa for the corresponding samples?

Can you help me?

Robert

--089e01176b15a1a37804d70555e9
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<div dir=3D"ltr"><div>Hello,</div><div>i am working on the firewire amdtp m=
odule. My aim is to add the capture functionality. Already in my prototype =
the module captures up to 192k sampling rate.</div><div>But ... How i have =
to handle the syt in the CIP packages?</div>
<div><br></div><div>Do i compare the syt with the corresponding cycle?</div=
><div>or ...=A0</div><div>Do i take the syt as timestamp for alsa? Is it po=
ssible to commit a timestamp to alsa for the corresponding samples?</div>
<div><br></div><div>Can you help me?</div><div><br></div><div>Robert</div><=
/div>

--089e01176b15a1a37804d70555e9--



