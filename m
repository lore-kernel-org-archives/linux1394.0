From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-ID: <20030604143226.A21243@morpheus>
References: <20030517220248.4c40f965.billfink@mindspring.com> <1053351323.3223.15.camel@ha008> <20030519103448.0192a933.billfink@mindspring.com> <1053368532.5253.3.camel@ha008> <20030519204226.2888ba66.billfink@mindspring.com> <1053401870.3558.5.camel@ha008> <20030601005019.49b4a0fc.billfink@mindspring.com> <20030601011818.52941cea.billfink@mindspring.com>
Mime-Version: 1.0
In-Reply-To: <20030601011818.52941cea.billfink@mindspring.com>; from billfink@mindspring.com on Sun, Jun 01, 2003 at 01:18:18AM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun  4 11:33:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: dan@dennedy.org, linux1394-devel@lists.sourceforge.net

Hi Bill - I went to apply your patch but Ben got there first :)

The OHCI rawiso implementation will probably need to be audited for
endian-correctness as well, since it was based on dv1394. I don't have
time to work on this right now... If anyone wants to do it, see
ohci1394.c lines 1100-2150 (in 2.4 branch). All reads and writes to
DMA programs (struct dma_cmd) need to be swapped to/from
little-endian.

Regards,
Dan



