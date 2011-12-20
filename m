MIME-Version: 1.0
Sender: cfkarsten@gmail.com
In-Reply-To: <20111221001031.539ef397@stein>
References: <20111220213017.75ff380c@stein> <20111220213120.5e275f10@stein>
	<CADmzSSjfFgrAroh8jZfC-q0dNuDgsyoNcUfTik6gBx75zrngFw@mail.gmail.com>
	<20111221001031.539ef397@stein>
From: Carl Karsten <carl@personnelware.com>
Date: Tue, 20 Dec 2011 17:42:54 -0600
Message-ID: <CADmzSShYiyP3okwu51P3XoZOs89F-ChUJCmVuO=4ZS31PZjvUA@mail.gmail.com>
Subject: Re: [PATCH 1/3] firewire: do not expose globally unique IDs in the
	kernel log
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Tue, Dec 20, 2011 at 5:10 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> On Dec 20 Carl Karsten wrote:
>> grumble.
>>
>> I use those guids like so:
>>
>> plug in dv cam, dmesg, cut guid to clipboard, run:
>> dvgrab -guid (paste)
>
> How about:
>
> =A0 =A0 =A0 =A0#!/bin/sh
> =A0 =A0 =A0 =A0guid=3D$(cat /sys/bus/firewire/devices/$1/guid)
> =A0 =A0 =A0 =A0shift
> =A0 =A0 =A0 =A0dvgrab -guid $guid "$@"
>
> To be called as "dvgrab-wrapper fw3 [more dvgrab options]", with fw3 being
> the device of your choice, e.g. the one that just scrolled by in syslog.
>
> Or you run "grep . /sys/bus/firewire/devices/*/guid | sed s/\\/guid:/\\t/"
> before dvgrab, and you get a list of GUIDs from which you can copy and
> paste.

I can't rely on these scripts being available, and I certainly won't
to try and create them on the fly when I need them (which is often as
a talk is starting and I am already in a panic trying to figure out
why something isn't working... every second counts, and my brain is
topped out.)

>
>> It also kinda helps me keep track of what devices are misbehaving, but
>> this alone isn't very important.
>>
>> Any chance of making this configurable?
>
> So far the configuration of the "new" firewire drivers were kept at an
> essential minimum, and I am hesitant to add more baroque ones. =A0I would
> rather drop this patch now that there was negative feedback, unless there
> is going to be positive feedback as well.

+1.

As a peace offering to people that want to x them out before posting:

juser@pc8:~$ sed -r 's/(GUID
[0-9A-Fa-f]{8})[0-9A-Fa-f]{8}/\1xxxxxxxx/' /var/log/syslog

snip snip
Dec 20 08:30:00 pc8 kernel: [    1.980149] firewire_core: created
device fw0: GUID 00241b00xxxxxxxx, S100

--=20
Carl K



