From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Isochronous update
Message-ID: <20021224041204.A14733@morpheus>
References: <20021223221239.A14201@morpheus> <004301c2ab1a$05f5a800$2b416b82@ai.sri.com>
Mime-Version: 1.0
In-Reply-To: <004301c2ab1a$05f5a800$2b416b82@ai.sri.com>; from konolige@AI.SRI.COM on Mon, Dec 23, 2002 at 10:59:37PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 24 01:13:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

* Kurt Konolige (konolige@AI.SRI.COM) wrote:
> My congratulations on doing away with the reserved ISO channel --
> it's been a thorn in the side of anyone trying to put multiple ISO
> channels to work.

We are not quite there yet, but close - first I have to write the
libraw emulation code :)

> As for the new rawiso capability, buffer-fill mode is great.  One
> other feature that video1394 has is the ability to sync up to the
> sync bit in the ISO header, so that a buffer always starts with a
> sync bit packet.

Yes, I am aware of that. This feature will be easy to add... More
complex is the contiguous reception of packet data (i.e. without iso
headers) - this will have to be an option since some applications need
it (digital camera capture), and some don't work with it
(multi-channel reception). I think these are the last features we need
in the generic API for it to do everything video1394 can do.

Regards,
Dan



