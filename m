MIME-Version: 1.0
In-Reply-To: <20111204121152.668fab52@stein>
References: <CACVXFVP1QtpksnKZjrJhd6k0yVOF_BGuy1O=+7DWvRCkW700MA@mail.gmail.com>
	<20111203134457.7fe86921@stein>
	<CACVXFVOZeB01i67jNAks2UbfgZkTCsOw+Z60F023_-EGrj_TiA@mail.gmail.com>
	<20111204121152.668fab52@stein>
Date: Wed, 7 Dec 2011 10:20:26 +0800
Message-ID: <CACVXFVO1fQpS8tGbn=P9CzNWy9BWJ86H0Yh=p_0JqDkXp48GeA@mail.gmail.com>
Subject: Re: [BUG] Firewire nonfunctional after suspend on dell Latitude XT3
From: Ming Lei <tom.leiming@gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi,


On Sun, Dec 4, 2011 at 7:11 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> On Dec 03 Ming Lei wrote:
>> Hi Stefan,
>>
>> Thanks for your quick response.
>>
>> On Sat, Dec 3, 2011 at 8:44 PM, Stefan Richter
>> <stefanr@s5r6.in-berlin.de> wrote:
>> > On Dec 02 Ming Lei wrote:
>> >> On 3.2 -rc2, =A0firewire HDD. can't be recognized on our test machine=
 after
>> >> system sleep,
>> > [...]
>> >> [1], https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688/comm=
ents/4
>> >
>> > (By the way, thank you for forwarding reports to the upstream list.)
>> >
>> > Better to read the whole bug,
>> > https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688
>>
>> Originally the bug is reported on ubuntu 11.10 kernel, but I want to
>> see if there is still the problem on the latest upstream kernel, so
>> test and report the result on comment #4 [1], maybe it is another issue
>> which is different with the original one.
>>
>> [1],https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688/comments=
/4
>
> Well there are two kernels, and three types of misbehaviors:
>
> A) linux-image-3.0.0-12-generic-pae 3.0.0-12.20
> B) linux-image-3.2.0-030200rc2-generic 3.2.0-030200rc2.201111151435
>
> a) reconnect and re-login after resume are rejected by the target which
> =A0 was kept plugged during the suspend--resume cycle (comment #1)
> b) target, if newly plugged in after resume, is not recognized
> =A0 (comment #11, also comment #4?)
> c) fw-ohci logs "register access failure" after resume (comment #4)
>
> If I follow the logs and comments correctly, you found the following
> combinations so far, right?
>
> A + a
> B + b?
> B + c

Yes, the above are right.

>
> As I noted, in case of failure mode a) the controller's self-ID-receive/
> AT-req/ AR-resp/ AR-req DMA units work correctly. =A0On the other hand, it
> is not quite clear whether the physical response DMA unit of the FireWire
> controller works properly after PM resume. =A0Either it does not, or the
> target's firmware is thoroughly confused.
>
> In case of failure mode c), at least self-ID-receive DMA still works for
> the initial bus reset after PM resume, seemingly /after/ the SCLK-domain
> register access failure was logged.
>
> To figure out more about failure mode b), please provide IRQ debug logs.
> First, let the fw-ohci driver log all IRQs which it normally receives:
>
> # echo 7 > /sys/module/firewire_ohci/parameters/debug
> (suspend)
> (resume)
> (attach FireWire disk)
> (collect the dmesg)
>
> Then, include bus reset IRQ events which are normally not received by the
> driver. =A0This requires more than the runtime echo trick:
>
> # modprobe -r firewire-ohci
> # modprobe firewire-ohci debug=3D15
> (suspend)
> (resume)
> (attach FireWire disk)
> (collect the dmesg)
>
> Be prepared that either of this could possibly cause massive logging
> activity.

Marc has posted the results on the link below:

https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688


thanks,
--=20
Ming Lei



