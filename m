Message-ID: <443814AA.1040707@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC: 2.6 patch] the overdue removal of RAW1394_REQ_ISO_{LISTEN,SEND}
References: <20060406224706.GD7118@stusta.de> <44374FC0.3070507@s5r6.in-berlin.de> <200604081218.24544.dan@dennedy.org> <443813C4.9090000@s5r6.in-berlin.de>
In-Reply-To: <443813C4.9090000@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  8 12:55:13 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Adrian Bunk <bunk@stusta.de>, scjody@modernduck.com, linux-kernel@vger.kernel.org

> Dan Dennedy wrote:
>> Also, I have not released a version of libraw1394 that contains the 
>> deprecation warnings, but I can do so this weekend. And then another 
>> release when the removed kernel interfaces are released that removes 
>> the functions. 

We should have added such warnings already to the kernel at the moment 
when the two ioctls went into feature-removal-schedule.txt.
-- 
Stefan Richter
-=====-=-==- -=-- -=---
http://arcgraph.de/sr/



