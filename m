From: "Alexander Landgraf" <Alexander.Landgraf@Thesycon.de>
Subject: bug in raw1394.c?
Message-ID: <BKENJPGNIININCFIMMCFEEBFCAAA.Alexander.Landgraf@Thesycon.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  4 09:37:03 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hello,

I found a problem while writing to the address space of another node and
getting only an acknowledge as response. This so called unified write
transaction are defined in 1394.a but
seem to be not correctly handled in the current linux1394 stack.

If I send an async write request from my linux pc to the windows pc to an
address below 0xFFFF00000000, the windows pc only answers with an
acknowledge but sends no response.
The same behaviour occurs if I try to send an async write request to another
linux node.

The problem seems to be in raw1394.c in the function queue_complete_cb().
Normally req->packet
is the response packet received from the other node as completion
signification. But in this special case the other node doesn't send a
response packet and it seems that req->packet
is the old (sended) request packet.
And here's the problem: rcode is set with

	int rcode = (packet->header[1] >> 12) & 0xf;

but there isn't any response code in the packet because it's the old request
packet and so
the old destination offset is used instead of the response code.


Any comments are welcome...




