MIME-Version: 1.0
In-Reply-To: <4A165CED.8030601@s5r6.in-berlin.de>
References: <tkrat.d86e749d664670a9@s5r6.in-berlin.de>
	<ac3eb2510905211001m77eda9e4gb73001d504fd5376@mail.gmail.com> 
	<4A159899.20506@s5r6.in-berlin.de> <4A165CED.8030601@s5r6.in-berlin.de>
From: Kay Sievers <kay.sievers@vrfy.org>
Date: Fri, 22 May 2009 13:23:08 +0200
Message-ID: <ac3eb2510905220423h23e7aca1u3bc7c204db551eb0@mail.gmail.com>
Subject: Re: [PATCH udev] rules: set group ownership of new firewire driver 
	device files
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-hotplug@vger.kernel.org

On Fri, May 22, 2009 at 10:06, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Would it work if I implement the discussed aggregate fw_device attribute
> (i.e. the concatenation of significant attributes of all children) and se=
nd
> an KOBJ_CHANGE event when units were recreated? =C2=A0Do change events tr=
igger
> the necessary actions to update ownership and ACL?

Yes, that sounds fine.

> One other thing which I forgot yesterday:
>
> We actually already have an attribute which exists when an fw_device
> KOBJ_ADD event happens and includes information about all children. Howev=
er,
> it is a binary blob (config_rom, a dump of the device description from wh=
ich
> also ATTR{specifier_id} and ATTR{version} are derived; format is defined =
in
> IEEE 1212, contents defined in various higher level protocol specs) --- a=
nd
> since the firewire-core has a config ROM parser anyway, we do not really
> want to duplicate this parser in userspace for basic purposes like setting
> device file ownership/ ACLs/ symlinks and the likes.

That sounds like the USB "descriptors" file. Yes, it would be nice if
we can have that in an easily readable format in syfs without the need
for a parser.

Kay



