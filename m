Date: Fri, 20 Jun 2025 09:32:57 +0000
From: AreYouLoco? <areyouloco@paranoici.org>
Subject: Re: Possible regression with the FW643 chipset
In-Reply-To: <aFSbwoRkxkISumSk@marvin.atrad.com.au>
References: <aFSbwoRkxkISumSk@marvin.atrad.com.au>
Message-ID: <42E4440A-11E8-4BD5-B27F-6FB0CBEFC1C8@paranoici.org>
MIME-Version: 1.0
Content-Type: multipart/alternative;
 boundary=----KABRHZYN9KARF1C0ZLBDMF2V51PSFY
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@just42.net>

------KABRHZYN9KARF1C0ZLBDMF2V51PSFY
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Jonathan,

Good you reported it even before I did.

I have 3 different systems with FW643 and the problem persists across all o=
f them. I also have some old thinkpad with TI chipset express-card. No any =
discoverable issue there. So I am quite certain its chipset specific here.

Here is another report of same problematic chipset and user not aware that =
he also used the same one in several tests:
<https://github.com/takaswie/linux-firewire-dkms/issues/59>

Thank you for your interest,

I am willing to build kernels and test patches.

On June 19, 2025 11:22:42 PM UTC, Jonathan Woithe <jwoithe@just42.net> wrot=
e:
>Hi all
>
>The FFADO project has received several reports from people running recent
>kernels which suggest the kernel has stopped detecting bus resets when a
>PCIe FW643 host controller is in use, and (perhaps as a result) is failing
>to enumerate devices on the bus.  This was first reported by a user running
>Fedora 42.  When running Fedora 41 their system would detect firewire
>devices without any issues, and /dev/fw1 was created.  When they upgraded =
to
>Fedora 42, however, /dev/fw1 wasn't being created and the system logs didn=
't
>contain any messages from the firefire subsystem to indicate that any
>devices had been seen.
>
>Another user running Endeavour OS also reported the same trouble.
>
>The failure to detect devices applied when devices were connected at boot
>and if they were plugged in sometime after booting.
>
>Follow up discussions suggest that kernel 6.6 is okay while 6.12 and all
>versions which follow it are not.  The problem only seems to affect users
>with FW643 host controllers.  The precise kernel version that first
>displayed the symptoms is not yet identified.
>
>For those affected by this issue and running kernel 6.14.5, the following
>command sequence usually results in a correctly functioning firewire syste=
m:
>
>    sudo modprobe -r firewire-ohci
>    sudo modprobe -r firewire-core
>    sleep 2
>    sudo modprobe firewire-ohci
>
>It has been reported that this does not work in 6.14.3 or 5.14.4.
>
>Since the reporters are not developers, the kernels they have access to are
>limited to those supported out of the box by their distributions.  A git
>bisect will only be possible if someone with the requisite knowledge can
>also reproduce the problem.  The information to hand at present is therefo=
re
>somewhat incomplete.  It may take some time to obtain a clear picture of
>what might be going on.
>
>Unfortunately I don't personally have a FW643 host controller so I am not
>able to investigate this myself.  For what it's worth, the 6.12.26 kernel =
is
>fine for me when using a TI PCI host controller.
>
>At this stage I was wondering whether there have been any changes between
>the 6.6 and 6.12 kernels within the firewire subsystem (or maybe the PCIe
>subsystem) which could have inadvertently caused this issue with FW643 host
>controllers.
>
>Alternatively, are there any FW643 users who have no problem with device
>detection under a 6.12.x (or later) kernel?  If so this would conclusively
>rule out a kernel issue.
>
>Regards
>  jonathan
>
>
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel

