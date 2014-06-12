MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <20140612215018.74ee0291@kant>
References: <2449171402585117@web14h.yandex.ru>
	<CABBVo1m+B8-C5h8MY5JXyMj4FS4aE9yyqKYa_u2vYW0wyrG9UQ@mail.gmail.com>
	<437751402595555@web10j.yandex.ru> <20140612215018.74ee0291@kant>
Date: Thu, 12 Jun 2014 13:47:14 -0700
Message-ID: <CABBVo1=aRUyGtRaNADgWVS8tT1ys654Meh4OUQ_ALbfChi0Ogg@mail.gmail.com>
Subject: Re: LibRaw1394 strange behaviour
From: Dan Dennedy <dan@dennedy.org>
Content-Type: multipart/alternative; boundary=089e0129478472812504fba9aa5c
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, =?UTF-8?B?0JvQsNGA0LjQvtC90L7QsiDQlNCw0L3QuNC40Ls=?= <lariondan@yandex.ru>

--089e0129478472812504fba9aa5c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Jun 12, 2014 at 12:50 PM, Stefan Richter <stefanr@s5r6.in-berlin.de>
wrote:

> On Jun 12 =D0=9B=D0=B0=D1=80=D0=B8=D0=BE=D0=BD=D0=BE=D0=B2 =D0=94=D0=B0=
=D0=BD=D0=B8=D0=B8=D0=BB wrote:
> > http://sourceforge.net/projects/libraw1394/ seems dead to me (last
> > published version is libraw1394-2.0.5.tar.gz dated 2009-12-27, last bug
> > report is dated 2010-05-15) and it has a comment from Dave Plater with
> > your e-mail.
> > This was how I found you, actually.
> > http://sourceforge.net/projects/linux1394/ looks even more dead.
>
> These project pages are both dead indeed.  The current libraw1394 project
> web site is http://ieee1394.wiki.kernel.org/.
>
> The libraw1394 tarball download site and source repository are hosted at
> kernel.org as well.
>
> The malinglist addresses for libraw1394 related topics have not changed;
> the sf.net mailinglists are still current.  These are the same
> mailinglists that are used for Linux IEEE 1394 kernel driver related
> discussions.
>
> I am currently maintaining libraw1394 and am also administrating the
> linux1394-*@sf.net mailinglists.  But I am not able to administrate the
> two old project sites at sf.net.
>
>
Neither do I have admin rights to these projects to change their
descriptions or web site links. Stefan, perhaps you can file a ticket with
SourceForge to either get admin access or to request they be closed. Since
you can point to your documented maintainership role as the Linux subsystem
maintainer, I suspect you may get resolution easily.


> > So chances are no one will answer the mailing list.
> >
> > I have to say one more thing, though. The dc1394 library by Damien
> > Douxchamps does not work with Juju driver (which means "on 99% of modern
> > Linux systems") through LibRaw.
> > Instead, it opens the /dev/fw* nodes directly and calls the ioctls.
> > This is why it doesn't suffer from that byte swap and produces correct
> > GUIDs etc.
>
> libraw1394 based application programs which read remote or local node's
> Configuration ROM through raw1394_read do not suffer from any byte order
> issue either.  Try for example gscanbus.
>
> raw1394_get_config_rom has possibly regressed though.
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D- -=3D=3D--
> http://arcgraph.de/sr/
>



--=20
+-DRD-+

--089e0129478472812504fba9aa5c
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On T=
hu, Jun 12, 2014 at 12:50 PM, Stefan Richter <span dir=3D"ltr">&lt;<a href=
=3D"mailto:stefanr@s5r6.in-berlin.de" target=3D"_blank">stefanr@s5r6.in-berlin.de</a>&gt;=
</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div class=3D"">On Jun 12 =D0=9B=D0=B0=D1=80=
=D0=B8=D0=BE=D0=BD=D0=BE=D0=B2 =D0=94=D0=B0=D0=BD=D0=B8=D0=B8=D0=BB wrote:<=
br>
&gt; <a href=3D"http://sourceforge.net/projects/libraw1394/" target=3D"_bla=
nk">http://sourceforge.net/projects/libraw1394/</a> seems dead to me (last<=
br>
&gt; published version is libraw1394-2.0.5.tar.gz dated 2009-12-27, last bu=
g<br>
&gt; report is dated 2010-05-15) and it has a comment from Dave Plater with=
<br>
&gt; your e-mail.<br>
&gt; This was how I found you, actually.<br>
&gt; <a href=3D"http://sourceforge.net/projects/linux1394/" target=3D"_blan=
k">http://sourceforge.net/projects/linux1394/</a> looks even more dead.<br>
<br>
</div>These project pages are both dead indeed. =C2=A0The current libraw139=
4 project<br>
web site is <a href=3D"http://ieee1394.wiki.kernel.org/" target=3D"_blank">=
http://ieee1394.wiki.kernel.org/</a>.<br>
<br>
The libraw1394 tarball download site and source repository are hosted at<br>
<a href=3D"http://kernel.org" target=3D"_blank">kernel.org</a> as well.<br>
<br>
The malinglist addresses for libraw1394 related topics have not changed;<br>
the <a href=3D"http://sf.net" target=3D"_blank">sf.net</a> mailinglists are=
 still current. =C2=A0These are the same<br>
mailinglists that are used for Linux IEEE 1394 kernel driver related<br>
discussions.<br>
<br>
I am currently maintaining libraw1394 and am also administrating the<br>
linux1394-*@<a href=3D"http://sf.net" target=3D"_blank">sf.net</a> mailingl=
ists. =C2=A0But I am not able to administrate the<br>
two old project sites at <a href=3D"http://sf.net" target=3D"_blank">sf.net=
</a>.<br>
<div class=3D""><br></div></blockquote><div><br></div><div>Neither do I hav=
e admin rights to these projects to change their descriptions or web site l=
inks. Stefan, perhaps you can file a ticket with SourceForge to either get =
admin access or to request they be closed. Since you can point to your docu=
mented maintainership role as the Linux subsystem maintainer, I suspect you=
 may get resolution easily.</div>
<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex"><div class=3D"">
&gt; So chances are no one will answer the mailing list.<br>
&gt; =C2=A0<br>
&gt; I have to say one more thing, though. The dc1394 library by Damien<br>
&gt; Douxchamps does not work with Juju driver (which means &quot;on 99% of=
 modern<br>
&gt; Linux systems&quot;) through LibRaw.<br>
&gt; Instead, it opens the /dev/fw* nodes directly and calls the ioctls.<br>
&gt; This is why it doesn&#39;t suffer from that byte swap and produces cor=
rect<br>
&gt; GUIDs etc.<br>
<br>
</div>libraw1394 based application programs which read remote or local node=
&#39;s<br>
Configuration ROM through raw1394_read do not suffer from any byte order<br>
issue either. =C2=A0Try for example gscanbus.<br>
<br>
raw1394_get_config_rom has possibly regressed though.<br>
<div class=3D"HOEnZb"><div class=3D"h5">--<br>
Stefan Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D- -=3D=3D--<br>
<a href=3D"http://arcgraph.de/sr/" target=3D"_blank">http://arcgraph.de/sr/=
</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><div><br></div>-- <br>=
+-DRD-+
</div></div>

--089e0129478472812504fba9aa5c--



