Subject: Re: ISO dropped packets
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <00b101c452e7$d7699380$ebfea8c0@Quassia>
References: <00b101c452e7$d7699380$ebfea8c0@Quassia>
Message-Id: <1087354848.30351.126.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 15 20:01:53 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: konolige@AI.SRI.COM
Cc: 'linux1394 mailing list' <linux1394-devel@lists.sourceforge.net>

On Tue, 2004-06-15 at 10:48, Kurt Konolige wrote:
> Folks, I have a problem when sending high-bandwidth ISO streams.  I'm
> sending two video streams and receiving them using video1394 (2.4.20 and
> 2.6.6 kernels).  Above about 30 MB/s, packets start to get dropped.  It

32MB/s is the maximum bandwidth available for isochronous transfers at
S400. Whenever I do the math based upon the remarks of the 1394 spec, I
get ~37.5MB/s assuming with the reservation for asynch traffic. However,
according to this article and others I have read
http://vsd.pennnet.com/Articles/Article_Display.cfm?Section=Articles&Subsection=Display&ARTICLE_ID=187945
there must be some other factors besides asynch and packet header+crc.

Here is a good exercise... (for my sake too, because everytime I address
this complex topic, it helps reinforce it for me). All iso transmissions
are supposed to allocate bandwidth using a lock transaction on the IRM's
BANDWIDTH_AVAILABLE register. According to the 1394 spec, there is only
4915 units available for iso traffic where a unit is 20ns to transmit a
quadlet (4bytes) at S1600. Let's do PAL DV, for example. Each PAL DV
frame is 144000 bytes at 25fps = 3,600,000 byte/sec. There are 8000
cycles/sec in 1394 iso. DV is transmitted at S100 instead of S1600, so
there is 16X difference.

3,600,000 byte      1 sec   
-------------- * ---------- 
    1 sec        8000 cycle 

   450 byte    16 S100 cy   1 quadlet
= ---------- * ---------- * ---------
   S100 cy     1 S1600 cy    4 byte

= 1800 quadlets/S1600 cycle (bandwidth units)

You can only transfer 2 DV streams simultaneously even though DV is
~3.6MB/s! 

Note that, on a S400 rate, the 4-S400 per 1-S1600 cycles cancels with
the 4 quadlets per byte, so calculation for S400 is easier. Given the
article's alleged 32MB/s:
32*1024*1024 / 8000 = only 4194 bandwidth allocation units.

In summary, I think you are pushing practical bandwidth constraints.





