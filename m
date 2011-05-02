Subject: Re: Looping Isoch Programs?
Mime-Version: 1.0 (Apple Message framework v1084)
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4DBE5E64.4060004@ladisch.de>
Date: Mon, 2 May 2011 13:47:05 -0400
Message-Id: <98F446A1-21F4-467F-BD7B-15C1E794C358@mhlabs.com>
References: <F5C695A2-9A8C-4EDD-AEEA-1AE06857C232@mhlabs.com>
	<4DBA6B9F.4090807@ladisch.de> <4DBE5E64.4060004@ladisch.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net


On May 2, 2011, at 3:33 AM, Clemens Ladisch wrote:

> Another thing:  If you _know_ that all your PCI bridges never delay
> posted writes for too long, you could make flush_writes() a NOP on your
> architecture.

Well, I am not sure that I know it, but making flush_writes() a NOP does no=
t appear to break anything (yet!) on this HW. It definitely speeds up ohci_=
queue_iso() by about 40%.=20

I'm going to apply your patch to batch the WAKE bit and see where that leav=
es me.=20

Thanks!

B.J. Buchalter
Metric Halo=20
http://www.mhlabs.com
=09





