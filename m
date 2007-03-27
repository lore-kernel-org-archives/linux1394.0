Message-ID: <46092476.3020305@jenoptik.com>
Date: Tue, 27 Mar 2007 16:04:38 +0200
From: Christian Steineck <christian.steineck@jenoptik.com>
MIME-Version: 1.0
Subject: Re: raw1394 on juju
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>	
	<45F11BD7.5010406@jenoptik.com>
	<59ad55d30703090946g135ec790td9316faf2c4b1fc9@mail.gmail.com>
In-Reply-To: <59ad55d30703090946g135ec790td9316faf2c4b1fc9@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Kristian,

i have got a test system now for trying your libraw1394 compatibility=20
layer. First here are the system specifications:

- Linux Kernel 2.6.20.1 with 1394 patchset from=20
http://me.in-berlin.de/~s5r6/linux1394/updates/2.6.20.y/
- libraw 1.2.1 with patch which was attached to the list by you (had to=20
comment out "create.tags=3DFW_CDEV_ISO_CONTEXT_MATCH_ALL_TAGS" in function=
=20
" raw1394_iso_recv_init" to compile it against the current juju headers)
-glibc 2.4 (yes this one has inotify support *wohoo*)

I compiled everything including kernel, modules, libraw (juju version)=20
and my application which wants to use the new juju drivers without=20
changing any sourcecode.

Unfortunately the libraw quits with an segfault when trying to write 1=20
asynchron packet to our camera board. I've tracked down the segfault to=20
the following line in raw1394.c:handle_arm_request around line 814:

memcpy(rrb->request.buffer, request->data, in_length);

This memcpy seems to be faulty.

This is the last printout of libraw: "got write request,=20
offset=3D0x100000000000, length=3D132"

After a couple of test runnings dmesg has two entries which could be=20
fully unrelated, but anyways:

"fw_core: Unsolicited response (source ffc0, tlabel 2)"
"fw_core: Unsolicited response (source ffc0, tlabel 8)"

Whe where able to connect to our camera (so node detection, read guid=20
out of configrom did work out of the box).

What kind of testhardware do you have. As a statement of my project=20
manager maybe we could provide you a camera board for finishing the=20
development of juju and libraw emulation. I could write a test=20
application which does something meaningful with the board over=20
firewire. The communication with the camera is asynchron. The transfer=20
of image data is isochron. So we need both of this to work.

well thats it for now.

Thanks for the great development so far

Christian

Kristian H=C3=B8gsberg schrieb:
> On 3/9/07, Christian Steineck <christian.steineck@jenoptik.com> wrote:
>> Hi,
>>
>> i wanted to test the new juju patches, but udev doesn't create device
>> files (/dev/fw*). Kernel prints something like:
>>
>> fw_core: created new fw device fw0 (0 config rom retries)
>> fw_core: created new fw device fw1 (0 config rom retries)
>>
>> which looks good to me.
>
> Yeah, that's good news, that means the stack was able to discover one
> other device (fw0 is the host controller) and parse its config rom.




