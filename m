Message-ID: <4B54FFF9.9000906@s5r6.in-berlin.de>
Date: Tue, 19 Jan 2010 01:42:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: net: fix panic in fwnet_write_complete
References: <574312453.20100114002526@gmail.com>
	<4B4E4D73.5060100@s5r6.in-berlin.de>
	<4B4E4FD7.9060403@s5r6.in-berlin.de>
	<4B53291A.5050901@s5r6.in-berlin.de>
	<1833218156.20100118151651@gmail.com>
	<4B547154.40700@s5r6.in-berlin.de>
	<tkrat.a8b022df2a5d588d@s5r6.in-berlin.de>
In-Reply-To: <tkrat.a8b022df2a5d588d@s5r6.in-berlin.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?0JjQu9GM0Y8g0JHQsNGB0LjQvQ==?= <basinilya@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> The fix is to add checks in the tx soft RQ and in the tasklet to
> determine who of these two is the last referrer to the transaction
> object.  Then handle the cleanup of the object by the last referrer
> rather than assuming that the tasklet is always the last one.
...
> =D0=98=D0=BB=D1=8C=D1=8F, could you give this a try?

My own testing on a dual core box --- peered with another Linux box
which ran the older eth1394 --- worked OK so far for transfers of
massive files (> 4 GiB) back and forth via FTP and ssh running on a text
console.

But in my first attempt to use FTP on X11 --- i.e. with more concurrent
interrupt sources --- the firewire-net box crashed very soon.  In that
test I used Dolphin of KDE as FTP client, and the crash already happened
after Dolphin had loaded and displayed the remote home directory and was
peeking into files for preview data.  I got the following trace:

------------: cut here ]------------=09=09=09
kernel: BUG at mm/slab.c:2885!=20=20=09=09=09
invalid: opcode: 0000 [#1]=09=09=09=09
PREEMPT:=09=09=09=09=09=09
SMP:=09=09=09=09=09=09=09
DEBUG_PAGEALLOC:=09=09=09=09=09
=09=09=09=09=09=09=09
last: sysfs file:
/sys/devices/pci0000:00/0000:00:1e.0/0000:03:03.0/fw0/units=09=09=09=09=09=
=09=09=09
Modules: linked in:=09=09=09=09=09
firewire_net:=09=09=09=09=09=09
firewire_ohci:=20=20=09=09=09=09=09
firewire_core:=20=20=09=09=09=09=09
netconsole:=09=09=09=09=09=09
nfs:=09=09=09=09=09=09=09
lockd:=20=20=09=09=09=09=09=09
sunrpc:=20=09=09=09=09=09=09
i915:=09=09=09=09=09=09=09
drm_kms_helper:=20=09=09=09=09=09
drm:=09=09=09=09=09=09=09
i2c_algo_bit:=09=09=09=09=09=09
snd_hda_codec_idt:=09=09=09=09=09
snd_hda_intel:=20=20=09=09=09=09=09
snd_hda_codec:=20=20=09=09=09=09=09
applesmc:=09=09=09=09=09=09
led_class:=09=09=09=09=09=09
input_polldev:=20=20=09=09=09=09=09
snd_pcm:=09=09=09=09=09=09
rtc:=09=09=09=09=09=09=09
i2c_i801:=09=09=09=09=09=09
snd_timer:=09=09=09=09=09=09
sg:=09=09=09=09=09=09=09
sky2:=09=09=09=09=09=09=09
snd:=09=09=09=09=09=09=09
video:=20=20=09=09=09=09=09=09
backlight:=09=09=09=09=09=09
snd_page_alloc:=20=09=09=09=09=09
thermal:=09=09=09=09=09=09
output:=20=09=09=09=09=09=09
button:=20=09=09=09=09=09=09
=09=09=09=09=09=09=09
=09=09=09=09=09=09=09
Pid: 4267, comm: kio_thumbnail Not tainted 2.6.33-rc4 #2
Mac-F4208EC8/Macmini1,1=09=09=09=09=09=09=09
EIP: 0060:[<c1080e4f>] EFLAGS: 00010006 CPU: 0=20=20=09
EIP: is at cache_free_debugcheck+0x1e8/0x2e8=09=09
EAX: f8efddca EBX: f2008000 ECX: 65727661 EDX: 00c38e0a
ESI: d84156c5 EDI: f707fe40 EBP: f07fddc0 ESP: f07fdd80
DS: 007b ES: 007b FS: 00d8 GS: 0033 SS: 0068=09=09
Process: kio_thumbnail (pid: 4267, ti=3Df07fc000 task=3Df079b6e8
task.ti=3Df07fc000)=20=20=09=09=09=09=09=09=09
Stack:=20=20=09=09=09=09=09=09
f2008e20:=09=09=09=09=09=09
00000000:=09=09=09=09=09=09
0000000c:=09=09=09=09=09=09
c11c6f96:=09=09=09=09=09=09
00640100:=09=09=09=09=09=09
f2008000:=09=09=09=09=09=09
635688c0:=09=09=09=09=09=09
d84156c5:=09=09=09=09=09=09
=09=09=09=09=09=09=09
kernel:=20=09=09=09=09=09=09
f2008ec0:=09=09=09=09=09=09
00000082:=09=09=09=09=09=09
f2008e18:=09=09=09=09=09=09
00000000:=09=09=09=09=09=09
00000000:=09=09=09=09=09=09
f715ff30:=09=09=09=09=09=09
f707fe40:=09=09=09=09=09=09
f2008e20:=09=09=09=09=09=09
=09=09=09=09=09=09=09
kernel:=20=09=09=09=09=09=09
f07fddd8:=09=09=09=09=09=09
c108137c:=09=09=09=09=09=09
00000282:
f2008e20:
f2008e3c:
00000060:
f07fdde4:
c11c6f96:

Call: Trace:
? __kfree_skb+0x6e/0x71
? kmem_cache_free+0x56/0xb0
? __kfree_skb+0x6e/0x71
? kfree_skb+0x2b/0x2d
? unix_stream_recvmsg+0x3c3/0x48d
? file_read_actor+0x74/0xcc
? sock_aio_read+0xf2/0x107
? do_sync_read+0x89/0xc7


This was all that made it out via netconsole.  This was on 2.6.33-rc4
and I think I am going back to 2.6.32.y to eliminate unrelated .33-rc
flakiness from my testing.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D--=3D=3D
http://arcgraph.de/sr/



