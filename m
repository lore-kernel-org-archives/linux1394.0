From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: dv1394 receive integrity restored
Message-ID: <20021026150335.A16586@morpheus>
References: <1035647798.700.20.camel@kino.dennedy.org> <1035657768.673.2.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1035657768.673.2.camel@kino.dennedy.org>; from dan@dennedy.org on Sat, Oct 26, 2002 at 02:42:47PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 12:04:51 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Thanks for fixing up the receive code Dan! It looks good.

I will let you know if I discover anything about the oops. (do you
have a stack trace?)

Regards,
Dan

* Dan Dennedy (dan@dennedy.org) wrote:
> On Sat, 2002-10-26 at 11:56, Dan Dennedy wrote:
> > I have updated dv1394 as promised to fix issues with capture as a result
> 
> I just submitted another fix that afflicted non-devfs users attempting
> use minor>32.
> 
> I also added unregister iso tasklets on shutdown to see if that fixed my
> oops, but it did not. But I guess that was a bug not to unregister.
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: ApacheCon, November 18-21 in
> Las Vegas (supported by COMDEX), the only Apache event to be
> fully supported by the ASF. http://www.apachecon.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