------KABRHZYN9KARF1C0ZLBDMF2V51PSFY
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head></head><body><div dir=3D"auto">Hi Jonathan,<br><br>Good you rep=
orted it even before I did.<br><br>I have 3 different systems with FW643 an=
d the problem persists across all of them. I also have some old thinkpad wi=
th TI chipset express-card. No any discoverable issue there. So I am quite =
certain its chipset specific here.<br><br>Here is another report of same pr=
oblematic chipset and user not aware that he also used the same one in seve=
ral tests:<br>&lt;<a href=3D"https://github.com/takaswie/linux-firewire-dkm=
s/issues/59">https://github.com/takaswie/linux-firewire-dkms/issues/59</a>&=
gt;<br><br>Thank you for your interest,<br><br>I am willing to build kernel=
s and test patches.</div><br><br><div class=3D"gmail_quote"><div dir=3D"aut=
o">On June 19, 2025 11:22:42 PM UTC, Jonathan Woithe &lt;jwoithe@just42.net=
&gt; wrote:</div><blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt=
 0pt 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">
<pre class=3D"k9mail"><div dir=3D"auto">Hi all<br><br>The FFADO project has=
 received several reports from people running recent<br>kernels which sugge=
st the kernel has stopped detecting bus resets when a<br>PCIe FW643 host co=
ntroller is in use, and (perhaps as a result) is failing<br>to enumerate de=
vices on the bus.  This was first reported by a user running<br>Fedora 42. =
 When running Fedora 41 their system would detect firewire<br>devices witho=
ut any issues, and /dev/fw1 was created.  When they upgraded to<br>Fedora 4=
2, however, /dev/fw1 wasn't being created and the system logs didn't<br>con=
tain any messages from the firefire subsystem to indicate that any<br>devic=
es had been seen.<br><br>Another user running Endeavour OS also reported th=
e same trouble.<br><br>The failure to detect devices applied when devices w=
ere connected at boot<br>and if they were plugged in sometime after booting=
.<br><br>Follow up discussions suggest that kernel 6.6 is okay while 6.12 a=
nd all<br>versions which follow it are not.  The problem only seems to affe=
ct users<br>with FW643 host controllers.  The precise kernel version that f=
irst<br>displayed the symptoms is not yet identified.<br><br>For those affe=
cted by this issue and running kernel 6.14.5, the following<br>command sequ=
ence usually results in a correctly functioning firewire system:<br><br>   =
 sudo modprobe -r firewire-ohci<br>    sudo modprobe -r firewire-core<br>  =
  sleep 2<br>    sudo modprobe firewire-ohci<br><br>It has been reported th=
at this does not work in 6.14.3 or 5.14.4.<br><br>Since the reporters are n=
ot developers, the kernels they have access to are<br>limited to those supp=
orted out of the box by their distributions.  A git<br>bisect will only be =
possible if someone with the requisite knowledge can<br>also reproduce the =
problem.  The information to hand at present is therefore<br>somewhat incom=
plete.  It may take some time to obtain a clear picture of<br>what might be=
 going on.<br><br>Unfortunately I don't personally have a FW643 host contro=
ller so I am not<br>able to investigate this myself.  For what it's worth, =
the 6.12.26 kernel is<br>fine for me when using a TI PCI host controller.<b=
r><br>At this stage I was wondering whether there have been any changes bet=
ween<br>the 6.6 and 6.12 kernels within the firewire subsystem (or maybe th=
e PCIe<br>subsystem) which could have inadvertently caused this issue with =
FW643 host<br>controllers.<br><br>Alternatively, are there any FW643 users =
who have no problem with device<br>detection under a 6.12.x (or later) kern=
el?  If so this would conclusively<br>rule out a kernel issue.<br><br>Regar=
ds<br>  jonathan<hr>mailing list linux1394-devel@lists.sourceforge.net<br><=
a href=3D"https://lists.sourceforge.net/lists/listinfo/linux1394-devel">htt=
ps://lists.sourceforge.net/lists/listinfo/linux1394-devel</a><br></div></pr=
e></blockquote></div></body></html>=

------KABRHZYN9KARF1C0ZLBDMF2V51PSFY--



