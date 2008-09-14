Message-ID: <48CCD7E9.50805@s5r6.in-berlin.de>
Date: Sun, 14 Sep 2008 11:22:49 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: time out in fw_core_remove_card
References: <tkrat.b3c43c8b09b72285@s5r6.in-berlin.de>
In-Reply-To: <tkrat.b3c43c8b09b72285@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

I wrote:
> This allows "modprobe -r firewire-ohci" (or card unbinding in general)
> to proceed after 40 seconds even if there is a reference counting bug or
> other shutdown bug in upper layers.

Hmm, this doesn't work quite perfectly yet if there are userspace 
clients which keep a device open.  fw-cdev needs to be trained to let go 
of a device as gracefully as fw-sbp2 does nowadays.
-- 
Stefan Richter
-=====-==--- =--= -===-
http://arcgraph.de/sr/



