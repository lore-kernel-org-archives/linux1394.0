Message-ID: <4287CE6E.9060905@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: aborting sbp2 command
References: <20050425201518.GK1711@mur.org.uk> <857f673d05042518546aa851cc@mail.gmail.com> <20050426215634.GL1711@mur.org.uk>
In-Reply-To: <20050426215634.GL1711@mur.org.uk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 15 15:35:08 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

On 2005-04-26 Robert Murray wrote to linux1394-user@lists.sourceforge.net:
> On Tue, Apr 26, 2005 at 09:54:14AM +0800, Dasha Hu wrote:
> 
>> As my experiments, there are two reasons:
>>
>> 1. SBP2 ring door bell lost. No resp, no error. I dont know why it
>> occurs. I just send packet again.
> 
> Do you mean the hardware ignores the packet, or is it being dropped by
> the driver some how? 

Have there been any news about it yet?

>> 2. Bug or not.
>>    sbp2_handle_status_write in sbp2.c
>>	/*
>>	 * Check here to see if there are no commands in-use. If there are none, we can
>>	 * null out last orb so that next time around we write directly to the orb pointer...
>>	 * Quick start saves one 1394 bus transaction.
>>	 */
>>	if (list_empty(&scsi_id->sbp2_command_orb_inuse)) {
>>		scsi_id->last_orb = NULL;
>>	}
>>
>> This must be commented when doing RAID because it causes ORB
>> lost. Maybe bug isnt here, but i cant find out.
> 
> I tried commenting the above, but it made no difference.

So either sbp2 is tripping over its own feet, or sbp2 and the target's 
fetch agent begin to work on differing data when new ORBs are appended. 
Maybe the doorbell is rung (or heard) at a wrong moment. Or something.

(Excuse my cross-posting. I suggest we carry this discussion over to 
linux1394-devel.)
-- 
Stefan Richter
-=====-=-=-= -=-= =----
http://arcgraph.de/sr/



