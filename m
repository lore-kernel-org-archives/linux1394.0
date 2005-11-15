Message-ID: <437A4D0A.3030304@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [PPC] 2.6.14.1: Loading FireWire disk fails. Fix: "modprobe
 ieee1394 disable_irm=1"
References: <20051113235642.37d64de1.akpm@osdl.org> <4378F688.5000405@s5r6.in-berlin.de> <20051115182750.GA3417@localhost>
In-Reply-To: <20051115182750.GA3417@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 15 13:07:03 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wolfgang Pfeiffer <roto@gmx.net>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

Wolfgang Pfeiffer wrote:
> The most important first, and very short: Reverting the
> ieee1394-reorder-activities-after-bus-reset-fixes-device-detection.patch
> helps.

Hm, thanks. :-(

Could you also create an 'excessive' log with the original 2.6.14.x 
kernel without disable_irm=1, i.e. for a failing session?
-- 
Stefan Richter
-=====-=-=-= =-== -====
http://arcgraph.de/sr/



