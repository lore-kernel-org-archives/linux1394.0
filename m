From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: legacy ISO reception API removed / multi-channel enabled
Message-ID: <20030105172143.A12970@morpheus>
References: <20030105162810.A12603@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030105162810.A12603@morpheus>; from dmaas@maasdigital.com on Sun, Jan 05, 2003 at 04:28:10PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  5 14:22:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hmm, the more I look at the old ISO transmission API
(raw1394_iso_start_write and raw1394_iso_write) the more I wish it
could just be dropped... It has no concept of buffering, no way to
know what cycle you're transmitting on, and it seems to require that
isochronous packets be queued in the same way as other raw1394
requests. The final requirement makes emulation with rawiso especially
difficult, and IMHO it's just not the right way to do isochronous
transmission...

Does anyone actually *use* the old API, aside from the sendiso.c
example included with libraw? I'd prefer if we could just drop it and
encourage anyone who depends on it to move up to the new
API.

(remember the inadequacy of the old isochronous transmission API was
the whole reason people went out and wrote video1394, dv1394, and
rawiso... :)

Regards,
Dan



