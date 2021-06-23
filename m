Date: Wed, 23 Jun 2021 14:14:32 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: FireWire OHCI Driver Issue
Message-ID: <YNLDOP/yW9uDG1VF@workstation>
References: <MN2PR07MB724736CDFE0D13C83CFEC7A797099@MN2PR07MB7247.namprd07.prod.outlook.com>
MIME-Version: 1.0
In-Reply-To: <MN2PR07MB724736CDFE0D13C83CFEC7A797099@MN2PR07MB7247.namprd07.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Yoder, Lukas P" <lukas.yoder@gatech.edu>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Hi,

On Wed, Jun 23, 2021 at 12:14:00AM +0000, Yoder, Lukas P wrote:
>    Hello,
> 
>    I'm using the vanilla Linux kernel version 5.10.27, and I'm
>    encountering an issue with the firewire-ohci driver when interfacing
>    with my OHCI-compliant Texas Instruments TSB12LV26 IEEE-1394 Controller
>    (over PCI).
> 
>    Devices show up under "/dev/fw0" and "/dev/fw1". In the kernel's sysfs
>    under "/sys/bus/firewire/devices/", I see "fw0", "fw1", and "fw1.0".
> 
>    If I build the OHCI driver into my kernel, I get nonsensical values in
>    "/sys/bus/firewire/devices/fw0/config_rom". If I instead build it as a
>    module and manually run "modprobe firewire-ohci" after boot, when I
>    read "/sys/bus/firewire/devices/fw0/config_rom", I get the name of the
>    Juju stack spelled backwards alongside garbled text:
>    [1]https://pastebin.com/hm7Y6SBr
> 
>    Regardless of whether I build the OHCI driver into my kernel or as a
>    module, if I try to get information about the "fw1" device at
>    "/sys/bus/firewire/devices/fw1/config_rom", I get the device name
>    spelled strangely as well: [2]https://pastebin.com/raw/dsHuWrzM
> 
>    I believe fw1's "config_rom" should read "QImaging Retiga Digital
>    Camera (v100)".
> 
>    This does not appear to be a problem with my card because it doesn't
>    know anything about the Linux "Juju" stack.

Against your expectation for string literal, the content of 'config_rom'
node is binary data, including structured metadata.

We can see the format of content in ISO/IEC 13213 (formerly IEEE 1212). The
'crpp' (Python script) in linux-firewire-utils is available to parse it:

 * https://github.com/cladisch/linux-firewire-utils

I note that the content of 'config_rom' node is aligned to host endiannes.

>    Here is my kernel config: [3]https://pastebin.com/raw/dw9w3KtN
> 
>    Here is the relevant portion of my `lspci` output:
>    [4]https://pastebin.com/raw/9QFugen9
> 
>    Here is output of `tree /sys/bus/firewire/devices/`:
>    [5]https://pastebin.com/raw/TMaW1S0T
> 
>    Here is output of `grep -R . *` in "/sys/bus/firewire/devices/":
>    [6]https://pastebin.com/raw/6ZGW7fD1
> 
>    It's very strange that the strings in the config_rom's are backwards
>    and out of order. Could this be an issue of endianness?

As a side note, the camera does not have IIDC-compliant content of
configuration ROM:

> fw1/fw1.0/specifier_id:0x0006e3
> ...
> fw1/fw1.0/version:0x000100
> fw1/fw1.0/modalias:ieee1394:ven000006E3mo00000000sp000006E3ver00000100
> ...
> fw1/vendor:0x0006e3

If it were compliant, the value of specifier_id should be 0x00a02d
(=OUI of 1394TA). I'm not good at IIDC specification and implementations,
but I think device enumeration by libdc1394 might fail.


Regards

Takashi Sakamoto



