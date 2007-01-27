Date: Fri, 26 Jan 2007 23:39:11 -0800
From: Andrew Morton <akpm@osdl.org>
Subject: Re: In-tree version of new FireWire drivers available
Message-Id: <20070126233911.7ebf96ac.akpm@osdl.org>
In-Reply-To: <59ad55d30701231948u5f1e02d8x3d06553cb373e5be@mail.gmail.com>
References: <59ad55d30701231948u5f1e02d8x3d06553cb373e5be@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Kristian =?ISO-8859-1?B?SPhnc2Jlcmci?= <krh@bitplanet.net>"@osdl.org
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-kernel@vger.kernel.org

On Tue, 23 Jan 2007 22:48:15 -0500
"Kristian H=F8gsberg" <krh@bitplanet.net> wrote:

> I've moved the new FireWire stack to an in-tree git repository and
> moved over the missing patches from my out-of-tree version.

arm:

drivers/firewire/fw-device.c: In function `fw_device_init':
drivers/firewire/fw-device.c:495: warning: implicit declaration of function=
 `cmpxchg'=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20

We can't use cmpxchg in generic code.



