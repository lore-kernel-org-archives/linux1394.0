From: David Caldwell <david+1394@indigita.com>
Subject: Re: 200GB WD drive only 137GB usable
Message-ID: <568030000.1047626561@[10.0.1.8]>
In-Reply-To: <028701c2e9bf$6e3cd120$2302a8c0@ExaTravel>
References: <NDBBLGIKBJENLAMOLFHGOEDOBLAB.mknecht@controlnet.com>
 <028701c2e9bf$6e3cd120$2302a8c0@ExaTravel>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 23:23:16 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On 03/13/03 16:19:50 -0800 Humphrey Liu wrote:

> Oxford911 only has a patch to support large drive from Maxtor, not drives
> from other vendors.  Even with Maxtor HD, you will need to upgrade your
> firmware.  Contact Oxford if you want to give a try.

This was true at one point, but Oxford has released new firmware with a 
hardware hack to get around the limitation in the 911 state machine. These 
boards can support 48 bit LBA, but you have to give up dual LUN support. I 
don't know if the software upgrade will work without the hardware change, 
so it may not be possible to upgrade an existing bridge board to support 48 
bit (unless you are good at soldering surface mount parts :-)).

Someone wrote:
>> Martin,
>>    I do not think the Oxford 911 version does support this. They state
>> they are ATA-5 compliant.
>>
>>    However, the Oxford 922 states that it is ATA-6 compliant and has LBA
>> support for large drives. This 922 chip contains both 1394 and USB 2.0
>> support.

The 922 does not have the state machine problem and works with 48 bits 
natively. Also, the 922 is 1394b compliant.

-David



