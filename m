MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <4C57CDD0.3000104@s5r6.in-berlin.de>
References: <tkrat.9a7c74143b0f179f@s5r6.in-berlin.de>
	<tkrat.81f6b5b2d024dbfd@s5r6.in-berlin.de>
	<tkrat.d9c49fb8070e4884@s5r6.in-berlin.de>
	<AANLkTimUeToZ8-OgweXeizh_OGN5eofdyEofK+ckeKTU@mail.gmail.com>
	<4C57CDD0.3000104@s5r6.in-berlin.de>
Date: Tue, 3 Aug 2010 10:27:50 -0700
Message-ID: <AANLkTi=R3=Q_MOckEgJMEOWesAqqgLWrtYjfZbztwaBp@mail.gmail.com>
Subject: Re: [PATCH libraw1394] Update struct fw_cdev_allocate usage for cdev 
	ABI v4 kernel header
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Aug 3, 2010 at 1:05 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Dan Dennedy wrote:
>>> Stefan Richter (11):
>>> =A0 =A0 =A0Fix double free in raw1394_destroy_handle.
>>
>> This is a problem. You seem to be confusing the raw1394_handle for its
[...]
>
> Should the rest of the patches (as far as they aren't as buggy as this
> one) be rebased onto the parent of the bogus patch, or shall the history
> remain as is and only a revert commit appended?

It depends on how you want to use the testing branch. If it is
intended to be disposable, then I am willing to just cherrypick from
it. If you want to keep it as an ongoing branch, then I am fine with a
revert patch.

--=20
+-DRD-+



