Message-ID: <42BDD74B.8050309@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: [PATCH] nodemgr may miss changed ROM of a 1394-1995 device
References: <42BDD410.2020304@s5r6.in-berlin.de>
In-Reply-To: <42BDD410.2020304@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 15:15:06 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> So only 3 out of 13 devices make use of the generation field. All of
> these happen to be OHCI host adapter cards. The rest of the devices,
> featuring GEN(0), are assorted SBP-2 devices. Very sad.

Could somebody check what IIDC or AV/C devices typically put into their 
bus options?
-- 
Stefan Richter
-=====-=-=-= -==- ==-=-
http://arcgraph.de/sr/



