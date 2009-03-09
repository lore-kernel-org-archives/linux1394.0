MIME-Version: 1.0
Sender: hoegsberg@gmail.com
In-Reply-To: <49B105F0.3040609@s5r6.in-berlin.de>
References: <49B105F0.3040609@s5r6.in-berlin.de>
Date: Mon, 9 Mar 2009 10:24:47 -0400
Message-ID: <59ad55d30903090724u50d63527g6062e05e4efb0715@mail.gmail.com>
Subject: Re: license statement in exported kernel header
From: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, David Moore <dcm@acm.org>

On Fri, Mar 6, 2009 at 7:16 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Hi Kristian,
>
> <linux/firewire-cdev.h> contains a note that it is licensed under GPL v2
> or later. =C2=A0Yet the header is surely meant to be included by programs
> with arbitrary licenses. =C2=A0Furthermore, the libdc1394 project prefers=
 to
> carry a copy of this header in their own source distribution. =C2=A0libdc=
1394
> is licensed under LGPL v2.1.
>
> How do we clarify this? =C2=A0Perhaps simply remove the license statement
> (but keep the copyright line of course)?

Mistake on my part - you're right this is meant to be included by any
program. We should use a pretty liberal license - what's the standard
choice?  I guess MIT or BSD would work, and since it's just a header
LGPL would probably be fine too.  No strong preference here.

Kristian



