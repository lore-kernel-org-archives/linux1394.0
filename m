Subject: Re: Minimize the latancy of DVTS
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030228164538.B27769@morpheus>
References: <OFC2A8EAEE.B470395E-ONC1256CDA.00816106@guardianit.se>
	 <20030227192118.C25793@morpheus> <1046438194.967.36.camel@kino.dennedy.org>
	 <20030228164538.B27769@morpheus>
Message-Id: <1046469931.2043.3.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 14:08:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Mathias Sundman <Mathias.Sundman@sungard.se>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-02-28 at 16:45, Dan Maas wrote:
> * Dan Dennedy (dan@dennedy.org) wrote:
> > You will have to run a thread polling libraw1394's fd and calling on
> > raw1394_loop_iterate as well.
> 
> No need for a thread, just use select() or poll().

True, but the point is you need to poll libraw1394's fd in some loop
somewhere.





