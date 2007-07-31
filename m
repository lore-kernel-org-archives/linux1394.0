Message-ID: <59ad55d30707310851m12bb771dj36e22f49fb92c2f7@mail.gmail.com>
Date: Tue, 31 Jul 2007 11:51:11 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [RFC PATCH 3/6] firewire: fw-sbp2: use one Scsi_Host for all
	targets
In-Reply-To: <tkrat.82323335e79ef020@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>
	<tkrat.794e8bbb5708ce25@s5r6.in-berlin.de>
	<tkrat.e500fa98795b04c4@s5r6.in-berlin.de>
	<tkrat.82323335e79ef020@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

On 7/25/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> This rework prepares support of multiple logical units per target.
> Instead of one instance of struct Scsi_Host per target, only one
> Scsi_Host global to fw-sbp2 is now used.  We could also use one
> Scsi_Host per FireWire host, but that would add more overhead for no
> real benefit.

Stefan, sorry for the late review, I know you sent these patches as
work in progress a while ago and I should have commented back then.
It's great that you're fixing the multiple LU case, but we need to do
it without this patch.  Putting the host in the platform tree breaks
the device tree and the optimization is negligible.  Udev rules match
on the path through the device tree to the device (fx to make disk on
one firewire controller have a different name or so). Making the scsi
host a platform device breaks this.

Is there something in th multi-LU work that requires this?

Kristian



