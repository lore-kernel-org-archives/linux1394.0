Message-ID: <4792D23A.9040408@redhat.com>
Date: Sat, 19 Jan 2008 23:46:50 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] increase login orb reply timeout
References: <47916B89.2060900@redhat.com>	
	<tkrat.53606c8d2165e248@s5r6.in-berlin.de>	
	<4792823F.4070504@redhat.com>
	<59ad55d30801192032h14774897q5f4a08019803df39@mail.gmail.com>
In-Reply-To: <59ad55d30801192032h14774897q5f4a08019803df39@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On Jan 19, 2008 6:05 PM, Jarod Wilson <jwilson@redhat.com> wrote:
>> Stefan Richter wrote:
>>> *All* my SBP-2 devices provide Unit_Characteristics.
>> Hrm. Kristian, are we sure csr-dump[*] is reading the mgt_ORB_timeout
>> correctly?... :)
>>
>> [*] http://cgit.freedesktop.org/~krh/juju/tree/test/csr-dump.c
> 
> Gah, ok, that's embarrassing... so maybe the unit characteristic entry
> is pretty common and in any case, as Stefans logging patch shows, it's
> easy enough to extract the max timeout.  So maybe we should just store
> that value and use MAX(max_timeout, 20s) as the login timeout.

csr-dump in my local tree now reports back mgt_ORB_timeouts, and yeah, almost
everything I've looked at so far does provide one:

$ for rom in *.rom; do echo $rom; ./csr-dump $rom | grep time; done
isight.rom
lacie-d2.rom
  sb2 mgt_ORB_timeout:          0x00003c (30s)
macbook-target-disk-mode.rom
  sb2 mgt_ORB_timeout:          0x00001e (15s)
  sb2 mgt_ORB_timeout:          0x00001e (15s)
mac-mini-osx-10.3.9.rom
m-audio-fw-solo.rom
wd-1tb-mybook-config.rom
  sb2 mgt_ORB_timeout:          0x00003c (30s)
  sb2 mgt_ORB_timeout:          0x00003c (30s)
wd-2500jb.rom
  sb2 mgt_ORB_timeout:          0x00000a (5s)

Looks like all the drives do, the ones that don't are A/V devices.

-- 
Jarod Wilson
jwilson@redhat.com




