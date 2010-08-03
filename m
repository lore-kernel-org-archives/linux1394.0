MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <tkrat.d9c49fb8070e4884@s5r6.in-berlin.de>
References: <tkrat.9a7c74143b0f179f@s5r6.in-berlin.de>
	<tkrat.81f6b5b2d024dbfd@s5r6.in-berlin.de>
	<tkrat.d9c49fb8070e4884@s5r6.in-berlin.de>
Date: Mon, 2 Aug 2010 21:50:56 -0700
Message-ID: <AANLkTi=gxat0gxVRd7_Psm8L7Dk99N_459C20jTV-0uh@mail.gmail.com>
Subject: Re: [PATCH libraw1394] Update struct fw_cdev_allocate usage for cdev 
	ABI v4 kernel header
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

More review.

On Fri, Jul 23, 2010 at 6:11 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> The "testing" branch is based on a "fixes" branch which in turn is based
> on the "master" branch which is identical with Dan's canonical master
> branch.
>
> Sometime soon I am going to ask Dan to pull either what is currently in
> "fixes" or what is currently in "testing", depending on what was merged
> into the mainline kernel until then. =A0Linus will apparently open the
> next merge window very soon; he might release 2.6.35 perhaps already
> next week.
>
>
> Current content of libraw1394.git fixes:
> ----------------------------------------
> Stefan Richter (11):
> =A0 =A0 =A0Add missing malloc failure checks.

ok

> =A0 =A0 =A0Fix raw1394_iso_stop on the new firewire backend.

ok

> =A0 =A0 =A0Treat the kernel's iso context handle as opaque item.

+	handle->iso.kernel_handle =3D create.handle;
does this depend on a kernel revision to supply a valid handle?

> =A0 =A0 =A0Always imply iso shutdown in fw_destroy_handle

ok

> =A0 =A0 =A0tools/testlibraw: Fix a harmless format string bug.

ok

> =A0 =A0 =A0tools/dumpiso: Add write() return code checks, fix harmless fo=
rmat string bug.

ok

> =A0 =A0 =A0Do not use a random FW_CDEV_VERSION as our implemented ABI ver=
sion

ok

> =A0 =A0 =A0Rename a few kernel ABI testing helpers.

ok

> =A0 =A0 =A0Fix FCP and ARM source node ID on new firewire backend.
> =A0 =A0 =A0Filter incoming requests per card.

Ugly situation before the patches, but I have not yet tested this, and
I do not know when I will be able to (don't make custom kernels much
these days). Same goes for 2 more recent commits:
Update struct fw_cdev_allocate_usage for cdev v4 kernel header.
Implement raw1394_(start)phy_packet_write() on new firewire backend

to which I ask "new?" ;-)

--=20
+-DRD-+



