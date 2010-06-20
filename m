MIME-Version: 1.0
In-Reply-To: <4C1E1FD2.7040409@s5r6.in-berlin.de>
References: <4C1E1FD2.7040409@s5r6.in-berlin.de>
From: David Moore <david.moore@gmail.com>
Date: Sun, 20 Jun 2010 14:09:25 -0700
Message-ID: <AANLkTilmDaLZd3kRyk4M4pqDFreRXmWxEj_cOS3UCtbt@mail.gmail.com>
Subject: Re: libraw1394 bug: implementation not forward compatible
Content-Type: multipart/alternative; boundary=001636eee55e98226604897c9b08
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--001636eee55e98226604897c9b08
Content-Type: text/plain; charset=ISO-8859-1

Stefan,

Yes, I agree that it seems sensible to stop updating FW_CDEV_VERSION.  It
doesn't really serve a useful purpose for client code.  The returned value
in get_info.version is what clients should use for run-time feature checks.

As an aside, libdc1394 also fills in get_info.version with FW_CDEV_VERSION,
but since libdc1394 uses a local copy of the firewire-cdev header, it has
been safe.  However, it's probably a good idea for libdc1394 to stop using
FW_CDEV_VERSION too so nobody gets any bad ideas.

-David

On Sun, Jun 20, 2010 at 7:04 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de>wrote:

> Hi,
>
> libraw1394's juju backend does the following:
>
>        struct fw_cdev_get_info get_info;
>        ...
>        get_info.version = FW_CDEV_VERSION;
>        ioctl(fd, FW_CDEV_IOC_GET_INFO, &get_info);
>
> FW_CDEV_VERSION is taken from #include <linux/firewire-cdev.h>.
> This is bad:  If an old libraw1394 is compiled against a new kernel
> header, libraw1394 will claim at runtime to support ABI features that
> were not anticipated at the time of implementation of this libraw1394
> version.
>
> I will work around this by freezing FW_CDEV_VERSION in the kernel header
> from now on.
>
> Background:  There are effectively 3 firewire-cdev ABI version numbers
> that are (or should be) independent of each other:
>  - The version implemented by the client, visible as
>    FW_CDEV_IOC_GET_INFO input parameter,
>  - the version implemented by the running kernel, visible as
>    FW_CDEV_IOC_GET_INFO output parameter,
>  - the version of the kernel header file.
>
> The latter may at most be used for preprocessor switches in client
> source code.  If clients fill FW_CDEV_VERSION blindly as their
> implementation level, the get_info.version ioctl input becomes worthless
> for future kernels as a means to provide backwards compatibility with
> old clients.
>
> Now that libraw1394 is already broken that way, we need to leave
> FW_CDEV_VERSION alone.  It is not actually required; switches like
>
>        #ifdef FW_CDEV_IOC_someNewIoctl
> or
>        #ifdef FW_CDEV_EVENT_someNewEvent
>
> works even better than #if FW_CDEV_VERSION >= someMagicVersion.
>
> I will follow up with a kernel patch to freeze FW_CDEV_VERSION and a
> libraw1394 patch to remove the offending usage of FW_CDEV_VERSION.  The
> latter would mostly be meant to prevent that cdev client programmers
> learn wrong things from looking at libraw1394's sources for guidance for
> their own cdev programs.
> --
> Stefan Richter
> -=====-==-=- -==- =-=--
> http://arcgraph.de/sr/
>
>
> ------------------------------------------------------------------------------
> ThinkGeek and WIRED's GeekDad team up for the Ultimate
> GeekDad Father's Day Giveaway. ONE MASSIVE PRIZE to the
> lucky parental unit.  See the prize list and enter to win:
> http://p.sf.net/sfu/thinkgeek-promo
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>

--001636eee55e98226604897c9b08
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

Stefan,<div><br></div><div>Yes, I agree that it seems sensible to stop upda=
ting FW_CDEV_VERSION. =A0It doesn&#39;t really serve a useful purpose for c=
lient code. =A0The returned value in get_info.version is what clients shoul=
d use for run-time feature checks.</div>

<div><br></div><div>As an aside, libdc1394 also fills in get_info.version w=
ith FW_CDEV_VERSION, but since libdc1394 uses a local copy of the firewire-=
cdev header, it has been safe. =A0However, it&#39;s probably a good idea fo=
r libdc1394 to stop using FW_CDEV_VERSION too so nobody gets any bad ideas.=
</div>

