MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <tkrat.f44d70c3a13d4b21@s5r6.in-berlin.de>
References: <tkrat.9a7c74143b0f179f@s5r6.in-berlin.de>
	<tkrat.81f6b5b2d024dbfd@s5r6.in-berlin.de>
	<tkrat.d9c49fb8070e4884@s5r6.in-berlin.de>
	<AANLkTimUeToZ8-OgweXeizh_OGN5eofdyEofK+ckeKTU@mail.gmail.com>
	<4C57CDD0.3000104@s5r6.in-berlin.de>
	<AANLkTi=R3=Q_MOckEgJMEOWesAqqgLWrtYjfZbztwaBp@mail.gmail.com>
	<4C5A8968.1090805@s5r6.in-berlin.de>
	<tkrat.f44d70c3a13d4b21@s5r6.in-berlin.de>
Date: Mon, 4 Oct 2010 21:22:48 -0700
Message-ID: <AANLkTikmfw+jqiYE9Hgf9mJpONoxBOuo4uoiEZ5q1rU2@mail.gmail.com>
Subject: Re: git pull: libraw1394 fixes
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Sep 7, 2010 at 4:16 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Hi Dan,
>
> after I said one month ago that I would address your comments on the
> queued libraw1394 patches, I actually did so now. :-)
>
> Please have a look at the rebuilt "fixes" branch at
>
> =A0 =A0git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git fixes
>
> and pull it into your master if all is well. =A0Changes since your review

Sorry this took so long. I have reviewed and approved them and pushed
them to my repo.

> After these updates there are of course still some things to do, all
> concerning the firewire-core backend:
> =A0- The device removal handling that was noted as incomplete last year
> =A0 =A0or so still needs some care; i.e. handover to different default
> =A0 =A0ioctl fd and iso ioctl fd if necessary (and if possible at all in a
> =A0 =A0given situation).
> =A0- Multichannel iso reception which became available with kernel 2.6.36
> =A0 =A0still should be added to libraw1394. =A0Several weeks ago I starte=
d to
> =A0 =A0implement it but got distracted by real life again. =A0I have got =
the
> =A0 =A0simple part of context setup but still need to implement interrupt
> =A0 =A0handling.
> =A0- As an optimization, raw1394_read could be tweaked to use the
> =A0 =A0kernel's Configuration ROM cache whenever a client attempts to read
> =A0 =A0somewhere in the Config ROM, by means of FW_CDEV_IOC_GET_INFO.
> =A0 =A0This would not only eliminate bus traffic, it would also make all
> =A0 =A0the userspace Config ROM reading code much more robust.
> Plus, readability of the codebase could be improved with more consistent
> and obvious naming of "handle" variables (raw1394_handle vs. fw_handle_t
> vs. ieee1394_handle pointers).

I think it is time to mark the kernel.org as the authoritative repo
and time to declare you as the maintainer now. I do not see it as me
giving up or you taking on anything more. It just seems the natural
course as I have become less involved.

--=20
+-DRD-+



