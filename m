From: Jim Radford <radford@indigita.com>
Subject: Re: ISO rx modes patch breaks backwards compatibility
Message-ID: <20031203180008.GA15070@indigita.com>
References: <20031203012131.GA6988@indigita.com> <32003.1070435640@www58.gmx.net>
Mime-Version: 1.0
In-Reply-To: <32003.1070435640@www58.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  3 09:07:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Dec 03, 2003 at 08:14:00AM +0100, Alexander Neundorf wrote:
> > The following patch breaks binary compatibility for my isoch apps
> > that use PACKET_PER_BUFFER_MODE.  It changed the size of the
> > structure used in the ioctl and more importantly changed the way
> > one indicates PACKET_PER_BUFFER_MODE.  Was this intentional?  If
> > so, any suggestions on how to write an app that will work with
> > kernels both before and after this patch goes in?

> I'm afraid there's no way around it.  The
> packet_per_buffer/bufferfill mode selection didn't work correctly
> before my patches.

In what way was it broken?  It worked for me and I am using it.  I
don't doubt you, I'm just curious.

What does irq_interval!=1 && dma_mode==PACKET_PER_BUFFER_MODE mean?

Why not make the test be
  
  if ((irq_interval==1 && iso->dma_mode == 0 /* backwards compat */
       || iso->dma_mode == HPSB_ISO_DMA_PACKET_PER_BUFFER)
      && iso->channel != -1) {
    recv->dma_mode = PACKET_PER_BUFFER_MODE;
  } else {
    recv->dma_mode = BUFFER_FILL_MODE;
  }

with

enum raw1394_iso_dma_recv_mode {
	HPSB_ISO_DMA_DEFAULT = -1,
	HPSB_ISO_DMA_BUFFERFILL = 1,
	HPSB_ISO_DMA_PACKET_PER_BUFFER = 2
};

as old callers will pass dma_mode == 0 and that will leave no room for
confusion.  I'd be happy to turn this into a patch if the idea is
acceptable.

> Since it was obvious that the changes are source incompatible and
> nobody objected,

Here I am, objecting. :-)

I don't mind an ifdef; change the libraw1394 api all you want.  That
gets caught at compile time.  I mind that my binary that used to work,
now hangs now with no indication that the abi changed.

If you had changed the size of struct raw1394_iso_status then at least
the ioctl would have changed numbers and I'd get an error.  I don't
think that's a good idea in this case however since most callers won't
notice the change unless they wanted packet per buffer which the above
should fix.

Thanks,
-Jim



