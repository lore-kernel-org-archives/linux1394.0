Message-ID: <5319D55E.3030202@hurleysoftware.com>
Date: Fri, 07 Mar 2014 09:19:10 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
References: "
	<c664e63df60d2716b9757f6c771865e6@gatzka.org>"	<5311F319.5000009@hurleysoftware.com>	<bd127a635afc3fcbfeb9eb8281c4c21e@gatzka.org>	<5317701D.4030809@hurleysoftware.com>
	<23bf61c06219f80ea8a1c402c9b62fd9@gatzka.org>
In-Reply-To: <23bf61c06219f80ea8a1c402c9b62fd9@gatzka.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

On 03/06/2014 04:15 AM, Stephan Gatzka wrote:
>
>>
>> I'm not sure this is the right approach because it may require
>> significantly more interim states defined to work properly.
>
> Yeah, but this reflects the complexity of the device handling stuff.
> I would definitely prefer a clean state machine that handles all the use
> cases (and can be proved to be complete and consistent), even if this
> might end up in lots of states.

Agreed, a state machine is the only reasonable design here.

> Maybe its worth to depict the state machine in a graphical manner. Then
> it's probably easier to discuss the stuff.

I'm modeling the state machine in SDL. However, the execution model of SDL
features an unbounded input queue of events which the state machine consumes
in FIFO sequence.

So while state machine behavior will be clearly documented, and the relationship
between event senders and state machine clarified, I'm not sure how much use
it will be reasoning away an input FIFO.

Hopefully, I can finish the SDL flowchart this weekend.

Regards,
Peter Hurley



