References: <1bba6d0c-4509-4387-91a9-e38ae4d851a2@email.android.com>
In-Reply-To: <1bba6d0c-4509-4387-91a9-e38ae4d851a2@email.android.com>
MIME-Version: 1.0
Subject: Re: byte swap capabilities of OHCI
From: Clemens Ladisch <clemens@ladisch.de>
Date: Sun, 21 Aug 2011 09:38:50 +0200
Message-ID: <1ca0e24b-faf3-4020-98b8-544a1685f6c9@email.android.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org, linux1394-devel@lists.sourceforge.net

Stephan Gatzka wrote:
>I'm wondering why the OHCI code does not take advantage of the
>endianess conversion capabilities of the hardware.
>Currently, on the host side it's always little endian.

Most hardware was designed and tested only on
little-endian machines, so it's likely that some chips
do not (correctly) implement this capability.


Regards,
Clemens




