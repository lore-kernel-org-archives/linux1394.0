Message-ID: <3E18B818.3050300@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: legacy ISO reception API removed / multi-channel enabled
References: <20030105162810.A12603@morpheus>
In-Reply-To: <20030105162810.A12603@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  5 14:58:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> NOTE: this means that pcilynx will no longer allow isochronous
> reception or transmission until someone implements rawiso for the
> pcilynx driver... I don't think this is a big problem because most
> isochronous applications use OHCI-specific drivers anyway (video1394
> and dv1394), and users have been telling me that rawiso multi-channel
> reception is a very high priority.
> 
> (if anyone wants to write the pcilynx rawiso implementation, please
> get in touch with me)

Since I run some applications, that use the iso reception API, I would 
really appreciate to have it working (on both card types).
If nobody volunteers to do it, I might do it. But due to lack of time, I 
am afraid, that will not happen very soon. Therefore if someone else 
does it, fine. If nobody does it, you can wait, until I get impatient 
and do it myself ;-).
So, Dan, you could send me some documentation/specification or some 
guidline, how to implement it, which functions to add etc.

Manfred

PS: The old API _did_ support multi-channel reception. You can set 
handlers for each channel and individually start/stop reception of 
different channels. If it did not work, that was caused by a broken 
implementation in the lowlevel driver (ohci). I am almost sure, that it 
worked on pcilynx.




