From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030228164538.B27769@morpheus>
References: <OFC2A8EAEE.B470395E-ONC1256CDA.00816106@guardianit.se> <20030227192118.C25793@morpheus> <1046438194.967.36.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1046438194.967.36.camel@kino.dennedy.org>; from dan@dennedy.org on Fri, Feb 28, 2003 at 08:16:34AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 13:46:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Mathias Sundman <Mathias.Sundman@sungard.se>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> You will have to run a thread polling libraw1394's fd and calling on
> raw1394_loop_iterate as well.

No need for a thread, just use select() or poll().

Dan



