Subject: Re: How to dump AV/C commands?? 
In-Reply-To: Your message of "01 Aug 2003 18:55:46 PDT."
             <1059789346.11569.7.camel@dell> 
References: <20030802061904489789.GyazMail.koh39@sfc.wide.ad.jp> 
 <1059789346.11569.7.camel@dell>
Mime-Version: 1.0
From: Jonathan Buzzard <jonathan@buzzard.org.uk>
Message-Id: <E19irde-0001yu-00@jelly.buzzard.org.uk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug  2 01:22:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

kberg@pobox.com said:
> That would be because your Linux box is not getting the FCP request
> packets from the Windows box.  FCP registers are accessed in
> point-to-point manner and OHCI chips will ignore all request packets
> not address to the node that it is part of.  What you is need is
> something like a FireWire snooper which will capture all packets sent
> across the FireWire bus (kind of like an ethernet card in promiscuous
> mode). 

There is one of these called Bus Hound, which has a free download, but
limits to things like not allowing you to save the logs. See the URL
below for more info. I suppose what we need is a version of USB Snoopy.
For FireWire.

     http://www.perisoft.net/bushound/

-- 
Jonathan A. Buzzard                 Email: jonathan@buzzard.me.uk
Northumberland, United Kingdom.       Tel: +44 1661-832195





