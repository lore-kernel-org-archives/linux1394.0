Subject: Changes to hpsb_send_packet()
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Message-ID: <m3bs5phxoi.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 09:40:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Hi Manfred,

I just found out that your branch adds a lot stuff to
hpsb_send_packet().  I've looked into it briefly, and I can see it
copies header and data together so we can give the packet to
hpsb_packet_received(). Could you explain why it's necessary now?

Kristian




