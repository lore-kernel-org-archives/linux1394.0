Message-ID: <4071DB62.6090406@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: Understanding reception latency
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  5 15:21:02 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>
Cc: Dan Maas <dmaas@maasdigital.com>

I'm trying to reduce the latency involved in receiving data with 
multi-channel reads. As I understand it, one has to use DMA_BUFFERFILL. 
I've actually just been specifying DEFAULT, which most go to BUFFERFILL, 
cause it seems to work.

This mode, means what? That the DMA controller on the card won't 
transfer data from the card back to me, until the BUFFER is full, right? 
How does it interplay with the irq frequency setting? And how big is the 
buffer? Is it just buffer_packet_size * bufferCount? Also, I've noticed 
that zero len packets don't make it to me? Is that because they don't 
grow the buffer at all? Or are they being filtered out somewhere else?

-- 
Travis Griggs
Objologist
Key Technology
Achille's Heel?!?! What about "Goliath's Forehead"

-----------------------------------------
This email message is intended only for the addressee(s) and contains information that may be confidential to and/or copyrighted by Key Technology.  If you are not the intended recipient, please notify the sender by reply email and immediately delete this email.  Use, disclosure or reproduction of this email by anyone other than the intended recipient(s) is strictly prohibited.  Any views expressed in the email are those of the individual sender unless the sender expressly states them to be the views of Key Technology.  No representation is made that this email or any attachments are free of viruses.  Virus scanning is recommended and is the responsibility of the recipient.




