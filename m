Message-ID: <4963E7D2.3080205@s5r6.in-berlin.de>
Date: Wed, 07 Jan 2009 00:22:58 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/3] ieee1394: remove unneeded last_rx
References: <20090106145456.37ecedaa@extreme> <20090106145554.53ef1ccc@extreme>
In-Reply-To: <20090106145554.53ef1ccc@extreme>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephen Hemminger <shemminger@vyatta.com>
Cc: krh@redhat.com, netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net, David Miller <davem@davemloft.net>

Stephen Hemminger wrote:
> Last_rx is now done if needed inside bonding.

Just in case that this is meant to go through net(dev?)-2.6.git rather
than linux1394-2.6.git:
Acked-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
-- 
Stefan Richter
-=====-==--= ---= --===
http://arcgraph.de/sr/



