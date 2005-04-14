Message-ID: <425ECEF7.4030505@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c
References: <20050413230113.GE1111@conscoop.ottawa.on.ca>
In-Reply-To: <20050413230113.GE1111@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 14 13:15:55 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> Does anyone know the purpose of CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c?

My impression was it served some experimentation and debugging during 
the old days. (Debugging of the drivers? Or of targets? Or host of 
hardware? I don't know.) I never heard of anyone using it. I believe 
there will be no complaints if this feature is removed from kernel 2.6. 
Linux 2.4 should probably not be touched.
-- 
Stefan Richter
-=====-=-=-= -=-- -===-
http://arcgraph.de/sr/



