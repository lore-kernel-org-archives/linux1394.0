Message-ID: <59ad55d30703271233s781b8e64u22e2145047edf190@mail.gmail.com>
Date: Tue, 27 Mar 2007 15:33:03 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: raw1394 on juju
In-Reply-To: <46092476.3020305@jenoptik.com>
MIME-Version: 1.0
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>
	<45F11BD7.5010406@jenoptik.com>
	<59ad55d30703090946g135ec790td9316faf2c4b1fc9@mail.gmail.com>
	<46092476.3020305@jenoptik.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christian Steineck <christian.steineck@jenoptik.com>
Cc: linux1394-devel@lists.sourceforge.net

On 3/27/07, Christian Steineck <christian.steineck@jenoptik.com> wrote:
> Hi Kristian,

Hi Christian,

Thanks for testing this, however, it's still lacking in the rawiso
department and the arm stuff needs some debugging.

> i have got a test system now for trying your libraw1394 compatibility
> layer. First here are the system specifications:
>
> - Linux Kernel 2.6.20.1 with 1394 patchset from
> http://me.in-berlin.de/~s5r6/linux1394/updates/2.6.20.y/
> - libraw 1.2.1 with patch which was attached to the list by you (had to
> comment out "create.tags=FW_CDEV_ISO_CONTEXT_MATCH_ALL_TAGS" in function
> " raw1394_iso_recv_init" to compile it against the current juju headers)
> -glibc 2.4 (yes this one has inotify support *wohoo*)
>
> I compiled everything including kernel, modules, libraw (juju version)
> and my application which wants to use the new juju drivers without
> changing any sourcecode.
>
> Unfortunately the libraw quits with an segfault when trying to write 1
> asynchron packet to our camera board. I've tracked down the segfault to
> the following line in raw1394.c:handle_arm_request around line 814:

It's a good idea to run tools/testlibraw from libraw1394 to see how
well things are working.

> memcpy(rrb->request.buffer, request->data, in_length);
>
> This memcpy seems to be faulty.
>
> This is the last printout of libraw: "got write request,
> offset=0x100000000000, length=132"
>
> After a couple of test runnings dmesg has two entries which could be
> fully unrelated, but anyways:
>
> "fw_core: Unsolicited response (source ffc0, tlabel 2)"
> "fw_core: Unsolicited response (source ffc0, tlabel 8)"
>
> Whe where able to connect to our camera (so node detection, read guid
> out of configrom did work out of the box).
>
> What kind of testhardware do you have. As a statement of my project
> manager maybe we could provide you a camera board for finishing the
> development of juju and libraw emulation. I could write a test
> application which does something meaningful with the board over
> firewire. The communication with the camera is asynchron. The transfer
> of image data is isochron. So we need both of this to work.

That may work, but there's still work to be done to get the juju
version of raw1394 fully functional, specifically the ARM feature and
rawiso API are likely not functional.  I have an iSight here and a
camcorder, a bunch of controllers and more harddisks than I care to
count.  My plan is to test the rawiso streaming with tools/sendiso and
tools/dumpiso, and libiec61883, and expand the testlibraw testcase
with a couple of ARM test cases.  Once this stuff lands juju
libraw1394 should be much more useful, and your test should be more
succesful :)

thanks,
Kristian



