Message-ID: <519CC482.9030302@hurleysoftware.com>
Date: Wed, 22 May 2013 09:13:38 -0400
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) does not
	return
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<519BA6AC.1080600@hurleysoftware.com>
	<62922216e6007f9ef83956e0ca202644@gatzka.org>
In-Reply-To: <62922216e6007f9ef83956e0ca202644@gatzka.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: Tejun Heo <tj@kernel.org>, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

On 05/21/2013 02:28 PM, Stephan Gatzka wrote:
>> I've observed the string of bus resets on startup as well and I think
>> it has to do
>> with failing to ack the interrupt promptly because the log printk()
>> takes too long (>50us).
>> The point being that I don't think this is contributing to the
>> create_worker() +10ms
>> delay.
>
> That depends on. The console on embedded systems (like ours) often runs on a serial port with 115200 baud. We measured the cost of a printk and dependent of the length and parameters that might easily go up to several ms. So dependent on the console level set you might run into trouble.

Sorry. I hadn't realized this was on an embedded system. (So I could have
avoided the careful static analysis I did of the ohci->lock and
the contending work items :) ).

I could easily believe delays in excess of 10ms on a serial console.

Regards,
Peter Hurley




