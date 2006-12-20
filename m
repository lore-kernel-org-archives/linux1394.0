Message-ID: <4589C0E4.1060500@s5r6.in-berlin.de>
Date: Thu, 21 Dec 2006 00:01:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/4] New firewire stack - updated patches
References: <20061220005822.GB11746@devserv.devel.redhat.com>
	<458913AC.7080300@s5r6.in-berlin.de> <45897478.6070308@redhat.com>
	<45898785.4000209@s5r6.in-berlin.de> <458997B5.3040607@redhat.com>
	<4589B09E.40503@s5r6.in-berlin.de>
In-Reply-To: <4589B09E.40503@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

I wrote:
> Because of the potentially much larger
> repeater delays of 1394b PHYs, the only suitable method to determine a
> working least gap count of such setups is round-trip delay measurement
> with ping packets. But a good compromise would be to run table-based gap
> count optimization for 1394a environments and no optimization for 1394b
> or mixed environments. (Even though the latter would also clearly
> benefit from it.)
               ^^  "it" == "a reduced gap count"
-- 
Stefan Richter
-=====-=-==- ==-- =-=--
http://arcgraph.de/sr/



