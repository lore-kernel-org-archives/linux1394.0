MIME-Version: 1.0
From: Forest Crossman <cyrozap@gmail.com>
Date: Thu, 3 Oct 2019 00:18:24 -0500
Message-ID: <CAO3ALPxpRjbV5w-FofOuGF63Dzy3BOv6HNnrO2rQ3sTUdARC_A@mail.gmail.com>
Subject: Firewire host controller fails to function on kernel with 64k pages
Content-Type: multipart/alternative; boundary="000000000000b110500593fab778"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--000000000000b110500593fab778
Content-Type: text/plain; charset="UTF-8"

Hi, all,

I have a Syba SY-PEX30016 Firewire host controller card (TI XIO2213B-based)
that I'm trying to use on a POWER9 system (RaptorCS Talos II), and while
the driver loads fine and recognizes the host controller, devices fail to
enumerate, and trying to interact with any devices on the bus fails. For
example, lsfirewirephy from linux-firewire-utils reports a timeout, and
increasing that timeout didn't resolve the problem. On a hunch, I tried
booting with a kernel configured for 4k pages (the default page size on
this platform is 64k) and it seems to work now, or at least it works well
enough for lsfirewirephy to work.

I'd like to try to fix this issue so the driver works with kernels built
with a 64k page size. If anyone knows where in the driver the issue might
be, please let me know.

Here's my dmesg output: https://paste.debian.net/hidden/f20f70cf/

I set `/sys/module/firewire_ohci/parameters/debug` set to 7 just before I
plugged in a Canopus ADVC-100 at timestamp 124.526862, and
timestamp 215.392596 is when I tried running lsfirewirephy and it reported
a "timeout" error twice.

I'm going to start digging into the kernel sources now, but if anyone
already knows what the fix needs to be and wants to save me a bunch of
time, I'll graciously accept any help offered. Also, if more information is
needed to figure that out, please let me know and I'll send it.

Thanks,

Forest

--000000000000b110500593fab778
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

<div dir=3D"ltr">Hi, all,<br><br>I have a Syba SY-PEX30016 Firewire host co=
ntroller card (TI XIO2213B-based) that I&#39;m trying to use on a POWER9 sy=
stem (RaptorCS Talos II), and while the driver loads fine and recognizes th=
e host controller, devices fail to enumerate, and trying to interact with a=
ny devices on the bus fails. For example, lsfirewirephy from linux-firewire=
-utils reports a timeout, and increasing that timeout didn&#39;t resolve th=
e problem. On a hunch, I tried booting with a kernel configured for 4k page=
s (the default page size on this platform is 64k) and it seems to work now,=
 or at least it works well enough for lsfirewirephy to work.<br><br>I&#39;d=
 like to try to fix this issue so the driver works with kernels built with =
a 64k page size. If anyone knows where in the driver the issue=C2=A0might b=
e, please let me know.<br><br>Here&#39;s my dmesg output:=C2=A0<a href=3D"h=
ttps://paste.debian.net/hidden/f20f70cf/">https://paste.debian.net/hidden/f=
20f70cf/</a><div><br></div><div>I set `/sys/module/firewire_ohci/parameters=
/debug` set to 7 just before I plugged in a Canopus ADVC-100 at timestamp 1=
24.526862, and timestamp=C2=A0215.392596 is when I tried running lsfirewire=
phy and it reported a &quot;timeout&quot; error twice.<div><br></div><div>I=
&#39;m going to start digging into the kernel sources now, but if anyone al=
ready knows what the fix needs to be and wants to save me a bunch of time, =
I&#39;ll graciously accept any help offered. Also, if more information is n=
eeded to figure that out, please let me know and I&#39;ll send it.</div><di=
v><br></div><div>Thanks,</div><div><br></div><div>Forest</div></div></div>

--000000000000b110500593fab778--



