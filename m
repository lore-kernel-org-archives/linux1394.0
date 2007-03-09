Message-ID: <59ad55d30703090946g135ec790td9316faf2c4b1fc9@mail.gmail.com>
Date: Fri, 9 Mar 2007 12:46:18 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: raw1394 on juju
In-Reply-To: <45F11BD7.5010406@jenoptik.com>
MIME-Version: 1.0
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>
	<45F11BD7.5010406@jenoptik.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christian Steineck <christian.steineck@jenoptik.com>
Cc: linux1394-devel@lists.sourceforge.net

On 3/9/07, Christian Steineck <christian.steineck@jenoptik.com> wrote:
> Hi,
>
> i wanted to test the new juju patches, but udev doesn't create device
> files (/dev/fw*). Kernel prints something like:
>
> fw_core: created new fw device fw0 (0 config rom retries)
> fw_core: created new fw device fw1 (0 config rom retries)
>
> which looks good to me.

Yeah, that's good news, that means the stack was able to discover one
other device (fw0 is the host controller) and parse its config rom.

> Is there something to configure for getting the
> device files? I've looked at the code and think that these are character
> devices with MAJOR 240 and MINOR 0..x. Is this right? When I create
> those files, there seems to be no connected device at the libraw1394
> layer.

That's odd, udev should create those files automatically.  You can try
looking in /sys/bus/firewire/devices/fw0 and fw1.  There should be a
'dev' file there with the major and minor numbers. Another thing you
could try is the udevmonitor script (it's in /usr/sbin and you need to
be root to run it) and see if the hotplug events get through to udev.

The actual device major is dynamically assigned, so it's basically
random, the minor is assigned on a lowest-available basis.  The old
stack has a fixed major allocation of 240, but I'm not using that in
the new stack.

> Does the libraw1394 (version 1.2.1 with patch from you) already
> know how to handle the new device files? Right now i have loaded the
> modules fw-core, fw-ohci.

Yes, it should know how to do that.  There's a couple of ./configure
options to control where to look for the device files:

 --with-device-prefix; specifies the prefix of the basename of the
file, defaults to 'fw'

 --with-device-dir; specifies the directory to intially scan and
subsequently monitor for fw* devices, defaults to '/dev'

>  Do i also need to load ieee1394 and raw1394 ?

No, those are the old stack drivers. fw-core and fw-ohci are
sufficient for  most firewire use, fw-sbp2 is the storage driver.

> Questions over questions :o)
>
> Thanks so far for your great work. This looks like it could fix our
> problem with iso-recv (packet per buffer / packetsize > 4kb) in the near
> future.

Thanks for testing this out :)  The >4kb iso receive thing should
work, but I haven't yet tested it.  If it doesn't work it's probably a
minor bug/typo that is easily fixable.

cheers,
Kristian

(Christian, sorry for sending this twice, I forgot to cc the list)



