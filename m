From: "sean darcy" <seandarcy@hotmail.com>
Subject: Re: does anyone have 1394 working on 2.6.9-rcX? Works in 2.6.8!
Mime-Version: 1.0
Message-ID: <BAY9-F39dAAM7TrssZ800045b5d@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 11 02:56:26 2004
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: y.zhang-4@student.utwente.nl
Cc: linux1394-devel@lists.sourceforge.net

>;From: &quot;Zhang Yuchen&quot; &lt;y.zhang-4@student.utwente.nl&gt;

>Hi,
>
>I have one question for myself and one answer for you.
>
>Question:
>
>>I did notice verbose 1394 logging, which i turned on and build with
>>rc3-bk9.
>
>How did you turned on the verbose 1394 logging? In my case, I choose to
>;build 1394 as kernel modules in the kernel configuration file, but there 
>is
>no option to turn on the logging.
>

# IEEE 1394 (FireWire) support
CONFIG_IEEE1394=m
CONFIG_IEEE1394_VERBOSEDEBUG=y     <<<<
# CONFIG_IEEE1394_OUI_DB is not set
CONFIG_IEEE1394_EXTRA_CONFIG_ROMS=y
# CONFIG_IEEE1394_CONFIG_ROM_IP1394 is not set

It's the second item in the firewire setup.


>Answer:
>
>>in_bus_reset is always on. Yours isn't. I 'm pretty certain this is  the
>>problem.
>>
>>cat /sys/bus/ieee1394/devices/fw-host0/in_bus_reset
>>
>>1
>
>I used to run into this problem also. In my case, it was the hardware
>problem. On my pc/104 1394 board, there is a fuse behind the 1394 port.
>
>When the current on the fuse is lower than certain value, the bus will keep
>;on resetting itself. So maybe you should look into the spec. of your 1394
>board.
>

I'll check, but I doubt this is the issue.  The board works correctly under 
2.6.8.1.

FWIW:
lspci:
FireWire (IEEE 1394): Agere Systems (former Lucent Microelectronics) FW323 
(rev 04).

sean





