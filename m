Message-ID: <3F30083B.2030203@bitplanet.net>
From: Kristian Hogsberg <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Announce: Nosy, pcilynx based IEEE1394 sniffer
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  5 12:41:09 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I've had this driverlet (I know, it's not a word) lying around for some 
months now, and the recent discussion of IEEE1394 sniffing prompted me 
to eventually release it.  Nosy is a driver I've written for the PCILynx 
IEEE1394 chipset, which puts the card into snoop-mode and then lets 
userspace read out the snooped data. Also, I've written a small 
userspace program, dump, that decodes and prints the packets it reads. 
Taken together, these two can be used as a simple, but definitely 
usable, IEEE1394 packet sniffer.  The gotcha is that you need to have a 
PCILynx based IEEE1394 card, which can be difficult to get.

Source code, "screen shots" and more at: http://bitplanet.net/nosy

best regards,
Kristian




