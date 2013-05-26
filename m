Message-ID: <51A20AEE.7060201@sakamocchi.jp>
Date: Sun, 26 May 2013 22:15:26 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: How to get driver_data of struct ieee1394_device_id in kernel driver
	module?
Content-Type: text/plain; charset=ISO-2022-JP
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I'm a newbile for Linux Firewire subsystem and not used to IEEE 1394 bus
programing in Linux.
So I happy to get your advices.

Currently I'm working for some drivers of ALSA in kernel land.
Then some devices to which the same module applies need to handle its
own operations.
To implement these operations, I think it good to utilize driver_data of
struct ieee1394_evice_id entry.

This is example.
For entry:
https://github.com/takaswie/snd-firewire-improve/blob/f509e4587c3f7b18eda70d07b616ef01be3546ef/bebob/bebob.c#L462
For usage:
https://github.com/takaswie/snd-firewire-improve/blob/f509e4587c3f7b18eda70d07b616ef01be3546ef/bebob/bebob.c#L362

(In this case, I use the cast between (kernel_ulong_t) and (struct
snd_bebob_ops *) but I have no confidence that this is better...)

Anyway, this module need to know the id for the current device in
device_id table but I have no idea to get the id. Do you know good way
to get it in module's probing process?


Regards

Takashi Sakamoto



