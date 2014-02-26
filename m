Message-ID: <530E44A4.3010200@hurleysoftware.com>
Date: Wed, 26 Feb 2014 14:46:44 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH v2 0/3] fix OHCI reset/LPS enable timing
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
	<20140226192850.GE880@redhat.com>
In-Reply-To: <20140226192850.GE880@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On 02/26/2014 02:28 PM, Jay Fenlason wrote:
> On Tue, Feb 25, 2014 at 09:57:41AM -0500, Peter Hurley wrote:
>> Can you test this on your FW323 (I already did on mine) and verify
>> this fixes the issue?
>
> It definitely made the problem go away on my test machine, however
> after about three hours of
> 	rmmod firewire-ohci ; modprobe firewire-ohci ; sleep 2
> the machine suffered a softlockup.  On the other hand firewire_ohci
> wasn't loaded at the time, and there are no firewire functions in the
> backtraces, so I'm tempted to blame other untested code in that
> kernel.

Jay,

Thanks for testing, despite the mixed results.
I'll run that same test overnight to see if I get anything similar.

Regards,
Peter Hurley



