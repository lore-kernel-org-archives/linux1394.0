Message-ID: <A11077E28200D51182EA00D0B775525306A57F16@xin02.india.hp.com>
From: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Subject: some notes on eth1394 testing
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----_=_NextPart_000_01C33BCD.FB9E531C"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 03:31:28 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

This message is in MIME format. Since your mail reader does not understand
this format, some or all of this message may not be legible.

------_=_NextPart_000_01C33BCD.FB9E531C
Content-Type: text/plain;
	charset="iso-8859-1"

Hi Steve,

We've been doing some testing with the SVN 961 (linux-2.4 branch) version of
code and given below are some notes:

1. MTU
   ===

The eth1394 driver advertises an MTU of 2032 to the above layer. This causes
a problem when interoperating with XP. The ip1394 driver on XP seems to be
setting the MTU to 1500. 

Because of that, when ping we XP with a pkt size of say 4096, the IP layer
on Linux will fragment it based on the MTU of 2032 and send out IP dgrams >
1500 bytes. And it looks like when that happens XP does not like it and
we'll not get any response back at all. Setting the MTU to 1500 in eth1394
solves the problem.

So, I feel to interoperate properly with XP we'll need to set the MTU to
1500.


2. Link Fragmentation - dg_size
   ============================

According to rfc2734, the dg_size field in the link frag. header should be
set to one less than length of the IP datagram. The current code sets it to
the actual length. Because of that we noticed that when we force link frag.
to happen, it does not work with XP (works fine with another Linux box).

To correct it, we made the following change:
on the tx side, while formulating the header:
-       hdr->ff.dg_size = dg_size;
+       hdr->ff.dg_size = dg_size - 1 ;

and in the data handler function on the rx side :
-           dg_size = hdr->ff.dg_size;
+           dg_size = hdr->ff.dg_size + 1;

That fixes the problem.

3. ifconfig - HWaddr len
   =====================
After bringing up the interface we noticed that ifconfig -a prints a 16 byte
HWaddr instead of 8-byte one. "arp -an" output shows 8-byte address
properly. Shouldn't ifconfig -a also show an 8-byte address ? I am not sure
whether that is correct. Looking into this.

4. Link Fragmentation - data corruption
   ====================================

We have noticed some data corruption problem when we force link
fragmentation. This can be quite easily reproduced in the following way:
- load a driver with link frag. enforced on 2 linux boxes.
- on one of them run the NetPIPE server with integrity check option
  (./NPtcp -i)
- on the other one, start the NetPIPE client with the intergrity check:
  (./NPtcp -i -h <ip-addr-of-server>)
- you will see that NetPIPE reports errors. Data corruption occurs even
  with the "-s" option, for streaming (note that -s option has to be given
  on both the server and client).

5. Link Fragmentation - system hang
   ================================

While looking to #4 above, we ran into this one. With Link frag. enforced,
if you ping XP with a pkt size of say 4096, the system immediately hangs.
Note that the same ping to another linux box works fine but with ~70% pkt
loss.

6. Driver load/unload
   ==================

While performing some tests, we noticed the following problem:
After loading, on "ifup", at times, since the broadcast_channel validity bit
will not be set yet, ether1394_init_bc() does a
hpsb_iso_shutdown(priv->iso). After that when we unload the driver,
ether1394_remove_host() also does hpsb_iso_shutdown(priv->iso) and that was
resulting in kernel panic.

To fix this, after doing hpsb_iso_shutdown(priv->iso), reset priv->iso to
NULL. And in the remove_host function, check for the pointer before calling
hpsb_iso_shutdown().

Please let us know if you have any pointers/suggestions for items 3, 4 and
5.

I have attached the diff between 961 and our modified version which I guess
will better describe some of the changes mentioned above. [Please ignore the
verbose printfs that have been added for debugging].

Cheers,
Rampi


------_=_NextPart_000_01C33BCD.FB9E531C
Content-Type: application/octet-stream;
	name="diff.gz"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
	filename="diff.gz"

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
fVT8AJd4uPNfeaqJP9AqAAA=

------_=_NextPart_000_01C33BCD.FB9E531C--



