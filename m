Message-ID: <428B88F5.4010506@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: bus reset after adding host
References: <200505181642.j4IGgqp24069@netlx014.civ.utwente.nl>
In-Reply-To: <200505181642.j4IGgqp24069@netlx014.civ.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 18 11:28:36 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Zhang Yuchen wrote:
>  How's the configrom get initialized and updated in Kernel2.4?

In the old code, the ROM is initialized by ohci1394 and pcilynx without 
involvement of the base driver.
-- 
Stefan Richter
-=====-=-=-= -=-= =--=-
http://arcgraph.de/sr/



