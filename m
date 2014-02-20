Message-ID: <5305ED30.8030308@hurleysoftware.com>
Date: Thu, 20 Feb 2014 06:55:28 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
References: <20140215005432.48f78593@stein>	<1392472696-7027-1-git-send-email-peter@hurleysoftware.com>
	<20140215172032.0d7db90c@stein>
In-Reply-To: <20140215172032.0d7db90c@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 02/15/2014 11:20 AM, Stefan Richter wrote:
> On Feb 15 Peter Hurley wrote:
>> On 02/14/2014 06:54 PM, Stefan Richter wrote:> On Feb 14 Peter Hurley wrote:
>>>> I disagree that the workqueue subsystem guarantees one and only one
>>>> execution context per work if the work is recycled (ie., the work function
>>>> is changed at some point after the work is first queued).
>>>
>>> Well, if that's the case, a fundamental assumption in fw-core's and
>>> fw-sbp2's way of using workqueues goes out the window indeed.  Could be
>>> fixed rather easily though.
>
> Or rather, when an actual fix was written, it will likely look as if it
> had been an easy one.

Stefan,

Did you have a solution in mind for this?
It turns out I'm hitting this bug as well, so I'd be willing to code it up.

Regards,
Peter Hurley



