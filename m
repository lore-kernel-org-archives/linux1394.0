Message-ID: <439893B5.1080003@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: write broadcast_channel only to select nodes
 (fixes device recognition)
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  8 12:15:03 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> Some old 1394-1995 SBP-2 bridges would hang if they received a broadcast write
> request to BROADCAST_CHANNEL before the config ROM was read.  Affected devices
> include Datafab MD2-FW2 2.5" HDD and SmartDisk VST FWCDRW-V8 portable CD writer.

BTW, an older Formac CD-RW is affected too. Unsurprisingly it is based 
on a LSI bridge, ex Symbios, according to info provided by its config 
ROM. (I cannot easily open the enclosure.)
-- 
Stefan Richter
-=====-=-=-= ==-- -=---
http://arcgraph.de/sr/



