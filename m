From: Harold Breeden <hbreeden@microbeef.com>
Subject: RE: Register Access Failure
Date: Wed, 17 Jul 2013 21:19:40 +0000
Message-ID: <28ED8F7C55FF594FB545E0CA2BA3DFD20279A5@SVR-BOI-MAIL1.mwi.internal>
References: <51E6E53F.8030600@microbeef.com>,
	<51E701E5.7080807@hurleysoftware.com>
In-Reply-To: <51E701E5.7080807@hurleysoftware.com>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: "linux1394-devel@lists.sf.net" <linux1394-devel@lists.sf.net>

The result of:
uname -r -v -p -i -o
2.6.32-358.14.1.el6.x86_64 #1 SMP Tue Jul 16 23:51:20 UTC 2013 x86_64 x86_6=
4 GNU/Linux

This is a Dell Latitude E5420 on which I ityesterday I installed Centos 6.3=
 and ran all updates.

Harold D Breeden
FBS Operations
Micro Beef Technologies, Ltd.
720 S Tyler Suite 300
Amarillo, Tx 79101
(800) 858-4330
hbreeden@microbeef.com
________________________________________
From: Peter Hurley [peter@hurleysoftware.com]
Sent: Wednesday, July 17, 2013 15:43
To: Harold Breeden
Cc: linux1394-devel@lists.sf.net
Subject: Re: Register Access Failure

On 07/17/2013 02:41 PM, Harold D Breeden wrote:
> During a shutdown I received the following messages:
>
> firewire_ohci: Register Access Failure please contact
> linux1394-devel.lists.sf.net
> pm_op() pci_pm_suspend+0x0/0x130 Returns -16
> pm: device 0000:00.1a.0 failed to suspend: Error -16
> pm:some devices failed to suspend

What kernel version is this machine running?

Regards,
Peter Hurley


--
This message has been scanned for viruses and
dangerous content by MailScanner, and is
believed to be clean.

