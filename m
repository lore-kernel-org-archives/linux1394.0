Message-Id: <200212072343.gB7NhHlB016745@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2 problems/IO errors
In-Reply-To: <3DF22522.1040802@pop.agri.ch>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec  7 15:44:03 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: toa@pop.agri.ch
Cc: linux1394-devel@lists.sourceforge.net

On  7 Dec, Andreas Tobler was mostly
> [...] right, that excessive dbg is only usable for testing and not for 
> live machines?

Let's say it is really a performance killer. :) Then again, I was
even able to burn CD-Rs on a FireWire recorder with 'excessive'
logging to the same 4200rpm IDE disk the ISO images were read
from. It took just a little longer and the BurnProof enabled
recorder had to deal with 0% buffer fill most of the time.

As for using 1394 for a Linux server machine in general: If
downtime and data loss because of kernel malfunction are not of
concern, why not... That said, operation with most PCI OHCI
adapters and most SBP-2 hardware seems to be satisfyingly stable
now.
-- 
Stefan Richter
-=====-=--=- ==-- -=---
http://arcgraph.de/sr/




