From: Bernhard Brunner <brn@iis.fhg.de>
Subject: raw1394 dropping packets without notice
Message-ID: <edr8gv46tbr7qphu4fioib5snj43f8au3a@4ax.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  3 11:22:18 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I'm using libraw1394 to receive a stream of about 12 MB/sec over an
iso channel. The sending device produces blocks of 512 bytes.=20

Although this normally works quite well, I sometimes loose packets
without notice. That means, I never get dropped blocks indicated
inside of my raw1394_iso_recv_handler, even if I call
raw1394_loop_iterate rarely to provoke these lost packets. It seems as
if they are already lost somewhere within ohci1394, because I compiled
a kernel with verbose debug settings and inserted a printk statement
at every place where the overflows counter is incremented. However
ther was no output at all. I just got messages denoting an ISO packet
receival (Int 80 I think). But even those stopped after a while if I
didn't call raw1394_loop_iterate.=20
I already made sure that irq_interval was set to 1.=20
Any ideas, why those dropped packets don't get indicated?

One other thing:
I actually need to buffer data for about half a second. This would
require about 8000 buffers at the speed I'm using. However, as I
increase the number of buffers, I observe a significant increase in
system load, that is apparently caused by the 1394 drivers.=20
On a 1.6 GHz machine that's about 20% CPU load for 1000 buffers, but
nearly 70% for 8000 buffers. This can't be normal or is it?=20=20=20

Best regards, Bernhard



