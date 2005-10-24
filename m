Message-ID: <435C8A92.2080803@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: infinite loop with 36 Byte inquiry (sbp2 regression in	2.6.14-rcX)
References: <435ADA6D.4040705@s5r6.in-berlin.de> <1130107402.3437.54.camel@mulgrave>
In-Reply-To: <1130107402.3437.54.camel@mulgrave>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 24 00:20:21 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: James Bottomley <James.Bottomley@SteelEye.com>, linux1394-devel@lists.sourceforge.net, linux-scsi@vger.kernel.org
Cc: Ben Collins <bcollins@debian.org>

James Bottomley wrote:
> However, at a brief examination it looks like you do quite a lot of
> response snooping.  This always was broken for commands from userspace,
> but it's completely broken now we only use scatter/gather commands from
> block.

BTW, a lot of the snooping and mangling in sbp2 was removed a while ago
by the RBC cache patch. The sbp2 portion of the patch was backed out
from mainline (but kept in the linux1394.org trunk) due to initial
stability issues. It will be merged soon.
-- 
Stefan Richter
-=====-=-=-= =-=- ==---
http://arcgraph.de/sr/



