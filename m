Message-ID: <4052517E.3080902@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Nosy status
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 12 16:11:08 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, linux1394-user@lists.sourceforge.net

Kristian,
    Please excuse me cross posting, but I don't remember who on which 
lists wanted to know about running this cool little program.

    I made a lot of headway today getting ready to run nosy. I took one 
of my lab machines and completely switched it over from Redhat to Gentoo 
2004.0, installed the PCI Lynx, got the Nosy code from your web page, 
got it built and was been able to insmod the nosy driver.

    Unfortunately, when I first tried to run `dump` it segfaulted. It 
took me quite awhile to figure out that it actually *requires* me to 
choose a view! Once I did that I started getting results:


nosy Nosy # ./dump -v packet
196429  bus reset
196431  self id: phy_id=00, link not active, gap_count=63, speed=S400, 
initiator

<Started nosy and unplugged it from the bus. A single Self-ID was 
created by the PCI Lynx. Then I plugged it back into the bus...>

  48685  bus reset
  48687  self id: phy_id=00, link active, gap_count=63, speed=S400
  48707  self id: phy_id=01, link not active, gap_count=63, speed=S400
  48726  self id: phy_id=02, link active, gap_count=63, speed=S400, 
initiator
  48745  self id: phy_id=03, link not active, gap_count=63, speed=S400
  48765  extended self id: phy_id=03, seq=0
  48786  self id: phy_id=04, link active, gap_count=63, speed=S400, irm 
contender
296219  dest=0xffc0, tl=0x9, retry_x, read_quadlet_request, pri=0x0, 
src=0xffc4, offs=0xfffff0000400, crc=0xae744c86, ack_pending
296284  dest=0xffc4, tl=0x9, rt=0x1, read_quadlet_response, pri=0x0, 
src=0xffc0, complete, data=0x43a4d00, crc=0xb4420dcc, ack_complete
296319  dest=0xffc0, tl=0xa, retry_x, read_quadlet_request, pri=0x0, 
src=0xffc4, offs=0xfffff0000404, crc=0xa131f54c, ack_pending
296375  dest=0xffc4, tl=0xa, rt=0x1, read_quadlet_response, pri=0x0, 
src=0xffc0, complete, data=0x31333934, crc=0xd8bee8da, ack_complete

and lots more traffic.

Great work my friend, and thanks again for the quick pointer to the 
folks I got the PCI Lynx card from. So far it all looks quite good and 
useful. I can generate bus resets using gscanbus and see what's 
happening quite nicely.

Like your web page says there is much that could be done with the 
program. One obvious one would seem to be some sort of filtering. the 
other would be to be able to set up triggers based on some set of 
conditions, like a bus reset, or a packet of a certain format, etc.

Anyway, thanks to you for the program and just heads-up info for others. 
Nosy does work. I have not tried it with Iso traffic of any type as 
someone said it crashed on them, nor watched any long term bus 
operations yet. I hope to be able to use this to help debug the crashing 
CDRW drive that I have, and also to look at bus traffic differences 
between Windows and Linux to get an idea what they do to get better 
performance. Very helpful!

Thanks,
Mark



