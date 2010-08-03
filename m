MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <tkrat.d9c49fb8070e4884@s5r6.in-berlin.de>
References: <tkrat.9a7c74143b0f179f@s5r6.in-berlin.de>
	<tkrat.81f6b5b2d024dbfd@s5r6.in-berlin.de>
	<tkrat.d9c49fb8070e4884@s5r6.in-berlin.de>
Date: Mon, 2 Aug 2010 21:19:32 -0700
Message-ID: <AANLkTimUeToZ8-OgweXeizh_OGN5eofdyEofK+ckeKTU@mail.gmail.com>
Subject: Re: [PATCH libraw1394] Update struct fw_cdev_allocate usage for cdev 
	ABI v4 kernel header
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

I started looking at this.

On Fri, Jul 23, 2010 at 6:11 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Just in case that there will be no objections to the corresponding
> kernel patch, and somebody wants to try this stuff conveniently, I
> pushed this out to kernel.org's libraw1394 mirror repo into its testing
> branch.
>
> git clone or pull:
> =A0 =A0git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git testing
>
> gitweb:
> =A0 =A0http://git.kernel.org/?p=3Dlibs/ieee1394/libraw1394.git;a=3Dshortl=
og;h=3Drefs/heads/testing
>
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
> Peter Hurley (1):
> =A0 =A0 =A0Fix for overlooked device HUP with 'firewire' stack

ok

> Stefan Richter (11):
> =A0 =A0 =A0Fix double free in raw1394_destroy_handle.

This is a problem. You seem to be confusing the raw1394_handle for its
nested (mode) handle. In the first hunk, if we fail to get fw_handle,
then we return NULL, but nothing has deallocated the raw1394 handle.
Also, the placement into an else is arbitrary due to preceding
successes already returning.

In the second hunk, raw1394_destroy_handle() now leaks the raw1394
handle. The mode-specific handle does not even have access to the
raw1394 handle in order to deallocate it.

--=20
+-DRD-+



