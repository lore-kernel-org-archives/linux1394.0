Message-ID: <27dd34e60807181414g3f05a5ccwc95b58f5b6356c2e@mail.gmail.com>
Date: Fri, 18 Jul 2008 14:14:40 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: problem with cable box after update from Gutsy to Hardy (was Re:
	libraw1394 2.0.0)
In-Reply-To: <tkrat.95aa8db66624eba8@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <27dd34e60807180227p447d8231y54d1f5274a502659@mail.gmail.com>
	<48807E46.5070609@s5r6.in-berlin.de>
	<1216389601.31402.43.camel@sxpert.obs.ujf-grenoble.fr>
	<1216409343.2970.16.camel@godzilla>
	<27dd34e60807181251h7c3d7f98r55b4fd9f7a036341@mail.gmail.com>
	<tkrat.95aa8db66624eba8@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Linux_1394 <linux1394-user@lists.sourceforge.net>, Norm Dressler <mlists@dressler.ca>

On Fri, Jul 18, 2008 at 1:29 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Dan Dennedy wrote:
>> On Fri, Jul 18, 2008 at 12:29 PM, Norm Dressler <mlists@dressler.ca> wrote:
>>> Would this cause my cable box to stop working after upgrading from gutsy to
>>> hardy?  I can't seem to get it to move packets anymore.  Was working great
>>> before the upgrade.
>>
>> Hardy is using still using ieee1394, not firewire; so, no, your
>> problem is not related to the subsystem and libraw1394 compatibility.
>
> Hmm.  According to a quick web search, gutsy is based on kernel 2.6.22
> and hardy on kernel 2.6.24.  I don't spot truly frightening changes to
> the ieee1394 drivers between them.  Shortlog without eth1394, pcilynx,
> sbp2:
[...]
> At this point, a listing of applications used, error messages from the
> applications, which kernel modules are loaded, and kernel log messages
> from the 1394 drivers (at boot, when the device is recognized --- or
> not, and when the application is started) would be useful to proceed. Or
> did you already file a report somewhere?

All of the applications I am aware of[1] for this use case - except
for the somewhat obscure mpg1394grab[2] - use libiec61883 and the
newer rawiso API. There has always been a little flakiness with
default /dev/raw1394 file permissions, device detection (does it scan
all firewire buses?), and telling the box to commence transmission
(connection management procedure).

Also, I noticed recently on my 2.6.23 kernel that ieee1394 failed to
register a device node for my Canopus DV converter, but firewire had
no problem. The kernel messages told me that it failed to parse the
config ROM or... that could have been a red herring because I was
going through a firewire hub on my case that has an extremely minimal
config ROM, and it always complains about that... hmm.

[1] libiec61883/test-mpeg2 and mythtv's firewire module
[2] http://www.kinodv.org/article/view/54/1/11

-- 
+-DRD-+



