MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <20111019132536.4aa84f05@stein>
References: <20111019132536.4aa84f05@stein>
Date: Wed, 19 Oct 2011 10:09:34 -0700
Message-ID: <CABBVo1nx7Km4a5sgiOwPawiHFVn__M-db468+6QJDrVFWZi2Mw@mail.gmail.com>
Subject: Re: ack-busy handling for old Panasonic-based camcorders
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Oct 19, 2011 at 4:25 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Hi Dan,
>
> to follow-up on the discussion in August, I finally (a) refreshed the
> earlier libraw1394 patch which adds ack-busy retries to all blocking
> transaction APIs, (b) wrote alternative patches for libiec61883 and
> libavc1394/librom1394 which only increase the retry delays that are
> already present at these higher levels.
>
> I am sending these 1 versus 2 patches in replies to this posting. =A0Shal=
l I
> commit the former patch to libraw1394, or would you rather take the latter
> two into libiec61883 and libavc1394/librom1394?

Heh, well, I already tested the libraw1394 patch and gave a positive
report on that approach. So, let's just go with that. I think more
distros will be inclined to update libraw1394 than the other two.
However, it should be noted that this alone is not a cure-all for
dvgrab and Kino with my ill-behaved device. Both of those poll the
AV/C transport status and timecode more frequently that it likes - on
the order of hundred ms.

--=20
+-DRD-+



