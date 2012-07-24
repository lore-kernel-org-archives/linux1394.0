Message-ID: <500E8A9E.6050604@ladisch.de>
Date: Tue, 24 Jul 2012 13:44:30 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] Help requested: new HSS1394 MIDI back-end
References: <4FBFE0D5.8030501@mixxx.org> <4FC23123.8000702@ladisch.de>
	<4FC295AD.1030901@mixxx.org> <4FC3929F.4050304@ladisch.de>
	<4FC3E2AD.70802@mixxx.org> <4FC501DA.3050900@ladisch.de>
	<4FC5451A.9000107@mixxx.org>
In-Reply-To: <4FC5451A.9000107@mixxx.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Sean M. Pappalardo - D.J. Pegasus" <spappalardo@mixxx.org>
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net

I wrote:
> I wrote:
>> Sean M. Pappalardo - D.J. Pegasus wrote:
>>> I also see an F9 message slip through once in awhile according to amidi -d:
>>
>> The driver currently assumes that there is exactly one MIDI message per
>> packet.  It appears that this is not true, and if F9 and real MIDI
>> commands are mixed in one packet, the result is not correct.
>
> New patch below.

Ping?  Does it work?  Wouldn't it be time to move it into the kernel?
Would you be OK with this tag on the patch?
  Tested-by: Sean M. Pappalardo - D.J. Pegasus <spappalardo@mixxx.org>


Regards,
Clemens



