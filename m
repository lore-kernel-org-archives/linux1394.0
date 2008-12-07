Message-ID: <493BA5D2.9040105@s5r6.in-berlin.de>
Date: Sun, 07 Dec 2008 11:30:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw1394-2.0.1?
References: <20081201212732.GH2348@ltw.loris.tv>	<27dd34e60812011331q21debf98occce635059ecf6b2@mail.gmail.com>	<20081201213914.GI2348@ltw.loris.tv>	<27dd34e60812011459w13379762qa14d030816b7598d@mail.gmail.com>	<20081202012742.GL2348@ltw.loris.tv>
	<27dd34e60812062321m33f98369m7ed67a416d347d5@mail.gmail.com>
In-Reply-To: <27dd34e60812062321m33f98369m7ed67a416d347d5@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> I want to address most of these before the next release.
> 
> On Mon, Dec 1, 2008 at 5:27 PM, Adrian Knoth <adi@drcomp.erfurt.thur.de> wrote:
>> Three things I see so far:
>>
>>   - raw1394_read_cycle_timer() cannot be called before iso_xmit_init()
>>     due to missing handle->iso.fd (fd for ioctl).
[...]
> I am looking into it this weekend. I do not see why it can not use
> handle->local_fd instead of handle->iso.fd. local_id is available upon
> successfully acquiring a handle.

Sounds plausible.

>>   - the iso packet handlers are not called.

/May/ turn out hard to debug and fix...  I too would like to work a bit
on audio issues and even already got two consumer-grade audio-out
devices here for a while but I won't have enough time throughout this
winter.

[...]
>>   - iso channel allocation reuses already claimed channels. For now, I
> 
> already addressed

This and the handle_arm_request fix are probably already worth a point
release, if the 2nd issue cannot be addressed in a short term.
-- 
Stefan Richter
-=====-==--- ==-- --===
http://arcgraph.de/sr/



