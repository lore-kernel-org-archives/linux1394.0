From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Prepare for the worst...API breakage coming
Message-ID: <20030208212357.A28478@morpheus>
References: <20030208074152.GC704@phunnypharm.org> <1044723976.769.25.camel@kino.dennedy.org> <20030208193638.A26189@morpheus> <20030208210406.6d565957.billfink@mindspring.com>
Mime-Version: 1.0
In-Reply-To: <20030208210406.6d565957.billfink@mindspring.com>; from billfink@mindspring.com on Sat, Feb 08, 2003 at 09:04:06PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  8 18:25:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: dan@dennedy.org, bcollins@debian.org, linux1394-devel@lists.sourceforge.net

> Let me second that.  The xine developers just added rawdv support,
> and I added some code to support live streams, which you can use by:
> 
> 	xine -p /dev/ieee1394/dv/host0/NTSC/in#demux:rawdv
> 
> It would be really bad if this were to break because of upgrading
> to a new kernel, although I admit I don't know much about the internals
> of dv1394, so I don't know if the API changes being made would actually
> have any effect on the xine application.

The upcoming ioctl() changes will not affect programs like this that
only use the basic read()/write() interface.

Eventually xine should switch to the new generic isochronous API,
which will reduce the latency and CPU usage and lessen the chance of
dropping frames.

If you can point me to the relevant xine developer, I will communicate
with him/her about implementing this.

Regards,
Dan



