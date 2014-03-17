Message-ID: <5326B651.4070309@sakamocchi.jp>
Date: Mon, 17 Mar 2014 17:46:09 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Generating bus-reset by kernel module in the other subsystem
Content-Type: text/plain; charset=ISO-2022-JP
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I'm a developer in ALSA/FFADO projects and currently working for ALSA
drivers to support some firewire devices. This time I have two question
about generating bus-reset by kernel module in the other subsystem.

1.Currently, I want to use 'fw_schedule_bus_reset()' in my drivers. This
symbol is exported but there is no headers to other subsystem. Are there
any reasons?

2.I have a plan to use this function with wait_queue in driver's probe()
function. Once generating bus-reset in probe(), the driver's update() is
called. Then the wait_queue is completed and probe() continue to
process. But I'm afraid of race condition between probe() and update().
Does this way work well?


Let me describe a reason to generating bus-reset by my drivers.

I've confirmed two devices often send no response in asynchronous
transactions. This frequently causes transaction timeouts and a lack of
smooth operation. Please see:
[alsa-devel] [PATCH 39/39] bebob: Add support for M-Audio special
Firewire series
http://mailman.alsa-project.org/pipermail/alsa-devel/2014-February/073484.html
[alsa-devel] [PATCH 18/39] firewire-lib: Add a fallback at RCODE_CANCELLED
http://mailman.alsa-project.org/pipermail/alsa-devel/2014-February/073463.html

But a few days ago, I experienced that bus-reset changes this state.
Once I generate bus-reset by FFADO tools or jujuutils, my device
correctly send responses against requests from drivers.

The person who has another one also experienced similar situation.
According to his experience, any AV/C transactions seem to cause this
situation.

I don't know the reason that the devices need several bus reset. For me,
all of devices are like 'black box'. But I guess bus-reset from other
devices initializes device's internal queue and device's firmware
requires this initialization.


Regards

Takashi Sakamoto
o-takashi@sakamocchi.jp



