Message-ID: <45B51369.1060408@redhat.com>
Date: Mon, 22 Jan 2007 14:41:29 -0500
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [-mm patch] drivers/firewire/: cleanups
References: <20070111222627.66bb75ab.akpm@osdl.org>
	<20070122181736.GU9093@stusta.de>
In-Reply-To: <20070122181736.GU9093@stusta.de>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@stusta.de>
Cc: Andrew Morton <akpm@osdl.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Adrian Bunk wrote:
> On Thu, Jan 11, 2007 at 10:26:27PM -0800, Andrew Morton wrote:
>> ...
>> Changes since 2.6.20-rc3-mm1:
>> ...
>>  git-ieee1394.patch
>> ...
>>  git trees
>> ...
>=20
>=20
> This patch contains the following cleanups:
> - "extern inline" -> "static inline"

I guess that's fine, I do like how extern inline will never generate code a=
nd=20
that gcc warns on missing prototype for these case is more of a gcc bug.  N=
ot=20
a big deal though, it's more worthwhile to track down real missing prototyp=
e=20
offenders.

> - fw-topology.c: make struct fw_node_create static

Looks good.

Signed-off-by: Kristian H=C3=B8gsberg <krh@redhat.com>





