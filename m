Date: Tue, 18 Oct 2011 12:40:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: work around selfID junk due to wrong
	gap count
Message-ID: <20111018124038.2882e0ee@stein>
In-Reply-To: <4E99B16F.2050808@ladisch.de>
References: <4E99B16F.2050808@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Oct 15 Clemens Ladisch wrote:
[cycle master sends cycle-start with too short arbitration gap]

> To fix this, make the detection of inconsistent self IDs more
> discriminating:  If the invalid data in the self ID buffer looks like
> a cycle start packet, we can assume that the previous data in the buffer
> is correctly received self ID information, and process it normally.
> 
> (We inspect only the first quadlet of the cycle start packet, because
> this value is different enough from any valid self ID quadlet, and many
> controllers do not store the cycle start packet in five quadlets because
> they expect self ID data to have an even number of quadlets.)
> 
> This bug has been observed when a bus-powered DesktopKonnekt6 is
> switched off with its power button.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>

Thanks, committed to git://git.user.in-berlin.de/s5r6/linux1394.git master
and for-next.
-- 
Stefan Richter
-=====-==-== =-=- =--=-
http://arcgraph.de/sr/



