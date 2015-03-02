Message-ID: <54F3EECD.6050200@gmail.com>
Date: Mon, 02 Mar 2015 00:02:05 -0500
From: nick <xerofoify@gmail.com>
MIME-Version: 1.0
Subject: Question about the structure definition,fwnet_partial_datagram, in
	net.c
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Greetings Again Stefan,
I am wondering why in the structure definition, fwnet_partial_datagram we need to change the structure to use only  the sk_buff
structure pointer's data representation of a network packet. This makes no sense to me why we need to change it as all the callers
in the file,net.use a whole sk_buff structure pointer to work with there structure/structure pointer of type,fwnet_partial_datagram.
My question is would you like me remove the fix me in the structure definition or move all functions using structures of the type,
fwnet_partial_datagram to use a redesign of this structure using only the sk_buff structure's data representation of a network packet.
Thanks A Lot,
Nick



