From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: sbp2 inquiry hack; nodemgr oopses with DViCO Momobay
Message-ID: <20030322192844.A19685@morpheus>
References: <200303222107.h2ML7odk029099@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200303222107.h2ML7odk029099@hirsch.in-berlin.de>; from stefanr@s5r6.in-berlin.de on Sat, Mar 22, 2003 at 10:13:28PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 22 16:30:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

* Stefan Richter (stefanr@s5r6.in-berlin.de) wrote:
> As Olaf Hering and I reported earlier, the CX-1 tends to provoke
> oopses in the nodemgr (here: nodemgr_node_probe_cleanup(),
> especially if I use ohci1394_cb.o instead of ohci1394.o). The
> CX-2 does not, as far as I can tell from the tests I made today
> with both CX models.

Can you provide a ksymoops trace of the crash? That would help us
locate the problem.

Thanks,
Dan



