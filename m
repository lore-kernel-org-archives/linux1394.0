Reply-To: <konolige@AI.SRI.COM>
From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: ISO dropped packets
Message-ID: <00b101c452e7$d7699380$ebfea8c0@Quassia>
MIME-Version: 1.0
In-Reply-To: <1087303700.8716.11.camel@HI260045.de.bosch.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 15 07:49:05 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'linux1394 mailing list' <linux1394-devel@lists.sourceforge.net>

Folks, I have a problem when sending high-bandwidth ISO streams.  I'm
sending two video streams and receiving them using video1394 (2.4.20 and
2.6.6 kernels).  Above about 30 MB/s, packets start to get dropped.  It
isn't a problem with the PCI bus, because both streams are received fine if
I use two separate OHCI cards.  Is it a problem with how the OHCI controller
is programmed?  Has anyone else seen this?

Cheers --Kurt




