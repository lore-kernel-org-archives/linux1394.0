Message-Id: <200510312119.j9VLJXWZ001178@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: memory leak in nodemgr?
In-Reply-To: <20051031200947.GB9034@swissdisk.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 31 13:20:28 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

On 31 Oct, Ben Collins wrote:
> No, because the child gets attached to the device, and it will be free'd
> during the release of the device.

Ah yes. Thanks, 
-- 
Stefan Richter
-=====-=-=-= =-=- =====
http://arcgraph.de/sr/




