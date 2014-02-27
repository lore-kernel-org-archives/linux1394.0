Message-ID: <530F9495.5020302@hurleysoftware.com>
Date: Thu, 27 Feb 2014 14:40:05 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH v2 0/3] fix OHCI reset/LPS enable timing
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
	<20140226192850.GE880@redhat.com>
	<530E44A4.3010200@hurleysoftware.com>
	<20140227193548.GA23674@redhat.com>
In-Reply-To: <20140227193548.GA23674@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On 02/27/2014 02:35 PM, Jay Fenlason wrote:
> On Wed, Feb 26, 2014 at 02:46:44PM -0500, Peter Hurley wrote:
>> On 02/26/2014 02:28 PM, Jay Fenlason wrote:
>>> On Tue, Feb 25, 2014 at 09:57:41AM -0500, Peter Hurley wrote:
>>>> Can you test this on your FW323 (I already did on mine) and verify
>>>> this fixes the issue?
>>>
>>> It definitely made the problem go away on my test machine, however
>>> after about three hours of
>>> 	rmmod firewire-ohci ; modprobe firewire-ohci ; sleep 2
>>> the machine suffered a softlockup.  On the other hand firewire_ohci
>>> wasn't loaded at the time, and there are no firewire functions in the
>>> backtraces, so I'm tempted to blame other untested code in that
>>> kernel.
>>
>> Jay,
>>
>> Thanks for testing, despite the mixed results.
>> I'll run that same test overnight to see if I get anything similar.
>
> I re-ran the test with a sleep 2 between the rmmod and the modprobe,
> and it ran overnight without problems, so I'm going to claim there's
> an unrelated race in module unloading that is unlikely to hit anyone
> not using an artificial test like this.

Thanks for re-running this. (I got distracted last night and forgot to
run this test).

Regards,
Peter Hurley




