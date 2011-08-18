Message-ID: <4E4D3B88.30003@ladisch.de>
Date: Thu, 18 Aug 2011 18:19:20 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: FireWire/SBP2 Target mode
References: <4E4BD560.4010806@bootc.net>
In-Reply-To: <4E4BD560.4010806@bootc.net>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>, target-devel@vger.kernel.org
Cc: linux1394-devel@lists.sourceforge.net, lkml <linux-kernel@vger.kernel.org>, linux-scsi@vger.kernel.org

Chris Boot wrote:
> Now that we have a nice SCSI target framework in the kernel, and drivers
> either in-tree or being worked on for iSCSI, FC, FCoE, SAS and iSER, I
> was wondering about the possibility of adding FireWire to that list.

As far as I can tell from briefly looking at the framework, this would
require both a fabric module (which is nicely abstracted) and a new
protocol (which doesn't seem to be).

Is there any documentation of how to add a new LIO protocol?

And what is the difference between a protocol and a fabric?


Regards,
Clemens



