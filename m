MIME-Version: 1.0
References: <CAFvb365w5QXB8kGizFjytkg+Ag_bY_SB5B3LhHx2wSt7dtL1TQ@mail.gmail.com>
 <ZtLpkQguwX2I19rI@iguana.24-8.net>
In-Reply-To: <ZtLpkQguwX2I19rI@iguana.24-8.net>
From: Andrew Ferguson <andrewferguson500@gmail.com>
Date: Mon, 2 Sep 2024 17:07:40 +0100
Message-ID: <CAFvb367Ov3PN0g2cZm+QOWBk9_cH02ovO63h0GiOs76wwSov_g@mail.gmail.com>
Subject: Re: Bug report: Mac Target Disk Mode not working in some cases
Content-Type: multipart/alternative; boundary="00000000000095c1880621252446"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--00000000000095c1880621252446
Content-Type: text/plain; charset="UTF-8"

Hello Takashi, Adam.

Thanks both for the replies (and apologies for the tardiness of my
response).

Takashi, I completely understand that this is of less interest to you - it
is an extremely niche case. Your work on the ALSA drivers is amazing. Just
a few weeks ago I was helping a friend setup a Digidesign 002R on Linux
(thanks to the ALSA drivers). They will be using it to record their
Wurlitzer theatre organ for conversion to a "sample pack" to allow them to
play it digitally on their computer. I also have used a Mackie Onyx 400F
with my 8-track analogue tape recorder, although I managed to break it (the
Mackie) by accidentally looping phantom power into it. There's a Focusrite
Liquid Saffire 56 on ebay I may get as a replacement - I need 192kHz input.

I don't have any experience of kernel development, but I know C through
various work on 5G network stacks. So there is (some!) hope that I will be
able to fumble my way to a solution. Thank you for your advice about the
tracepoint events - I will investigate this. (I'm about to go on a trip
abroad for work reasons, so no / few updates doesn't mean that I'm not
interested in solving this!).

Adam, would you be willing to send me the serial number of the PowerBook G4
you used? That lets me see all of the specs and whether or not it is
similar to mine. Separately (and very much a n00b question!), what's the
best / easiest way to get kernel version 6.8-rc1? is there a specific
distro that ships with development / rc builds of the kernel, or is it
better to install something like Debian Stable and then compile / install a
development build? Ideally I'd replicate your setup to confirm it isn't an
issue on my end.

Thanks!
Andrew

On Sat, 31 Aug 2024 at 10:59, Adam Goldman <adamg@pobox.com> wrote:

> On Sun, Aug 25, 2024 at 09:31:40PM +0100, Andrew Ferguson wrote:
> > I have encountered a bug in that some Macs are not detected in Linux,
> when
> > the Mac is being used in "Target Disk Mode".
> [...]
> > Mac models that do not work:
> > iBook G4
> > Powerbook G4
>
> Hi Andrew,
>
> I did a quick test with kernel 6.8-rc1 and a titanium Powerbook G4
> (powerbook3,4 A1001). I held down T and turned on the Powerbook. After
> about 25 seconds, the FireWire logo appeared on the screen, and the
> drive appeared on Linux as sdb. I was able to read from the drive with
> dd.
>
> Can you provide steps to reproduce the problem?
>
> -- Adam
>

--00000000000095c1880621252446
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

<div dir=3D"ltr">Hello Takashi, Adam.<div><br></div><div>Thanks both for th=
e replies (and apologies for the tardiness of my response).</div><div><br><=
/div><div>Takashi, I completely understand that this is of less interest to=
 you - it is an extremely niche case. Your work on the ALSA drivers is amaz=
ing. Just a few weeks ago I was helping a friend setup a Digidesign 002R on=
 Linux (thanks to the ALSA drivers). They will be using it to record their =
Wurlitzer theatre organ for conversion to a &quot;sample pack&quot; to allo=
w them to play it digitally on their computer. I also have used a=C2=A0Mack=
ie Onyx 400F with my 8-track analogue tape recorder, although I managed to =
break it (the Mackie) by accidentally looping phantom power into it. There&=
#39;s a=C2=A0Focusrite Liquid Saffire 56 on ebay I may get as a replacement=
 - I need 192kHz input.<br></div><div><br></div><div>I don&#39;t have any e=
xperience of kernel development, but I know C through various work on 5G ne=
twork stacks. So there is (some!) hope that I will be able to fumble my way=
 to a solution. Thank you for your advice about the tracepoint events - I w=
ill investigate this. (I&#39;m about to go on a trip abroad for work reason=
s, so no / few updates doesn&#39;t mean that I&#39;m not interested in solv=
ing this!).</div><div><br></div><div>Adam, would you be willing to send me =
the serial number of the PowerBook G4 you used? That lets me see all of the=
 specs and whether or not it is similar to mine. Separately (and very much =
a n00b question!), what&#39;s the best / easiest way to get kernel version =
6.8-rc1? is there a specific distro that ships with development / rc builds=
 of the kernel, or is it better to install something like Debian Stable and=
 then compile / install a development build? Ideally I&#39;d replicate your=
 setup to confirm it isn&#39;t an issue on my end.=C2=A0</div><div><br></di=
v><div>Thanks!</div><div>Andrew</div></div><br><div class=3D"gmail_quote"><=
div dir=3D"ltr" class=3D"gmail_attr">On Sat, 31 Aug 2024 at 10:59, Adam Gol=
dman &lt;<a href=3D"mailto:adamg@pobox.com">adamg@pobox.com</a>&gt; wrote:<br=
></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;=
border-left:1px solid rgb(204,204,204);padding-left:1ex">On Sun, Aug 25, 20=
24 at 09:31:40PM +0100, Andrew Ferguson wrote:<br>
&gt; I have encountered a bug in that some Macs are not detected in Linux, =
when<br>
&gt; the Mac is being used in &quot;Target Disk Mode&quot;.<br>
[...]<br>
&gt; Mac models that do not work:<br>
&gt; iBook G4<br>
&gt; Powerbook G4<br>
<br>
Hi Andrew,<br>
<br>
I did a quick test with kernel 6.8-rc1 and a titanium Powerbook G4 <br>
(powerbook3,4 A1001). I held down T and turned on the Powerbook. After <br>
about 25 seconds, the FireWire logo appeared on the screen, and the <br>
drive appeared on Linux as sdb. I was able to read from the drive with <br>
dd.<br>
<br>
Can you provide steps to reproduce the problem?<br>
<br>
-- Adam<br>
</blockquote></div>

--00000000000095c1880621252446--



