Message-ID: <42D324BF.6010501@dennedy.org>
From: Dan Dennedy <dan@dennedy.org>
MIME-Version: 1.0
Subject: Re: raw1394 backlog (was Re: Sync with Linus, getting back to fluid
 development)
References: <20050710000704.GB2972@phunnypharm.org> <42D2BCE0.6080809@s5r6.in-berlin.de>
In-Reply-To: <42D2BCE0.6080809@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 11 19:04:04 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Matthias <t-stop@gmx.de>

Stefan Richter wrote:
> Ben Collins wrote:
> 
>> If there are any outstanding issues that have not been resolved,
>> bring them up now.
> 
> 
> Here is an issue brought up in May, but I don't know if this is one to
> be resolved soon. According to the submitter,
>  - raw1394 grabs host_info_lock unnecessarily and may lock dead on SMP
>    if userspace is unresponsive,
>  - write requests to ARM buffers may consume memory endlessly and lead
>    to a DoS condition if userspace is unresponsive.
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=111686572002047
> 
> I don't use raw1394 as a programmer and can't give qualified commments on
> the problem report and proposed solution. Mathias, maybe you should repost
> patch and explanation to have them discussed.

I have this email flagged and reviewed it last week, but I do not have 
full analysis yet to make good comment. In general, I do not like the 
usage of kconfig in the patch. I am suspicious about the spinlock claims 
on SMP; I use FCP heavily on SMP with no problem. However, we do not 
have a good test case for ARM on which it might be a problem or in 
combination. However, I am concerned about what appears to be a very 
legitimate problem of the limitless buffering.

Otherwise, I flag messages that come by that I feel are important or 
contain patches. I have tried to keep up with them, and I do not have 
any outstanding flagged messages besides the above except for the 
feature to integrate raw1394 with csr1212 for updates.



