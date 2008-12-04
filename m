Message-ID: <27dd34e60812032050i37a7c83eme48b5ee6fc3993bb@mail.gmail.com>
Date: Wed, 3 Dec 2008 20:50:05 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: [libraw1394 patch] Fix raw1394_channel_modify() on firewire-core
	(juju)
In-Reply-To: <27dd34e60812020956p75b7958bpfb5bab47150d4f13@mail.gmail.com>
MIME-Version: 1.0
References: <20081202010802.GK2348@ltw.loris.tv>
	<4934EDCD.1050503@s5r6.in-berlin.de>
	<20081202102015.GM2348@ltw.loris.tv>
	<tkrat.8b7ed903fb95bd37@s5r6.in-berlin.de>
	<27dd34e60812020956p75b7958bpfb5bab47150d4f13@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Dec 2, 2008 at 9:56 AM, Dan Dennedy <dan@dennedy.org> wrote:
> On Tue, Dec 2, 2008 at 3:39 AM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
>> Reported by Adrian Knoth:  fw_channel_modify() was unable to allocate
>> some channels which were actually free.
>> http://marc.info/?l=linux1394-devel&t=122818128900002
>>
>> This can be easily fixed by replacing fw_channel_modify() by
>> ieee1394_channel_modify() because this is highlevel enough to work with
>> Juju as well.  We only may want a separate fw_channel_modify() in the
>> future when firewire-core gains a special ioctl() for that.
>

This is applied in my git tree. I tested the channel allocation
against ieee1394, but I recently update Arch Linux, which installed
its new kernel without the firewire subsystem option. So, I have to
work toward getting a firewire subsystem going again.

-- 
+-DRD-+



