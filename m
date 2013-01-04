In-Reply-To: <CAObL_7Fc86hUqonJY5ou9tn41Wv9YYayUZVCk+H48PNFsaU3jg@mail.gmail.com>
References: <CAObL_7Fc86hUqonJY5ou9tn41Wv9YYayUZVCk+H48PNFsaU3jg@mail.gmail.com>
MIME-Version: 1.0
Subject: Re: Is physical dma going away?
From: Clemens Ladisch <clemens@ladisch.de>
Date: Fri, 04 Jan 2013 09:53:18 +0100
Message-ID: <f60f530c-d8ea-47bd-ba83-f5f9d78b9334@email.android.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Lutomirski <luto@mit.edu>, linux1394-devel@lists.sourceforge.net

Andrew Lutomirski wrote:
>Are there any plans to make SBP-2 work without physical DMA

Yes (without any definite time frame).

> and to then disable physical DMA completely?

Not by default; it's too useful an optimization.

But we should think about in what circumstances physical DMA can be
enabled safely. It is ultimately impossible to differentiate between
real storage devices and attack devices (because a full SBP
implementation could be added), but if we assume that the user would not
choose to access the device, and that no automatic indexer tries the
same, and that the attacker has no
login (possibly left open) on the
machine, it might be possible to enable DMA only after some amount
of data has been transferred successfully.


Regards,
Clemens




