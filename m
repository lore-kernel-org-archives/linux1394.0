Message-ID: <4501F781.6040000@s5r6.in-berlin.de>
Date: Sat, 09 Sep 2006 01:06:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394: steps to implement suspend/resume
References: <20060627200745.771284000@localhost>
	<20060627201539.350588000@localhost>
	<44A1AC3D.6080801@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0608250010080.29016@jbgna.fhfr.qr>
	<44FEDBA2.80806@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0609061801330.32750@ffii.org>
In-Reply-To: <Pine.LNX.4.64.0609061801330.32750@ffii.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Kaindl <bk@fsfe.org>
Cc: linux1394-devel@lists.sourceforge.net

Bernhard Kaindl wrote on 2006-09-07:
> On Wed, 6 Sep 2006, Stefan Richter wrote:
>> Bernhard Kaindl wrote:
[...]
>>> Using that principle, a supend cycle may look (ideally) just like
>>> a very long bus reset cycle to the higher layers.
>> That should definitely be the goal, as far as all asynchronous stuff and
>> bus management is concerned. Maybe nodemgr needs special handling for
>> that, or maybe even not if the distinction between a simple bus reset
>> phase and a suspend/resume cycle already vanishes at the ieee1394 core's
>> low-level interface.
> 
> My first patch seems to have this effect for async requests already:
> When running dvgrab while hibernating, after resume, dvgrab shows me
> 3 bus reset handler messages and the camcorder control interface works,
> so for this part of the application, it just looks like a succession
> of bus resets.
> 
> But dvgrab does not get DV data after the resume, it looks like as if
> the camera would not send the DV data. To make these ISO receive work
> again, I have to unload and reaload the ohci1394 module after resume,
> so as I expected, for ISO transmit/receive to work after resume,
> more needs to be done:
[...]

Maybe we need to discriminate between drivers which should see the
suspend/ resume cycle as a bus reset phase and drivers which need to see
the actual suspend and resume events. At least the latter would require
extensions to the highlevel API, e.g. addition of .suspend_host() and
.resume_host() in struct hpsb_highlevel, or a per-driver flag which
decides to call .remove_host() and .add_host() at suspend and resume for
selected drivers, plus a small accompanying extension to the lowlevel API.

I'm not quite sure anymore if drivers like sbp2 or nodemgr really don't
need such suspend and resume hooks.
-- 
Stefan Richter
-=====-=-==- =--= -=--=
http://arcgraph.de/sr/



