From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: missing delay during driver initialization
Message-ID: <20030423140952.A5792@morpheus>
References: <20030423162520.GB18353@suse.de> <NDBBLGIKBJENLAMOLFHGMEGLBOAB.mknecht@controlnet.com> <20030423134420.075ff04a.billfink@mindspring.com>
Mime-Version: 1.0
In-Reply-To: <20030423134420.075ff04a.billfink@mindspring.com>; from billfink@mindspring.com on Wed, Apr 23, 2003 at 01:44:20PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 23 11:11:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Mark Knecht <mknecht@controlnet.com>, olh@suse.de, linux1394-devel@lists.sourceforge.net

* Bill Fink (billfink@mindspring.com) wrote:
> P.S.  Would it be a terribly bad idea as a quick workaround to be able
>       to boot directly from a FireWire disk without the need for an
>       initrd on a separate disk, to have either a compile time or
>       runtime option to sbp2 to just delay a second or two before
>       beginning its initialization?

I think it would work if you just added an appropriate sleep at the
end of the sbp2 module initialization. (note that the FW devices will
only appear after both sbp2 and ohci1394 are loaded, so you'd have to
put the sleep in whichever of those drivers loads *last*).

A longer-term solution might be to have a semaphore in the nodemgr or
sbp2 like "bus reset handling complete" or "SBP-2 login complete."
Then modprobe or maybe a little raw1394 helper program could wait on
the semaphore.

Regards,
Dan



