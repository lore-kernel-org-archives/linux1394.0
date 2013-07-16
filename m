Message-ID: <51E556E9.20204@ladisch.de>
Date: Tue, 16 Jul 2013 16:21:29 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein> <20130621083053.638adc2b@stein>
	<CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>
	<CAMpL_JGDdSipAignOToOKNdzKD1kzT_GATTPUZqTke7ssREdXQ@mail.gmail.com>
	<CAMpL_JE2KKkVm+ECVwmBXUGO=BuiEvqJKbRxi6pDBA_xMshrfg@mail.gmail.com>
	<20130707092614.0476691d@stein>
	<CAMpL_JE0iZ2ZfBEG45XPdzS=dgBsUF_ERxEYiJ111KX-W7LZxw@mail.gmail.com>
	<20130716151644.2989163c@stein>
In-Reply-To: <20130716151644.2989163c@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Josep Bosch <jep250@gmail.com>, David Moore <david.moore@gmail.com>, linux1394-devel@lists.sf.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
>>>Josep Bosch wrote:
>>>> When in 3.2.0.48 (working), when receiving frames is always like:
>>>>
>>>> libdc1394 debug: Juju: got iso event, cycle 0x6ab5, header_len 4096
>>>> libdc1394 debug: Juju: got iso event, cycle 0x7453, header_len 4096
>>>>
>>>> When >3.5 (not working) is like:
>>>>
>>>> libdc1394 debug: Juju: got iso event, cycle 0x4696, header_len 4096
>>>> libdc1394 debug: Juju: got iso event, cycle 0x484e, header_len 3520
>
> Without having looked deeper into the source yet, my gut feeling is that
> "prevent dropping of completed iso packet header data" is the most likely
> commit at which the regression started.

This is definitely the problem; libdc1394 assumes that every iso
interrupt event corresponds to an interrupt packet.  (FlyCap2 is said to
be based on libraw1394, but appears to behave in the same way.)

This is a regression; we must use the old behaviour by default.
However, we should be able to use the cdev ABI version as a switch.

I'll write a patch ...


Regards,
Clemens

