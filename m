Message-ID: <4374F8C0.50905@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ViPower VP-9009 FireWire to IDE cable recognition error
References: <Pine.LNX.4.60.0511111941590.20665@kepler.fjfi.cvut.cz>
In-Reply-To: <Pine.LNX.4.60.0511111941590.20665@kepler.fjfi.cvut.cz>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 11 12:06:04 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Martin Drab <drab@kepler.fjfi.cvut.cz>

Martin Drab wrote:
> [   65.244051] ieee1394: sbp2: Error logging into SBP-2 device - login timed-out

Sbp2 waits for the device to write a login response to the PC's memory. 
The most probable cause of a timeout here is that even though the device 
actually wrote the login response, sbp2 was not notified of the write 
operation. Don't ask me how that could happen. One thing to try is to 
swap the PC's FireWire card for a different model.
-- 
Stefan Richter
-=====-=-=-= =-== -=-==
http://arcgraph.de/sr/



