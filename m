Message-ID: <59ad55d30705041713g6a40f26uefaf2d3b94a27730@mail.gmail.com>
Date: Fri, 4 May 2007 20:13:51 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: driver stack To-Do items
In-Reply-To: <1178300073.7113.14.camel@aries.csail.mit.edu>
MIME-Version: 1.0
References: <463B0056.7080306@s5r6.in-berlin.de> <463B559C.9010809@ai.sri.com>
	<1178300073.7113.14.camel@aries.csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, Kurt Konolige <konolige@ai.sri.com>, linux1394-user@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On 5/4/07, David Moore <dcm@mit.edu> wrote:
> On Fri, 2007-05-04 at 08:47 -0700, Kurt Konolige wrote:
> > Many folks use video1394 in their research as direct and easy access to
> > uncompressed video from FW cameras.  The question is, are all of
> > video1394's features now handled by libdc1394?
>
> Yes, all video1394 features should be handled by libdc1394 version
> 2.0.0pre or later.  If anyone still needs to use video1394 directly, I
> (and Damien) would like to hear from them.

The name of the video1394 driver was always misleading.  It's not
specific to the IIDC protocol or video streaming, it can be used for a
number of streaming protocols; audio streaming, custom video formats
etc.  So libdc1394 isn't a drop in replacement for video1394, and I'm
guessing Kurts question is whether the features provided by video1394
are still available.

The reason video1394 has stayed around for so long, is that it exposes
two features of the OHCI DMA controller that aren't otherwise
available in the other iso APIs: wait for sync and strip ieee1394
header.  These two features are ideal for implementing the IIDC
protocol: the first packet in an IIDC video frame has the sync bit set
and the packets only has the ieee1394 header which the hardware can
strip off and thus automatically assemble the video frames.

The new stack provides both these features in the mainline API, and in
fact, generalizes the strip ieee1394 header feature.  The interface
allows applications to specify an arbitraty number of words that the
hardware should remove and place in a secondary buffer before
concatenating the remaining payload into the primary payload buffer.

Applications that use libdc1394 2.0 can move to the new stack without
any porting work.  Applications that access the video1394 ioctl API
directly will have to be modified to work with the new stack, but the
features that made video1394 useful are still present in the new
stack.

Kristian



