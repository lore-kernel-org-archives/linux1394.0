Message-ID: <427AB1AF.5060405@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fix for furthur "no tlabel match" problems
References: <20050505183835.GW31050@conscoop.ottawa.on.ca>
In-Reply-To: <20050505183835.GW31050@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  5 16:53:11 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> (the packet expires while still in the send queue) on one of my
> systems.

Which conditions may lead to this?

> Any thoughts on the following patch?

I cannot comment on the technical side. However I think a /* comment */ 
about why there are 10 seconds added might be beneficial if you are 
going for the date-in-future approach.
-- 
Stefan Richter
-=====-=-=-= -=-= --==-
http://arcgraph.de/sr/