<div><br></div><div>-David</div><div><br></div><div><div class=3D"gmail_quo=
te">On Sun, Jun 20, 2010 at 7:04 AM, Stefan Richter <span dir=3D"ltr">&lt;<=
a href=3D"mailto:stefanr@s5r6.in-berlin.de">stefanr@s5r6.in-berlin.de</a>&gt;</span> wrot=
e:<br>

<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;">Hi,<br>
<br>
libraw1394&#39;s juju backend does the following:<br>
<br>
 =A0 =A0 =A0 =A0struct fw_cdev_get_info get_info;<br>
 =A0 =A0 =A0 =A0...<br>
 =A0 =A0 =A0 =A0get_info.version =3D FW_CDEV_VERSION;<br>
 =A0 =A0 =A0 =A0ioctl(fd, FW_CDEV_IOC_GET_INFO, &amp;get_info);<br>
<br>
FW_CDEV_VERSION is taken from #include &lt;linux/firewire-cdev.h&gt;.<br>
This is bad: =A0If an old libraw1394 is compiled against a new kernel<br>
header, libraw1394 will claim at runtime to support ABI features that<br>
were not anticipated at the time of implementation of this libraw1394<br>
version.<br>
<br>
I will work around this by freezing FW_CDEV_VERSION in the kernel header<br>
from now on.<br>
<br>
Background: =A0There are effectively 3 firewire-cdev ABI version numbers<br>
that are (or should be) independent of each other:<br>
 =A0- The version implemented by the client, visible as<br>
 =A0 =A0FW_CDEV_IOC_GET_INFO input parameter,<br>
 =A0- the version implemented by the running kernel, visible as<br>
 =A0 =A0FW_CDEV_IOC_GET_INFO output parameter,<br>
 =A0- the version of the kernel header file.<br>
<br>
The latter may at most be used for preprocessor switches in client<br>
source code. =A0If clients fill FW_CDEV_VERSION blindly as their<br>
implementation level, the get_info.version ioctl input becomes worthless<br>
for future kernels as a means to provide backwards compatibility with<br>
old clients.<br>
<br>
Now that libraw1394 is already broken that way, we need to leave<br>
FW_CDEV_VERSION alone. =A0It is not actually required; switches like<br>
<br>
 =A0 =A0 =A0 =A0#ifdef FW_CDEV_IOC_someNewIoctl<br>
or<br>
 =A0 =A0 =A0 =A0#ifdef FW_CDEV_EVENT_someNewEvent<br>
<br>
works even better than #if FW_CDEV_VERSION &gt;=3D someMagicVersion.<br>
<br>
I will follow up with a kernel patch to freeze FW_CDEV_VERSION and a<br>
libraw1394 patch to remove the offending usage of FW_CDEV_VERSION. =A0The<b=
r>
latter would mostly be meant to prevent that cdev client programmers<br>
learn wrong things from looking at libraw1394&#39;s sources for guidance fo=
r<br>
their own cdev programs.<br>
--<br>
Stefan Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D-=3D- -=3D=3D- =3D-=3D--<br>
<a href=3D"http://arcgraph.de/sr/" target=3D"_blank">http://arcgraph.de/sr/=
</a><br>
<br>
---------------------------------------------------------------------------=
---<br>
ThinkGeek and WIRED&#39;s GeekDad team up for the Ultimate<br>
GeekDad Father&#39;s Day Giveaway. ONE MASSIVE PRIZE to the<br>
lucky parental unit. =A0See the prize list and enter to win:<br>
<a href=3D"http://p.sf.net/sfu/thinkgeek-promo" target=3D"_blank">http://p.=
sf.net/sfu/thinkgeek-promo</a><br>
_______________________________________________<br>
mailing list <a href=3D"mailto:linux1394-devel@lists.sourceforge.net">linux=
1394-devel@lists.sourceforge.net</a><br>
<a href=3D"https://lists.sourceforge.net/lists/listinfo/linux1394-devel" ta=
rget=3D"_blank">https://lists.sourceforge.net/lists/listinfo/linux1394-deve=
l</a><br>
</blockquote></div><br></div>

--001636eee55e98226604897c9b08--



