Message-ID: <4701E902.3070104@monom.org>
Date: Tue, 02 Oct 2007 08:45:22 +0200
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: adopt read cycle timer ABI from raw1394
References: <tkrat.9b780b2f580f1733@s5r6.in-berlin.de>	<tkrat.4aa1f1b5ce7df936@s5r6.in-berlin.de>
	<4700BE87.2040107@joow.be>
	<59ad55d30710010903y76330624ka45747c0b5983cfd@mail.gmail.com>
In-Reply-To: <59ad55d30710010903y76330624ka45747c0b5983cfd@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Pieter Palmers <pieterp@joow.be>

>>> Pieter, do applications like yours need the cycle counter only for a few
>>> predetermined packets or for each and every packet?
>> We need it for every packet for two reasons:
>> 1) it's the only way to determine how many packets were dropped when
>> packet drops are flagged in the callback
> 
> Your application should know what the timestamp should be for each iso
> receive callback and if you see a larger value than expected you can
> use that to calculate how many cycles were lost.

That might not work if the device is synchronized to SPDIF for example. 
In this case it is possible (and very likely) that the two clock domains 
(SPDIF and the firewire bus) drift. The time difference between two 
timestamps do not have to be the same all the time. So it can be hard 
(possible?) to predict the next timestamp correctly.

daniel



