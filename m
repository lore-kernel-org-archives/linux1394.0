Message-ID: <4B294AAB.1050805@joow.be>
Date: Wed, 16 Dec 2009 22:01:31 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] [PATCH 3/4] firewire: core: allow source filter
	for address handlers
References: <4B274305.905@ladisch.de>
	<4B27437F.4090700@ladisch.de>	<4B27E6E6.103@s5r6.in-berlin.de>
	<4B289AE7.9080308@ladisch.de>	<4B28A2F7.6010700@s5r6.in-berlin.de>
	<4B28BBF2.8050303@ladisch.de> <4B2904BB.8040304@s5r6.in-berlin.de>
In-Reply-To: <4B2904BB.8040304@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: ffado-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
>> Stefan Richter wrote:

>> it's possible that I complete a self-contained
>> driver for all Echo devices before FFADO + kernel driver can be made to
>> work.
> 
> Definitely, because there aren't that many people who know all the
> involved problem spaces enough /and/ have as much time on their hand as
> will be required for that.
> 

The main issue is not really to make FFADO + the kernel driver work, but 
rather is to make the kernel driver itself work. That's why I am very 
interested to see an experienced ALSA/kernel developer write this 
driver, even if it is only for the audiofire2. Of course it would be 
brilliant if we can find a way to make this a bit more generic and 
usable for other devices too.

Regards,

Pieter



