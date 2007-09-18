Subject: Receiving 2 packets per iso cycle from a single device
From: Damien Douxchamps <ddouxcha@is.naist.jp>
Date: Tue, 18 Sep 2007 11:42:10 +0900
Message-Id: <1190083330.5202.37.camel@spiff>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>
Cc: libdc1394 development list <libdc1394-devel@lists.sourceforge.net>

Dear all,

I am testing an IIDC camera (Grasshopper from Point Grey) that can send
2 packets per cycle in isochronous mode. The reason for this strange
behaviour is that the bandwidth is not fully used when a single packet
of the maximum size is sent. Example in S800:

Max. packet size allowed is 8192
Max. isochronous bandwidth is 100MB/s * 80% = 80MB/sec
8192 * 8000 cycles/sec = 64MB/sec

Thus, 80-64=16MB/sec are lost when a single device is using the maximum
allowed. This prompted the engineers to send two packets per cycle to
fully use the bandwidth.

I have tried to use this camera with the latest libdc1394 (SVN 432) and
kernel 2.6.20 (legacy stack, not juju) but I can only get one packet per
cycle. I presume it's the first one and that the second one is lost.

Another thing that may pose problem is how the requested packet size is
split between the first and the second packet: we know their total size,
but there's no formal rule on how to split it. Example: for a total
requested size of 9000 (over the 8192 limit), the camera may send two
packets of size 4500, or 8192 + 808 or...

Is there a way to have this two-packets-per-cycle thing supported? I'm
willing to spend some time on this but I'm not that familiar with kernel
hacking so I will definitely need some pointers ;)

Cheers,

Damien

-- 
  _    Damien 高原 Douxchamps
 ('-   Assistant Professor
 //\   Image Processing Laboratory, NAIST
 V_/_  http://damien.douxchamps.net/




