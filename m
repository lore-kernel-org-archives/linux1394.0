Message-ID: <436B1985.2040202@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/7] ieee1394: partial whitespace cleanup
References: <43668952.6010708@s5r6.in-berlin.de> <200510312123.j9VLN2WZ001409@einhorn.in-berlin.de> <20051102204658.GP3214@conscoop.ottawa.on.ca>
In-Reply-To: <20051102204658.GP3214@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  4 00:21:43 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org, dan@dennedy.org

Jody McIntyre wrote:
> On Mon, Oct 31, 2005 at 10:21:37PM +0100, Stefan Richter wrote:
>>-	.name =		SBP2_DEVICE_NAME,
>>-	.host_reset =	sbp2_host_reset,
>>+	.name = SBP2_DEVICE_NAME,
>>+	.host_reset = sbp2_host_reset,
>> };
> 
> I like the original version better.  Lindent doesn't always do the right
> thing.

True. I will send you an updated patch off list later today, for your 
git tree to be pulled by Andrew.
-- 
Stefan Richter
-=====-=-=-= =-== --=--
http://arcgraph.de/sr/



