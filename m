From: Jork <jork-linux1394-devel@os.inf.tu-dresden.de>
Subject: Re: OHCI 1394 module usage count
In-Reply-To: <20030910091809.GB26408@localhost>
Message-ID: <Pine.A41.4.56.0309101430270.41614@os.inf.tu-dresden.de>
References: <Pine.A41.4.56.0309100951010.25310@os.inf.tu-dresden.de>
 <20030910082141.GA26408@localhost> <Pine.A41.4.56.0309101045400.41614@os.inf.tu-dresden.de>
 <20030910091809.GB26408@localhost>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 10 05:35:41 2003
Content-Type: TEXT/PLAIN; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Arne,

> No, you can=B4t. Let us take ieee1394 and sbp2 as an example.

Right, there the usage count/used by is handled correctly. But I can
remove the ohci 1394 module. And the machine hangs after a couple of time.

> If you can remove one driver while another driver relies on it, it is
> the bug of the referencing driver.

So its a bug in the ieee1394 base driver then?

Jork




