Date: Sun, 18 Feb 2024 17:42:07 -0800
From: Adam Goldman <adamg@pobox.com>
Subject: Re: Question regarding linux1394 and bug report
Message-ID: <ZdKx77WEaiXMB1Vr@iguana.24-8.net>
References: <67f8f49f-0e95-49d4-abf5-9cb4692d9dd3@tasossah.com>
 <20240105150222.GA11325@workstation.local>
 <ZahqJTeKy6W2IRix@iguana.24-8.net>
 <36ab63e4-91a2-415f-9dca-0bd748aa58da@tasossah.com>
 <Za9jagkjzL4uVFkC@iguana.24-8.net>
 <ZcsyUsWtzoLzfPwu@iguana.24-8.net>
 <20cede4b-8060-4f6f-8a9b-7cb986a3d1b4@tasossah.com>
MIME-Version: 1.0
In-Reply-To: <20cede4b-8060-4f6f-8a9b-7cb986a3d1b4@tasossah.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Tasos Sahanidis <tasos@tasossah.com>
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>, linux1394-devel@lists.sourceforge.net

Hi Tasos,

On Tue, Feb 13, 2024 at 12:18:01PM +0200, Tasos Sahanidis wrote:
> Thank you for still looking into this. Apologies the late response once 
> more. Things got a bit out of hand...

Unfortunately, I haven't had much time for FireWire recently, so my 
response is also late. Thank you for the additional logs.

> I thought maybe it works if the system boots with the camera plugged in, 
> so I powered off the system, power cycled the camera, and booted 
> directly to 6.7. Except 6.7 crashed on boot without any logs. I did not 
> at the time have another machine with a serial port, so I was unable to 
> gather any logs, and I didn't have time to test out netconsole. A few 
> more reboots with the camera plugged in, and the system eventually 
> booted, but I got the following mess:
> 
> [   88.040334] firewire_ohci 0000:01:03.0: IRQ 00020000 busReset
> [message repeated every 5~10us]
> [   88.062147] firewire_ohci 0000:01:03.0: IRQ 00020000 busReset
> [   88.062155] firewire_ohci 0000:01:03.0: IRQ 00020000 busReset
> [   88.062162] firewire_ohci 0000:01:03.0: IRQ 00020010 AR_req busReset
> [   88.062169] firewire_ohci 0000:01:03.0: IRQ 00020000 busReset

Are you setting debug=-1 when loading the module? I believe 
OHCI_PARAM_DEBUG_BUSRESETS has been broken for years. It will freeze the 
system or spam tons of busReset log entries if enabled during module 
load, even without a camera connected. debug=7 should be safe.

By the way, I will be submitting a patch relating to bus resets soon, 
but don't get excited. It won't help with the problem you're 
experiencing.

-- Adam



