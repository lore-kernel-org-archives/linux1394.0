Subject: Re: hotplug for raw1394, video1394, and dv1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1046951106.413.4.camel@hobbes>
References: <1046874054.2350.793.camel@dvd.dennedy.org>
	 <20030305160719.GE373@phunnypharm.org>
	 <1046887380.25822.5.camel@dvd.dennedy.org> <1046951106.413.4.camel@hobbes>
Message-Id: <1046960281.11558.17.camel@dvd.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  6 06:21:19 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-03-06 at 06:45, Damien Douxchamps wrote:
> Hi Dan,
> 
> Just two little questions. I don't know heck about hotplug, but...
> 
> 1) Is it normal that AVC and CAMERA have the same UNIT_SPEC_ID?

Yes

> 2) Only one CAMERA_SW is specified, while 3 are available in IIDC. Would
> this make other cameras unrecognised?

Ah, right, I need to modify the matching process to accommodate bitwise
comparison.

BTW, when this is combined with my new hotplug scripts, one can very
easily add a script at /etc/hotplug/ieee1394/video1394 to launch
Coriander automatically when the camera is plugged in!





