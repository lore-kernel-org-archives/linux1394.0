Message-ID: <59ad55d30611091409l36f922cdq87fe1206c3040f66@mail.gmail.com>
Date: Thu, 9 Nov 2006 17:09:19 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: old-style isochronous interfaces of raw1394 and ohci1394
In-Reply-To: <1163048592.7847.16.camel@pisces.mit.edu>
MIME-Version: 1.0
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<1163048592.7847.16.camel@pisces.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On 11/9/06, David Moore <dcm@mit.edu> wrote:
> I'm bringing in the libdc1394-devel mailing list into this discussion...
>
> Yes, libdc1394 currently uses the deprecated ISO functions of raw1394.
> It also uses video1394 which is the preferred capture method.  libdc1394
> will be released as a new version soon (2.0.0) and this would be an
> excellent time for it to stop using the deprecated ISO API.  So I think
> it's safe to say that RAW1394_REQ_ISO_SEND and RAW1394_REQ_ISO_LISTEN
> can be removed.  I'll let Damien officially confirm that.
>
> Thinking longer term:  Even the "new" raw1394 API for ISO capture is not
> perfect because it generally requires an extra copy to assemble the ISO
> packets into whatever data stream is being captured (unlike video1394
> which uses the DMA program to do the assembly).  Would the linux1394
> developers be willing to consider a new API that would allow
> construction of the ISO DMA program from user-space?  This would allow
> something like video1394 to be implemented purely in user space.  Mac OS
> X has such an API which I've used and it is pretty handy.

Do you have a link to documentation for this API or could you describe
in more detail how you want it to work?  The problem with video1394 is
that it's ohci specific, but I agree that a generic iso API must allow
the user space application to set up reception and transmission to
automatically assemble and disassemble the video frames (or whatever
you're streaming).

Kristian



