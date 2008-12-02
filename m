Message-ID: <27dd34e60812020956p75b7958bpfb5bab47150d4f13@mail.gmail.com>
Date: Tue, 2 Dec 2008 09:56:49 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: [libraw1394 patch] Fix raw1394_channel_modify() on firewire-core
	(juju)
In-Reply-To: <tkrat.8b7ed903fb95bd37@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <20081202010802.GK2348@ltw.loris.tv>
	<4934EDCD.1050503@s5r6.in-berlin.de>
	<20081202102015.GM2348@ltw.loris.tv>
	<tkrat.8b7ed903fb95bd37@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Dec 2, 2008 at 3:39 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Reported by Adrian Knoth:  fw_channel_modify() was unable to allocate
> some channels which were actually free.
> http://marc.info/?l=linux1394-devel&t=122818128900002
>
> This can be easily fixed by replacing fw_channel_modify() by
> ieee1394_channel_modify() because this is highlevel enough to work with
> Juju as well.  We only may want a separate fw_channel_modify() in the
> future when firewire-core gains a special ioctl() for that.

Thanks. I recall when merging these two, I looked suspiciously at the
fw version of the function, but I was caught up in the flow of the
merging process.



