Message-ID: <4C65658B.3010506@ladisch.de>
Date: Fri, 13 Aug 2010 17:32:27 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Split_Timeout, "unsolicited response", and RAID enclosures
References: <4C655702.1090005@s5r6.in-berlin.de>
In-Reply-To: <4C655702.1090005@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> [...]  I suspect it cannot hurt to treat RCODE_CANCELLED just like
> RCODE_COMPLETE in case of ORB_Pointer writes

To check whether the cancelled write actually succeeded, couldn't
firewire-sbp2 just read ORB_Pointer?  I.e., is the ORB address
guaranteed to be different from the last one?


Regards,
Clemens



