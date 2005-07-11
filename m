Message-ID: <42D2AC3B.4040800@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: eth1394 needs a hack
References: <smsovjj2.1121066022.9737200.khali@localhost>
In-Reply-To: <smsovjj2.1121066022.9737200.khali@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 11 10:29:31 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Jean Delvare wrote:
> the other system, which has an ieee1394b device, required me to hack the
> eth1394 driver as described here:
> 
> http://sourceforge.net/mailarchive/message.php?msg_id=9950600
> 
> The post says it is only a hack, so I understand it shouldn't be applied
> to mainstream. But what would the correct fix be?

Maybe the questions are,
  - can and should rawiso be enhanced for larger buffers?
  - If yes, when will it happen?

If it does not happen soon, we should extend the expressions in eth1394 to
conditionally cap the buffer size at 2048 or at half the architecture's
page size or whatever, and add a TODO or FIXME note. (Remove the workaround
once rawiso was enhanced.) --- If such an enhancement to rawiso will not
happen, then that change should go in as permanent fix or workaround.

Or should the calculation of possible buffer sizes go down below the rawiso
interface? Upper layers would depend a bit less on implementation details
below the interface then.
-- 
Stefan Richter
-=====-=-=-= -=== -=-==
http://arcgraph.de/sr/



