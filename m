Message-ID: <42B52E3E.5050302@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: raw1394_start_async_stream help
References: <20050519144328.91962.qmail@web33013.mail.mud.yahoo.com>
In-Reply-To: <20050519144328.91962.qmail@web33013.mail.mud.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 19 01:30:06 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Joseph Richey <runner_31337@yahoo.com>

(I rediscovered this one in my list archive, flagged to be answered in 
case nobody more competent does. I hope someone corrects me where I am 
wrong.)

On 2005-05-19 Joseph Richey wrote:
> Replying to myself...
>> For raw1394_start_async_stream(), what value should be
>> passed in for the speed parameter. The closest example
>> I could find was this very old post about the
>> deprecated raw1394_start_iso_write() which also takes
>> an unsigned int for a speed. 
>> http://sourceforge.net/mailarchive/message.php?msg_id=658102
>> Are the values the same for both? 

Yes, except that the numbers quoted in that post are off by one.

> Tracing the calls through user space and the kernel, I
> can't even find where the code really uses speed. In
> raw1394_start_async_stream() speed is only used at:
> 	req.address = ((__u64)channel << 48) | speed;
> 
> Entering kernel space the call trace is:
>   raw1394_write()
>     state_connected()
>       handle_async_request()
...
> So is this just an unused parameter, or I am just missing
> something?

The link layer controller obtains the desired speed from where it is 
encoded. See OHCI 1.1 section 7.8.3. The speed parameter should finally 
end up at the right place in the header before it is handed over to the 
link layer controller.

>> And either way, wouldn't it be better for raw1394_start_async_stream()
>> to take a raw1394_iso_speed enumeration or something
>> rather than a generic unsigned int?

Use the preprocessor macros from libraw1394/ieee1394.h, i.e. 
L1394_SPEED_100 and so on. Or type-cast from enum raw1394_iso_speed to 
unsigned int.

>> Of course, if the above post has the correct values for speed, then
>> that enum's values don't line up correctly,

The numbers in that post are incorrect.

> Also, a couple of other questions:
> - Do I have to call raw1394_iso_xmit_init() or
> something to allocate the channel number? Section
> 6.2.3A of IEEE1394a-2000 makes it sound like you have
> to.

You have to allocate the channel, reallocate it on bus resets, and 
deallocate it after streaming is completed. But raw1394_iso_xmit_init() 
is not appropriate for this. In fact, libraw1394 does not contain any 
isoch resource allocation functionality. You have to perform the 
communication with the isochronous resource manager by means of lock 
transactions as described in IEEE 1394a section 8.4.3.2.

Of course only the channel has to be (re-, de-) allocated for 
asynchronous streams but no isochronous bandwidth.

> - For reception, do you just use the standard iso
> reception api, listing on the same channel?

Good question.
-- 
Stefan Richter
-=====-=-=-= -==- =--==
http://arcgraph.de/sr/



