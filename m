Message-ID: <3E667D47.2090801@goingware.com>
From: "Michael D. Crawford" <crawford@goingware.com>
MIME-Version: 1.0
Subject: Re: Endianess Question?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 14:38:12 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

One of my current clients just designed a board with a TI firewire chip.  When 
he did, he was suprised to find that the chip's datasheet labeled the data pins 
backwards from the way it's normally done.  That is, the most significant bit 
was D0 and the least significant bit was D31.

I asked around about this for him, and was told that the data sheet was 
correct, if unconventional.

Could something like that be your problem?

Mike
-- 
Michael D. Crawford
GoingWare Inc. - Expert Software Development and Consulting
http://www.goingware.com/
crawford@goingware.com

      Tilting at Windmills for a Better Tomorrow.




