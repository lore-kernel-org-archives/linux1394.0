MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <tkrat.92e0244677f2fc0a@s5r6.in-berlin.de>
References: <tkrat.edaaa9d0f51812e8@s5r6.in-berlin.de>
	<tkrat.92e0244677f2fc0a@s5r6.in-berlin.de>
Date: Sat, 26 Dec 2009 07:57:42 -0800
Message-ID: <27dd34e60912260757yf0b1f76w5c914c104a2dfdf6@mail.gmail.com>
Subject: Re: [PATCH 4/5] firewire, ieee1394: update MAINTAINERS entries
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian Hoegsberg <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Ben Collins <ben.collins@ubuntu.com>

Hi

On Fri, Dec 25, 2009 at 4:36 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Ben and Kristian have not been involved in maintenance of the IEEE 1394
> drivers for quite some time; submitters are not required to Cc them on
> patches.
>
> The linux1394.org domain has been dead for a while and is no longer
> under control of a Linux developer. =A0The current web site of the
> Linux 1394 project is http://ieee1394.wiki.kernel.org/.
>
> The classic drivers/ieee1394/ stack is now obsolete from the development
> point of view, though still a useful alternative in productive use. =A0But
> nobody should attempt to submit style cleanup patches for it or to
> develop new drivers on top of this stack, hence mark its MAINTAINERS
> entry as Obsolete.
>
> drivers/ieee1394/raw1394*, like the rest of the old stack, does not
> receive bigger code changes anymore, hence shrink the MAINTAINERS
> database a bit by dropping raw1394's special entry. =A0If something
> important and urgent is going to come up for raw1394, I will make sure
> that Dan will be notified of it besides via linux1394-devel.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Cc: Ben Collins <ben.collins@ubuntu.com>
> Cc: Dan Dennedy <dan@dennedy.org>
> Cc: Kristian Hoegsberg <krh@bitplanet.net>

Signed-off-by: Dan Dennedy <dan@dennedy.org>

> ---
> =A0MAINTAINERS | =A0 15 +++------------
> =A01 file changed, 3 insertions(+), 12 deletions(-)
>
> Index: linux-2.6.33-rc2/MAINTAINERS
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- linux-2.6.33-rc2.orig/MAINTAINERS
> +++ linux-2.6.33-rc2/MAINTAINERS
> @@ -2169,10 +2169,9 @@ F: =A0 =A0 =A0 drivers/hwmon/f75375s.c
> =A0F: =A0 =A0 include/linux/f75375s.h
>
> =A0FIREWIRE SUBSYSTEM
> -M: =A0 =A0 Kristian Hoegsberg <krh@redhat.com>
> =A0M: =A0 =A0 Stefan Richter <stefanr@s5r6.in-berlin.de>
> =A0L: =A0 =A0 linux1394-devel@lists.sourceforge.net
> -W: =A0 =A0 http://www.linux1394.org/
> +W: =A0 =A0 http://ieee1394.wiki.kernel.org/
> =A0T: =A0 =A0 git git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/=
linux1394-2.6.git
> =A0S: =A0 =A0 Maintained
> =A0F: =A0 =A0 drivers/firewire/
> @@ -2705,22 +2704,14 @@ S: =A0 =A0 =A0Supported
> =A0F: =A0 =A0 drivers/idle/i7300_idle.c
>
> =A0IEEE 1394 SUBSYSTEM
> -M: =A0 =A0 Ben Collins <ben.collins@ubuntu.com>
> =A0M: =A0 =A0 Stefan Richter <stefanr@s5r6.in-berlin.de>
> =A0L: =A0 =A0 linux1394-devel@lists.sourceforge.net
> -W: =A0 =A0 http://www.linux1394.org/
> +W: =A0 =A0 http://ieee1394.wiki.kernel.org/
> =A0T: =A0 =A0 git git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/=
linux1394-2.6.git
> -S: =A0 =A0 Maintained
> +S: =A0 =A0 Obsolete
> =A0F: =A0 =A0 Documentation/debugging-via-ohci1394.txt
> =A0F: =A0 =A0 drivers/ieee1394/
>
> -IEEE 1394 RAW I/O DRIVER
> -M: =A0 =A0 Dan Dennedy <dan@dennedy.org>
> -M: =A0 =A0 Stefan Richter <stefanr@s5r6.in-berlin.de>
> -L: =A0 =A0 linux1394-devel@lists.sourceforge.net
> -S: =A0 =A0 Maintained
> -F: =A0 =A0 drivers/ieee1394/raw1394*
> -
> =A0IEEE 802.15.4 SUBSYSTEM
> =A0M: =A0 =A0 Dmitry Eremin-Solenikov <dbaryshkov@gmail.com>
> =A0M: =A0 =A0 Sergey Lapin <slapin@ossfans.org>
>



