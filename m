From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: rawiso 2.4 backport / ioctl stuff
Message-ID: <NDBBLGIKBJENLAMOLFHGMEOEBKAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-reply-to: <1047419447.10181.331.camel@insanity.tek.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 14:14:55 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

Bob,
   Sorry!!! I thought it was so obvious that I got it wrong!!

   6 samples, not bytes!

   48000 samples per second / 8000 1394 Iso cycles per second == 6 samples
per Iso cycle.

   After that you have to look at how many bytes are in a sample, so 24-bit
audio would be either 3 bytes (raw) or 4 bytes (24 bits in 32) depending on
what the system wants to use.

   Sorry about that silly mistake.

Cheers,
Mark

> -----Original Message-----
> From: Bob Ham [mailto:rah@bash.sh]
> Sent: Tuesday, March 11, 2003 1:51 PM
> To: Mark Knecht
> Cc: Dan Maas; Linux 1394 Mailing List
> Subject: RE: rawiso 2.4 backport / ioctl stuff
>
>
> On Tue, 2003-03-11 at 18:10, Mark Knecht wrote:
>
> > Assume for simplicities sake, and for arguments sake (making a simple
> > argument?) ;-) that the audio subsystem is running at the default sample
> > rate for Jack - 48KHz. 1394 Iso cycles are running at 8KHz,
> which means that
> > for each Iso cycle we expect to send something close to 6 bytes of data.
>
> How do you derive that 6 bytes?
>
> --
> Bob Ham <rah@bash.sh>
>
>





