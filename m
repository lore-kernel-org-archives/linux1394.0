Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <42EE8C04.2060008@s5r6.in-berlin.de>
References: <47f50d69a0498ebdb3873983ef7c6cc2@key.net> <42EE8C04.2060008@s5r6.in-berlin.de>
Message-Id: <6e7ee5dea64fbdff2448307d123442ad@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: topology map
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug  3 10:15:10 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Aug 1, 2005, at 13:54, Stefan Richter wrote:

>
>> Is it possible that it's not currently capable of putting the "more" 
>> SelfID packets in its topology info? Trying to figure out why it's 
>> not there otherwise.
>
> I have a 6-port repeater, and gscanbus reads all its port info just
> fine from the local CSRs. Have a look at ieee1394_core.c, 
> check_selfids()
> and build_speed_map(). Extended selfIDs are supported there.
>
> Maybe your 4-port card has actually a 3-port PHY. Check what chip is
> on there.
>

My first thought was... is that possible? So I got gazing out the card 
directly, and lo and behold, the 4th port, which shows up inside the 
CPU (I assume this is done for internal firewire drives and the like), 
appears to actually "branch" off of one of the other ports. I assume 
this means you get to use one port or the other. Weird. Thanks for the 
hint Stefan. Now, I just need to find a "more than 3 port" device.

--
Travis Griggs
Objologist
My Other Machine runs OSX. But then... so does this one.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




