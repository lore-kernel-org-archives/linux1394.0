Message-ID: <464B647E.2060208@ampex.com>
Date: Wed, 16 May 2007 13:07:26 -0700
From: Li Juen Hwang <lwen@ampex.com>
MIME-Version: 1.0
Subject: How to tune subaction gap of async packet transfer?
References: <45BA5CFD.6070900@joow.be>
	<45BB27AF.7030007@s5r6.in-berlin.de>	<45BB2D67.7030608@joow.be>
	<45BB4A33.4070206@s5r6.in-berlin.de>
In-Reply-To: <45BB4A33.4070206@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net


Hi,


    i'm developing a 1394 target device (on Linux), which will never 
want to become
    root, cycle master manager (we only transmit async packets) or bus 
manager
    and will only talk to one initiator (on Window) on the bus, i.e. 
there are only
    2 nodes on the bus.

    what i found is there is a ~90 us subaction gap after we (the 
target) send
    an async packet (payload 4k) on the bus. It is probably because the 
initiator
    (as root, cycle master and bus manager) always sends a PHY config. 
packet
    with gap_count 9, though i'm not very sure.
    I wonder if we (the target) can effectively reduce that long gap by 
sending
    a PHY with smaller gap_count as a non bus manager? Will it force us to
    be root/cycle master/bus manger after the subsequent bus reset?

    Is there other ways to tune the subaction gap?

    Thanks.


    Li-Juen



