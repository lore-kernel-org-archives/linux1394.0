Message-ID: <BLU0-SMTP12B809D527F768CCC42B18B7180@phx.gbl>
Date: Wed, 16 May 2012 14:12:55 +0100
From: Rob Allen <ra-kernel@hotmail.co.uk>
MIME-Version: 1.0
Subject: Re: [Bug 43244] New: firewire_ohci prevents boot
References: <bug-43244-4803@https.bugzilla.kernel.org/>
	<20120513221357.7574ae79@stein> <4FB0A6F6.9050504@ladisch.de>
	<CAE9FiQXA4C8hACXChokL4CZVBDhdh17Qs7tngn5q-pS0U5=bPQ@mail.gmail.com>
In-Reply-To: <CAE9FiQXA4C8hACXChokL4CZVBDhdh17Qs7tngn5q-pS0U5=bPQ@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Yinghai Lu <yinghai@kernel.org>
Cc: bugzilla-daemon@bugzilla.kernel.org, Ram Pai <linuxram@us.ibm.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-pci@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On 14/05/12 07:39, Yinghai Lu wrote:
> On Sun, May 13, 2012 at 11:32 PM, Clemens Ladisch<clemens@ladisch.de>  wrote:
>> I'm not sure how resource-related changes can result in something that looks
>> like a power management issue, but maybe the chip doesn't allow register
>> accesses after its resources are moved, or something like that.  Any ideas?
>>
>
> can you post full log with pci debug enabled with lastest upsteam kernel?

Yinghai,

Sorry for the delay.

I'm happy to do that, although I need with some guidance on what I need 
to enable to get the required output.

(I've been using pre-built kernels so far, and I've never built and 
installed from source. I'm not averse to doing so, but please just bear 
it in mind that I'm a newbie!)

Thanks,
Rob



