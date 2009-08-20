Message-Id: <F4195855-29F8-4217-BF6C-19B1B5F606AA@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A8D478F.7040901@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v936)
Subject: Re: [PATCH 1/1] Re: Problem on bus topology change
	in	2.6.30/juju/libraw1394 on PPC
Date: Thu, 20 Aug 2009 12:58:25 -0400
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com>
	<B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com>
	<4A8905F9.4010806@s5r6.in-berlin.de>
	<9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com>
	<4A896409.3090803@s5r6.in-berlin.de>
	<F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
	<4A89B241.7000004@s5r6.in-berlin.de>
	<5CF44B4C-CDAA-4DF3-B96F-931998D9D290@mhlabs.com>
	<4A8D478F.7040901@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 20, 2009, at 8:54 AM, Stefan Richter wrote:

>> So, once you get the EPOLLHUP, you can no longer fetch events from  
>> the device, even if there are additional events in the queue (as it  
>> is currently implemented)
>
> No, the events are read(), not ioctl()'d.

Ah, I see.

So, maybe the code in handle_device_event() should be:

	len = read(fwhandle->devices[i].fd,
		fwhandle->buffer, sizeof fwhandle->buffer);
	if (len < 0) {
		if (events & EPOLLHUP)
			handle_lost_device(fwhandle, i);
		return -1;
	}


This would allow the fetching of all the events from the queue, and  
then when no more exist, it would pick up the EPOLLHUP reason for  
epoll_wait returning.

Maybe a good solution.

B.J. Buchalter




