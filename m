Message-ID: <42ED1073.7010004@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 100% repeatable way to send firewire out to lunch permanently
 on 2.6.8.1
References: <Pine.LNX.4.44.0507310739320.13193-100000@sasami.anime.net> <42ED0AE6.7020300@s5r6.in-berlin.de>
In-Reply-To: <42ED0AE6.7020300@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 31 10:57:07 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net

PS: Documentation/scsi/scsi_mid_low_api.txt suggests:

> An LLD that detects the removal of a SCSI device can instigate
> its removal from upper layers with this sequence:
> 
>                   SCSI DEVICE hot unplug
> LLD                      mid level                 LLD
> ===----------------------=========-----------------===------
> scsi_remove_device() -------+
>                             |
>                      slave_destroy()
> ------------------------------------------------------------

Well, the LLD can _try_ it, but it may go horribly wrong.
-- 
Stefan Richter
-=====-=-=-= -=== =====
http://arcgraph.de/sr/



