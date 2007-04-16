Message-ID: <32232.222.128.195.2.1176695942.squirrel@www.dennedy.org>
In-Reply-To: <20070414214928.f6eedc1a.rdunlap@xenotime.net>
References: <4621473D.6050209@joow.be>
	<20070414214928.f6eedc1a.rdunlap@xenotime.net>
Date: Sun, 15 Apr 2007 20:59:02 -0700 (PDT)
Subject: Re: endian correctness of libiec61883
From: "Dan Dennedy" <dan@dennedy.org>
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Randy Dunlap <rdunlap@xenotime.net>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

> On Sat, 14 Apr 2007 23:27:25 +0200 Pieter Palmers wrote:
>
>> Dear all,
>>
>> We copied the packet definition from the ieee61883-private.h header file
>> for use in FreeBoB, and users reported compatibility issues with PPC
>> architectures. After debugging we found out that the definition we used
>> doesn't work. Hence that of libiec61883 won't work I guess.
>>
>> The attached patch fixes this. Is libiec61883 tested on PPC?

No, it is not by any of its developers.

> However, the C standard states:
>
> "The order of allocation of bit-fields within a unit (high-order to
> low-order or low-order to high-order) is implementation-defined."
>
> IOW, to make this struct be represented the same on any
> implementation (or architecture), it should not use bit-fields at all.

Good point. The bitfields were used to map to register formats. I should
do endian-safe register reading with bitshifting and masks, make abstract
structures, and then I can add a public API to these pieces.





