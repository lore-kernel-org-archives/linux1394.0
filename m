From: Erik Andersen <andersen@codepoet.org>
Subject: Re: [PATCH] sbp2: slimmer interface to scsi_mod
Message-ID: <20051107183302.GA21934@codepoet.org>
Reply-To: andersen@codepoet.org
References: <200511061822.jA6IMQoq018834@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200511061822.jA6IMQoq018834@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  7 10:34:31 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun Nov 06, 2005 at 07:21:18PM +0100, Stefan Richter wrote:
> -static const char *sbp2scsi_info(struct Scsi_Host *host)
> -{
> -	return "SCSI emulation for IEEE-1394 SBP-2 Devices";
> -}
> -

Right now I can do i.e. a SCSI_IOCTL_PROBE_HOST and check if a
drive is in fact a 1394 device by matching on the above string.
Once this patch goes in I don't believe I'll have any good way to
distinguish between natural SCSI devices and 1394 devices.  Is
there a better way to distinguish what sortof bus a device lives
on?  If not, I'd prefer to keep the existing code in place.

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



