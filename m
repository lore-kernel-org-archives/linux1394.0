Subject: Re: hotplug for raw1394, video1394, and dv1394
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <1046887380.25822.5.camel@dvd.dennedy.org>
References: <1046874054.2350.793.camel@dvd.dennedy.org>
	<20030305160719.GE373@phunnypharm.org> 
	<1046887380.25822.5.camel@dvd.dennedy.org>
Message-Id: <1046951106.413.4.camel@hobbes>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  6 03:44:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi Dan,

Just two little questions. I don't know heck about hotplug, but...

1) Is it normal that AVC and CAMERA have the same UNIT_SPEC_ID?
2) Only one CAMERA_SW is specified, while 3 are available in IIDC. Would
this make other cameras unrecognised?

Cheers,

Damien

On Wed, 2003-03-05 at 19:03, Dan Dennedy wrote:

> +#define AVC_UNIT_SPEC_ID_ENTRY				0x0000A02D
> +#define AVC_SW_VERSION_ENTRY					0x00010001
> +#define CAMERA_UNIT_SPEC_ID_ENTRY				0x0000A02D
> +#define CAMERA_SW_VERSION_ENTRY				0x00000100





