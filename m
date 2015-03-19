Date: Fri, 20 Mar 2015 01:58:55 +0200
From: Aaro Koskinen <aaro.koskinen@iki.fi>
Subject: Re: [PATCH] libraw1394: align fw_handle buffer for 64-bit access
Message-ID: <20150319235854.GD10043@fuloong-minipc.musicnaut.iki.fi>
References: <1424002819-28555-1-git-send-email-aaro.koskinen@iki.fi>
	<20150318082726.5f23aa17@kant>
MIME-Version: 1.0
In-Reply-To: <20150318082726.5f23aa17@kant>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

On Wed, Mar 18, 2015 at 08:27:26AM +0100, Stefan Richter wrote:
> On Feb 15 Aaro Koskinen wrote:
> > Align fw_handle buffer for 64-bit access. This fixes SIGBUS on SPARC
> > when capturing DV stream with "dvgrab".
> > 
> > Signed-off-by: Aaro Koskinen <aaro.koskinen@iki.fi>
> > ---
> >  src/fw.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/src/fw.h b/src/fw.h
> > index 0a079c7..f7daf07 100644
> > --- a/src/fw.h
> > +++ b/src/fw.h
> > @@ -131,7 +131,7 @@ struct fw_handle {
> >  		struct fw_cdev_iso_packet *packets;
> >  	} iso;
> >  
> > -	char buffer[BUFFER_SIZE];
> > +	__u64 buffer[BUFFER_SIZE / sizeof(__u64)];
> >  };
> >  typedef struct fw_handle *fw_handle_t;
> 
> Thanks for the patch.  Indeed, fw_handle.buffer needs at least the same
> alignment as for example struct fw_cdev_event_ instances, i.e. 64 bit.
> Curious that it wasn't already aligned that way, following directly after
> the member struct fw_cdev_iso_packet *packets within struct fw_handle.

I'm running 32-bit userspace so pointers (*packets field) are 32-bit.
I think that is the reason.

A.



