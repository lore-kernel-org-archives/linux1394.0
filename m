Message-ID: <3DCFBE9E.4010308@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: cycle master
References: <001d01c28885$c3869440$2b416b82@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 11 06:30:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

I promised, that I would do some more tests with my patch I posted on 
Saturday (setting the force_root flag on pcilynx like on ohci).

I just completed the tests, and for me it works fine. If my pcilynx card 
now detects after a bus reset, that it is IRM, but not root, it will set 
the force_root flag and initiate a bus reset. Then it becomes root. And 
that is of course sticky (ie. it becomes root after all subsequent bus 
resets), because we never clear the force root flag (and there is nobody 
in my network, that sends a phy configuration packet to clear it...).

Manfred




