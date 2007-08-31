In-Reply-To: <46CEA681.20306@s5r6.in-berlin.de>
References: <BBAE756DD108364190F99D76BF1B410139CF80@srv-com-1-bode.bode.local>
	<46CEA681.20306@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v752.3)
Message-Id: <FB166513-7BCB-41F5-9C56-05B936B7F3FF@dennedy.org>
From: Dan Dennedy <dan@dennedy.org>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
Date: Thu, 30 Aug 2007 18:46:23 -0700
Content-Type: text/plain; charset="ISO-8859-1"; delsp=yes; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 24, 2007, at 2:36 AM, Stefan Richter wrote:
> H=E4nel Matthias wrote:
> ...
>> Sure, I it's been about isochronous reception. Unfortunately, I am=20=20
>> not sure what
>> test-mpeg2 does. I assume it's some kind of a DV layer. If it's DV=20=20
>> and based on
>> libdv1394 there are isochronous transfers and you have to forget=20=20
>> about my
>> asynchronous patches they won't work.
>
> At least the current test-mpeg2, which is part of the libiec61883=20=20
> source
> distribution, works over libiec61883/ libraw1394/ raw1394.
>
> Apart from the isochronous data transfer, there is the asynchronous=20=20
> CMP
> traffic (Connection Management Procedures).  There I don't know which
> node is requester and which node responder, and if this traffic is
> somehow interleaved with the iso traffic.  (I suppose not, unless=20=20
> maybe
> in case of bus resets.  I don't know the spec.)

The asynch CMP is done only at the beginning with test-mpeg2, the=20=20
remainder is iso until the end when there is more asynch for CMP.=20=20
There is no bus reset handling in the intentionally simple test-=20
mpeg2. FYI, there is now a dvgrab 3.0 that is intended to replace the=20=20
role test-mpeg2 has been serving the community.

I have a Core 2 Duo MacBook Pro with Linux 2.6.22 x86_64 installed. I=20=20
am not yet volunteering to debug this, but at least you know I am=20=20
equipped--whatever that means--I don't know either :-/




